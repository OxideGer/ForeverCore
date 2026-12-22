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

#include "tc_catch2.h"

#include "../../src/modules/ForeverCoreHub/HubProtocol.h"

TEST_CASE("ForeverCoreHub: a request reaches its module only", "[forevercorehub]")
{
    Hub::Request request;
    CHECK(Hub::ParseRequest("17 ascension run 60 off", "ascension", request));
    CHECK(request.Id == "17");
    CHECK(request.Words == "run 60 off");
    CHECK(Hub::ParseRequest("1 * hello", "ascension", request));
    CHECK(request.Words == "hello");

    CHECK_FALSE(Hub::ParseRequest("1 other state", "ascension", request));
    CHECK_FALSE(Hub::ParseRequest("1 * run 6", "ascension", request));
    for (char const* bad : { "", " ", "1", "1 ascension", "1 ascension ", "x ascension state", "1234567890 ascension state", "-1 ascension state",
             "ascension|state|1|tier=6" })
        CHECK_FALSE(Hub::ParseRequest(bad, "ascension", request));
}

TEST_CASE("ForeverCoreHub: an answer fits into one message", "[forevercorehub]")
{
    CHECK(Hub::Answer("ascension", "state", "3", "tier=1") == "ascension|state|3|tier=1");
    CHECK(Hub::Answer("a", "b", "0", "x|y\nz") == "a|b|0|x y z");

    // cut between two characters, wherever the limit falls
    for (int shift = 0; shift < 4; ++shift)
    {
        std::string text(shift, 'x');
        for (int i = 0; i < 200; ++i)
            text += "\xD0\x96";
        std::string const answer = Hub::Answer("m", "k", "1", text);
        CHECK(answer.size() <= Hub::MaxMessage);
        CHECK(answer.size() >= Hub::MaxMessage - 1);
        CHECK(static_cast<unsigned char>(answer.back()) == 0x96);
    }
}
