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

// SelfBot Remaster: where requests come in (chat commands, the panel's add-on channel) and where sessions tick. All on the world
// thread: both opcodes are processed there, and WorldScript::OnUpdate runs after the maps were updated.

#include "Game/BotLink.h"
#include "Game/Mover.h"
#include "LazyKeyGame.h"
#include "LazyKeyPress.h"
#include "Session.h"

#include "AsyncCallbackProcessor.h"
#include "Chat.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "WorldSession.h"

#include <algorithm>
#include <map>

namespace SelfBot
{
namespace
{
    constexpr char const* kPrefix = "TBM";          // the panel's add-on prefix
    constexpr size_t kMaxProfiles = 8;
    constexpr uint32 kProfileEditMs = 1000;

    Config s_config;
    bool s_lazyKey = false;                         // LazyKey.Enable: the panel sends ".bot lazy", which ForeverCore only has as ".lazy"
    std::unordered_map<ObjectGuid, Session> s_sessions;

    struct Profile { uint8 cls = 0; std::string settings; };
    struct ProfileBook                              // one account's profiles, read once and written through
    {
        bool loaded = false;
        uint32 lastEditMs = 0;
        std::map<std::string, Profile> profiles;
        std::vector<std::function<void()>> waiting;
    };
    std::unordered_map<uint32, ProfileBook> s_books;
    QueryCallbackProcessor s_queries;

    // Where the answer goes: the panel's request id, or empty for the chat.
    struct Asker { ObjectGuid player; std::string panelId; };

    char const* ErrorText(std::string_view code)
    {
        if (code == "bad-value")            return "that value is not known. See .selfbot help";
        if (code == "role-unavailable")     return "your class cannot play this role.";
        if (code == "bot-active")           return "a bot already plays this character. Release it first.";
        if (code == "pull-unavailable")     return "a pull needs a running self bot, no group, no instance, and a selected enemy in front of you in melee range.";
        if (code == "profile-name")         return "a profile name has 1 to 24 letters a-z, digits, _ or -.";
        if (code == "profile-missing")      return "there is no such profile.";
        if (code == "profile-incompatible") return "this profile was made for another class.";
        if (code == "profile-limit")        return "you can save up to eight profiles.";
        if (code == "profile-busy")         return "please wait a moment before the next change.";
        return "that did not work.";
    }

    void Answer(Asker const& asker, std::string_view kind, std::string const& body)
    {
        Player* player = ObjectAccessor::FindConnectedPlayer(asker.player);
        if (!player)
            return;
        if (!asker.panelId.empty())
        {
            player->WhisperAddon(PanelAnswer(asker.panelId, kind, body), kPrefix, false, player);
            return;
        }
        ChatHandler chat(player->GetSession());
        if (kind == "error")
            chat.SendSysMessage("Self-bot: " + std::string(ErrorText(body)));
        else
            chat.SendSysMessage("Self-bot " + std::string(kind == "state" ? "status" : kind) + ": " + body);
    }

    void AnswerState(Asker const& asker, Player const* player, Session const& session)
    {
        Answer(asker, "state", StateText(session.settings, Status{ session.active, session.goal, BuildOf(player).tree }));
    }

    std::string BuildText(Player const* player, Session const& session, bool panel)
    {
        Build const build = BuildOf(player);
        std::array<int32, 3> const points = LazyKeyModule::TalentPointsPerTree(player);
        RoleChoice const role = RoleOf(player, session.settings, build);
        bool const dots = DotsOnly(session.settings.style, player->GetClass(), build);
        if (panel)
            return Trinity::StringFormat("points={}/{}/{} tree={} spec={} from={} played={} dots={}", points[0], points[1], points[2], build.tree, build.spec,
                build.from == From::Assigned ? "assigned" : build.from == From::Talents ? "talents" : "spells", kRoleNames[size_t(role)], dots ? 1 : 0);
        return Trinity::StringFormat("talents {}/{}/{}, tree {} ({}), role {}{}", points[0], points[1], points[2], build.tree,
            build.from == From::Assigned ? "assigned build" : build.from == From::Talents ? "most points" : "known spells",
            kRoleNames[size_t(role)], dots ? ", damage over time only" : "");
    }

    // Runs `then` once the account's profiles are here.
    void WithProfiles(uint32 account, std::function<void()> then)
    {
        ProfileBook& book = s_books[account];
        if (book.loaded)
        {
            then();
            return;
        }
        book.waiting.push_back(std::move(then));
        if (book.waiting.size() > 1)
            return;
        s_queries.AddCallback(CharacterDatabase.AsyncQuery(Trinity::StringFormat("SELECT name, class, settings FROM selfbot_profile WHERE account = {}", account).c_str())
            .WithCallback([account](QueryResult result)
        {
            ProfileBook& loaded = s_books[account];
            if (result)
                do
                {
                    Field* fields = result->Fetch();
                    loaded.profiles[fields[0].GetString()] = Profile{ fields[1].GetUInt8(), fields[2].GetString() };
                } while (result->NextRow());
            loaded.loaded = true;
            for (std::function<void()> const& run : std::exchange(loaded.waiting, {}))
                run();
        }));
    }

    void HandleProfile(Asker const& asker, uint32 account, Ask ask, std::string const& name)
    {
        Player* player = ObjectAccessor::FindConnectedPlayer(asker.player);
        auto const itr = s_sessions.find(asker.player);
        if (!player || itr == s_sessions.end())
            return;
        Session& session = itr->second;
        ProfileBook& book = s_books[account];
        uint32 const now = GameTime::GetGameTimeMS();

        if (ask == Ask::ProfileLoad)
        {
            auto const found = book.profiles.find(name);
            if (found == book.profiles.end())
                return Answer(asker, "error", "profile-missing");
            if (found->second.cls != player->GetClass() || !DecodeProfile(found->second.settings, session.settings))
                return Answer(asker, "error", "profile-incompatible");
            return AnswerState(asker, player, session);
        }
        if (ask != Ask::ProfileList)
        {
            if (book.lastEditMs && now - book.lastEditMs < kProfileEditMs)
                return Answer(asker, "error", "profile-busy");
            // The name is limited to a-z 0-9 _ - (ValidProfileName) and the settings are numbers: nothing to escape.
            if (ask == Ask::ProfileSave)
            {
                if (!book.profiles.contains(name) && book.profiles.size() >= kMaxProfiles)
                    return Answer(asker, "error", "profile-limit");
                Profile const profile{ player->GetClass(), EncodeProfile(session.settings) };
                book.profiles[name] = profile;
                CharacterDatabase.Execute(Trinity::StringFormat("REPLACE INTO selfbot_profile (account, name, class, settings) VALUES ({}, '{}', {}, '{}')",
                    account, name, uint32(profile.cls), profile.settings).c_str());
            }
            else
            {
                if (!book.profiles.erase(name))
                    return Answer(asker, "error", "profile-missing");
                CharacterDatabase.Execute(Trinity::StringFormat("DELETE FROM selfbot_profile WHERE account = {} AND name = '{}'", account, name).c_str());
            }
            book.lastEditMs = now;
        }
        std::string names;
        for (auto const& [known, profile] : book.profiles)
            names += (names.empty() ? "" : " ") + known;
        Answer(asker, "profiles", names.empty() ? "none" : names);
    }

    void SendHelp(Asker const& asker)
    {
        Answer(asker, "help", "on | off | status [raid] | build | mode auto|combat|raid|custom | role auto|tank|healer|dps | steer assist|drive");
        if (asker.panelId.empty())      // the panel takes one answer per request
            Answer(asker, "help", "style auto|dots|standard | plan on|off | <switch> on|off | pull on | profile list|save|load|delete <name>");
    }

    // False when the words are not this module's.
    bool Handle(Player* player, std::vector<std::string> const& words, std::string const& panelId)
    {
        Session& session = s_sessions[player->GetGUID()];
        Asker const asker{ player->GetGUID(), panelId };
        uint32 const now = GameTime::GetGameTimeMS();
        bool const running = session.active;
        Settings const before = session.settings;
        Reading const reading = Read(words, player->GetClass(), session.settings);
        if (session.settings.steer == Steer::Drive && before.steer != Steer::Drive && !s_config.drive)
        {
            session.settings = before;
            Answer(asker, "error", "bad-value");
            return true;
        }
        switch (reading.ask)
        {
            case Ask::NotOurs:
                return false;
            case Ask::Start:
                if (BotLink::IsBot(player))
                {
                    Answer(asker, "error", "bot-active");
                    return true;
                }
                if (!session.active)
                {
                    session.Start(now);
                    TC_LOG_INFO("module.selfbot", "[selfbot] {} starts", player->GetName());
                }
                break;
            case Ask::Stop:
                if (session.active)
                    TC_LOG_INFO("module.selfbot", "[selfbot] {} stops", player->GetName());
                session.Stop();
                break;
            case Ask::Pull:
                if (!RequestPull(player, session, now))
                {
                    Answer(asker, "error", "pull-unavailable");
                    return true;
                }
                break;
            case Ask::Group:
                Answer(asker, "group", GroupText(player, session));
                return true;
            case Ask::Build:
                Answer(asker, "build", BuildText(player, session, !panelId.empty()));
                return true;
            case Ask::Help:
                SendHelp(asker);
                return true;
            case Ask::Error:
                Answer(asker, "error", reading.text);
                return true;
            case Ask::ProfileList: case Ask::ProfileSave: case Ask::ProfileLoad: case Ask::ProfileDelete:
            {
                uint32 const account = player->GetSession()->GetAccountId();
                WithProfiles(account, [asker, account, reading] { HandleProfile(asker, account, reading.ask, reading.text); });
                return true;
            }
            case Ask::State:
                break;
        }
        // Stopped, or the steps switched off: at once, not after the last step. Works on every map, battlegrounds included.
        if (running && !(session.active && session.settings.Has(Move)))
            Mover::Halt(player);
        AnswerState(asker, player, session);
        return true;
    }

    void TickAll()
    {
        s_queries.ProcessReadyCallbacks();
        uint32 const now = GameTime::GetGameTimeMS();
        for (auto& [guid, session] : s_sessions)
        {
            if (!session.active || int32(now - session.nextTickMs) < 0)
                continue;
            session.nextTickMs = now + s_config.tickMs;
            Player* player = ObjectAccessor::FindConnectedPlayer(guid);
            if (!player || !player->IsInWorld())
                continue;
            if (BotLink::IsBot(player))
            {
                session.Stop();
                Answer(Asker{ guid, {} }, "error", "bot-active");
                continue;
            }
            Decide(player, session, s_config, now);
        }
    }
}
}

class selfbot_remaster_worldscript : public WorldScript
{
public:
    selfbot_remaster_worldscript() : WorldScript("selfbot_remaster_worldscript") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        SelfBot::s_config.enabled = sConfigMgr->GetBoolDefault("SelfBotRemaster.Enable", false);
        SelfBot::s_config.tickMs = uint32(std::clamp(sConfigMgr->GetIntDefault("SelfBotRemaster.TickMs", 250), 100, 2000));
        SelfBot::s_config.battlegrounds = sConfigMgr->GetBoolDefault("SelfBotRemaster.AllowInBattlegrounds", false);
        SelfBot::s_config.drive = sConfigMgr->GetBoolDefault("SelfBotRemaster.AllowDrive", true);
        SelfBot::s_lazyKey = sConfigMgr->GetBoolDefault("LazyKey.Enable", false);
        if (!SelfBot::s_config.enabled)
            for (auto& [guid, session] : SelfBot::s_sessions)
                session.Stop();
    }

    void OnUpdate(uint32 /*diff*/) override
    {
        if (SelfBot::s_config.enabled)
            SelfBot::TickAll();
    }
};

class selfbot_remaster_playerscript : public PlayerScript
{
public:
    selfbot_remaster_playerscript() : PlayerScript("selfbot_remaster_playerscript") { }

    void OnLogout(Player* player) override
    {
        SelfBot::s_sessions.erase(player->GetGUID());
    }

    // .selfbot ..., .bot self ..., .playerbot self ...: words this module does not know (go, quest, guide) stay with PlayerbotV2.
    bool OnCommand(Player* player, std::string_view command) override
    {
        if (!SelfBot::s_config.enabled)
            return false;
        std::vector<std::string> words = SelfBot::Words(command);
        if (words.empty())
            return false;
        if (words[0] == "bot" && words.size() > 1 && words[1] == "lazy")
        {
            std::string const role = words.size() > 2 ? words[2] : "";
            std::string const message = !SelfBot::s_lazyKey ? "The lazy key is turned off on this realm."
                : player->GetClass() == CLASS_WARLOCK ? LazyKeyModule::LazyLockPress(player) : LazyKeyModule::LazyKeyPress(player, role);
            if (!message.empty())
                ChatHandler(player->GetSession()).SendSysMessage(message);
            return true;
        }
        bool const own = words[0] == "selfbot";
        if (!own && !((words[0] == "bot" || words[0] == "playerbot") && words.size() > 1 && words[1] == "self"))
            return false;
        words.erase(words.begin(), words.begin() + (own ? 1 : 2));
        if (SelfBot::Handle(player, words, {}))
            return true;
        return own && SelfBot::Handle(player, { "help" }, {});
    }

    void OnAddonMessageSent(Player* player, uint32 /*type*/, std::string const& prefix, std::string const& text, Player* receiver) override
    {
        SelfBot::PanelRequest request;
        if (!SelfBot::s_config.enabled || receiver != player || prefix != SelfBot::kPrefix || !SelfBot::ParsePanelRequest(text, request))
            return;
        if (!SelfBot::Handle(player, request.words, request.id))
            player->WhisperAddon(SelfBot::PanelAnswer(request.id, "error", "bad-value"), SelfBot::kPrefix, false, player);
    }
};

void AddSC_selfbot_remaster()
{
    new selfbot_remaster_worldscript();
    new selfbot_remaster_playerscript();
}
