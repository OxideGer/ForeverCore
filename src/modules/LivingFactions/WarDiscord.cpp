/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "WarDirector.h"
#include "Log.h"

#include <boost/asio/connect.hpp>
#include <boost/asio/io_context.hpp>
#include <boost/asio/ip/tcp.hpp>
#include <boost/asio/ssl.hpp>
#include <boost/beast/core.hpp>
#include <boost/beast/http.hpp>
#include <boost/beast/ssl.hpp>

#include <condition_variable>
#include <deque>
#include <thread>

#ifdef _WIN32
#include <wincrypt.h>
#endif

namespace LivingFactions
{
namespace
{
    namespace net = boost::asio;
    namespace beast = boost::beast;
    namespace http = beast::http;

    std::string Quote(std::string const& text)
    {
        std::string out = "\"";
        for (char c : text)
        {
            if (c == '"' || c == '\\') { out += '\\'; out += c; }
            else if (static_cast<unsigned char>(c) >= 0x20) out += c;
        }
        return out + '"';
    }

    void TrustSystemRoots(net::ssl::context& context)
    {
#ifdef _WIN32
        if (HCERTSTORE store = CertOpenSystemStoreW(0, L"ROOT"))
        {
            X509_STORE* roots = SSL_CTX_get_cert_store(context.native_handle());
            PCCERT_CONTEXT cert = nullptr;
            while ((cert = CertEnumCertificatesInStore(store, cert)) != nullptr)
            {
                unsigned char const* data = cert->pbCertEncoded;
                if (X509* x509 = d2i_X509(nullptr, &data, long(cert->cbCertEncoded)))
                {
                    X509_STORE_add_cert(roots, x509);
                    X509_free(x509);
                }
            }
            CertCloseStore(store, 0);
        }
#else
        context.set_default_verify_paths();
#endif
    }

    // Returns the HTTP status.
    unsigned Send(std::string const& webhook, std::string const& text)
    {
        constexpr std::string_view Scheme = "https://";
        std::size_t const slash = webhook.find('/', Scheme.size());
        std::string const host = webhook.substr(Scheme.size(), slash - Scheme.size());

        net::io_context io;
        net::ssl::context context(net::ssl::context::tls_client);
        TrustSystemRoots(context);
        beast::ssl_stream<beast::tcp_stream> stream(io, context);
        stream.set_verify_mode(net::ssl::verify_peer);
        stream.set_verify_callback(net::ssl::host_name_verification(host));
        SSL_set_tlsext_host_name(stream.native_handle(), host.c_str());

        // the timeouts of tcp_stream only work with asynchronous calls
        beast::error_code error;
        unsigned status = 0;
        http::request<http::string_body> request(http::verb::post, webhook.substr(slash), 11);
        request.set(http::field::host, host);
        request.set(http::field::user_agent, "LivingFactions");
        request.set(http::field::content_type, "application/json");
        request.body() = "{\"content\":" + Quote(text) + ",\"allowed_mentions\":{\"parse\":[]}}";
        request.prepare_payload();
        beast::flat_buffer buffer;
        http::response<http::string_body> response;
        net::ip::tcp::resolver resolver(io);
        auto const endpoints = resolver.resolve(host, "443", error);
        if (error)
            throw beast::system_error(error);

        auto& tcp = beast::get_lowest_layer(stream);
        tcp.expires_after(std::chrono::seconds(10));
        auto fail = [&error](beast::error_code e) { error = e; };
        tcp.async_connect(endpoints, [&](beast::error_code e, net::ip::tcp::endpoint const&)
        {
            if (e) return fail(e);
            stream.async_handshake(net::ssl::stream_base::client, [&](beast::error_code e)
            {
                if (e) return fail(e);
                http::async_write(stream, request, [&](beast::error_code e, std::size_t)
                {
                    if (e) return fail(e);
                    http::async_read(stream, buffer, response, [&](beast::error_code e, std::size_t)
                    {
                        if (e) return fail(e);
                        status = response.result_int();
                    });
                });
            });
        });
        io.run();
        if (error)
            throw beast::system_error(error);
        return status;
    }

    class Poster
    {
    public:
        void Add(std::string webhook, std::string text)
        {
            std::lock_guard<std::mutex> lock(_mutex);
            if (_stop || _queue.size() >= 20)
                return;
            _queue.emplace_back(std::move(webhook), std::move(text));
            if (!_thread.joinable())
                _thread = std::thread([this] { Run(); });
            _wake.notify_one();
        }

        void Stop()
        {
            {
                std::lock_guard<std::mutex> lock(_mutex);
                _stop = true;
                _queue.clear();
            }
            _wake.notify_one();
            if (_thread.joinable())
                _thread.join();
        }

        ~Poster() { Stop(); }

    private:
        void Run()
        {
            std::unique_lock<std::mutex> lock(_mutex);
            while (!_stop)
            {
                _wake.wait(lock, [this] { return _stop || !_queue.empty(); });
                if (_stop)
                    return;
                auto [webhook, text] = std::move(_queue.front());
                _queue.pop_front();
                lock.unlock();
                try
                {
                    // the address is a secret: it never goes to the log
                    if (unsigned const status = Send(webhook, text); status < 200 || status >= 300)
                        TC_LOG_WARN("scripts.livingfactions", "Discord refused a war report: HTTP {}", status);
                }
                catch (std::exception const& e)
                {
                    TC_LOG_WARN("scripts.livingfactions", "A war report did not reach Discord: {}", e.what());
                }
                lock.lock();
                _wake.wait_for(lock, std::chrono::seconds(2), [this] { return _stop; });    // Discord allows about 30 a minute
            }
        }

        std::mutex _mutex;
        std::condition_variable _wake;
        std::deque<std::pair<std::string, std::string>> _queue;
        std::thread _thread;
        bool _stop = false;
    };

    Poster& ThePoster()
    {
        static Poster poster;
        return poster;
    }
}

void PostToDiscord(std::string const& webhook, std::string const& text)
{
    if (webhook.starts_with("https://") && webhook.find('/', 8) != std::string::npos)
        ThePoster().Add(webhook, text);
}

void StopDiscord()
{
    ThePoster().Stop();
}
}
