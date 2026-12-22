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

// Progress Together: the group follows its leader.
//
// The hooks fire inside map updates, and group members may be on other maps (other threads). So the hooks only record
// what happened; the world thread applies it in OnBeforeMapsUpdate, before the maps update, where touching any player
// is safe.

#include "Config.h"
#include "CreatureData.h"
#include "GameObjectData.h"
#include "Group.h"
#include "GroupMgr.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "WorldSession.h"
#include <algorithm>
#include <map>
#include <mutex>
#include <tuple>
#include <vector>

namespace
{
    struct Settings
    {
        bool Enable = false;
        bool ShareAccepted = true;
        bool ShareProgress = true;
        bool ShareCompletion = true;
        bool LevelCap = true;
        bool BotChat = true;
        bool DropTrashWhenFull = false;
        bool ShareTradableItems = false;
    } s_cfg;

    enum class EventKind : uint8 { Progress, Accepted, Completed, LeaderLevelUp };

    struct Event
    {
        EventKind Kind;
        ObjectGuid Group;
        ObjectGuid Player;
        uint32 QuestId = 0;
        uint32 ObjectiveId = 0;
        int32 Delta = 0;
        int32 NewAmount = 0;
    };

    std::mutex s_lock;
    std::vector<Event> s_queue;

    // Set while this module changes a player, so its own changes are not shared again.
    thread_local bool s_applying = false;

    void Push(Event&& ev)
    {
        std::lock_guard<std::mutex> guard(s_lock);
        s_queue.push_back(std::move(ev));
    }

    bool IsSharedObjectiveType(QuestObjectiveType type)
    {
        switch (type)
        {
            case QUEST_OBJECTIVE_MONSTER:
            case QUEST_OBJECTIVE_ITEM:
            case QUEST_OBJECTIVE_GAMEOBJECT:
            case QUEST_OBJECTIVE_TALKTO:
            case QUEST_OBJECTIVE_KILL_WITH_LABEL:
                return true;
            default:
                return false;
        }
    }

    bool IsBot(Player const* player)
    {
        return player->GetSession() && player->GetSession()->IsBot();
    }

    // In a battleground GetGroup() is the raid of strangers: the player's own group is what progresses together.
    Group* GetOwnGroup(Player const* player)
    {
        Group* group = const_cast<Player*>(player)->GetGroup();
        if (group && (group->isBGGroup() || group->isBFGroup()))
            return player->GetOriginalGroup();
        return group;
    }

    Player* GetLeader(Group const* group)
    {
        return ObjectAccessor::FindConnectedPlayer(group->GetLeaderGUID());
    }

    // Class and profession quests (and race, level, prerequisites) only go to members who may really take them:
    // a paladin must not get the warlock's imp quest.
    bool MayShareQuest(Player const* member, Quest const* quest)
    {
        if (!member->SatisfyQuestClass(quest, false) || !member->SatisfyQuestSkill(quest, false))
            return false;
        return member->CanTakeQuest(quest, false) && member->CanAddQuest(quest, false);
    }

    // ---- Bot chat ------------------------------------------------------------------------------------------------

    std::string ObjectiveTargetName(QuestObjective const& objective)
    {
        switch (objective.Type)
        {
            case QUEST_OBJECTIVE_ITEM:
                if (ItemTemplate const* item = sObjectMgr->GetItemTemplate(objective.ObjectID))
                    return item->GetName(LOCALE_enUS);
                break;
            case QUEST_OBJECTIVE_MONSTER:
            case QUEST_OBJECTIVE_TALKTO:
                if (CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(objective.ObjectID))
                    return creature->Name;
                break;
            case QUEST_OBJECTIVE_GAMEOBJECT:
                if (GameObjectTemplate const* go = sObjectMgr->GetGameObjectTemplate(objective.ObjectID))
                    return go->name;
                break;
            default:
                break;
        }
        return objective.Description;
    }

    // German needs singular and plural ("Es verbleibt 1 weiteres Exemplar." / "Es verbleiben 3 weitere Exemplare.").
    std::string BuildChatLine(LocaleConstant locale, QuestObjective const& objective, int32 remaining)
    {
        std::string name = ObjectiveTargetName(objective);
        bool german = locale == LOCALE_deDE;
        bool one = remaining == 1;

        std::string done;
        switch (objective.Type)
        {
            case QUEST_OBJECTIVE_ITEM:
                done = german ? Trinity::StringFormat("Ich habe {} geborgen.", name) : Trinity::StringFormat("I have recovered {}.", name);
                break;
            case QUEST_OBJECTIVE_MONSTER:
            case QUEST_OBJECTIVE_KILL_WITH_LABEL:
                done = german ? Trinity::StringFormat("Ich habe {} erschlagen.", name) : Trinity::StringFormat("I have slain {}.", name);
                break;
            default:
                done = german ? Trinity::StringFormat("Ich habe {} verwendet.", name) : Trinity::StringFormat("I have used {}.", name);
                break;
        }

        std::string left;
        if (remaining <= 0)
            left = german ? "Damit ist alles erledigt." : "That's all of them.";
        else if (objective.Type == QUEST_OBJECTIVE_ITEM)
            left = german ? (one ? "Es verbleibt 1 weiteres Exemplar." : Trinity::StringFormat("Es verbleiben {} weitere Exemplare.", remaining))
                          : (one ? "1 more to go." : Trinity::StringFormat("{} more to go.", remaining));
        else
            left = german ? (one ? "Es verbleibt 1 weiterer." : Trinity::StringFormat("Es verbleiben {} weitere.", remaining))
                          : (one ? "1 more to go." : Trinity::StringFormat("{} more to go.", remaining));

        return done + " " + left;
    }

    // ---- Quest items into the bags -------------------------------------------------------------------------------

    LocaleConstant GroupLocale(Group const* group)
    {
        Player* leader = GetLeader(group);
        return leader ? leader->GetSession()->GetSessionDbLocaleIndex() : LOCALE_enUS;
    }

    // Handing out an item others can buy or trade would copy it: one stack traded back and forth between two members gives a
    // new stack each time. So only quest and soulbound items are shared, unless ProgressTogether.ShareTradableItems is on.
    bool MayShareItem(uint32 itemId)
    {
        if (s_cfg.ShareTradableItems)
            return true;
        ItemTemplate const* item = sObjectMgr->GetItemTemplate(itemId);
        return item && (item->GetClass() == ITEM_CLASS_QUEST || item->GetBonding() == BIND_QUEST || item->GetBonding() == BIND_ON_ACQUIRE);
    }

    // Throws away one poor-quality (grey) stack to make room. Returns false if there is none.
    bool DropOneTrashStack(Player* member)
    {
        Item* trash = nullptr;
        member->ForEachItem(ItemSearchLocation::Inventory, [&trash](Item* item)
        {
            if (item->GetTemplate()->GetQuality() == ITEM_QUALITY_POOR)
            {
                trash = item;
                return ItemSearchCallbackResult::Stop;
            }
            return ItemSearchCallbackResult::Continue;
        });
        if (!trash)
            return false;

        uint32 count = trash->GetCount();
        member->DestroyItemCount(trash, count, true);
        return true;
    }

    // Gives a shared quest item. With full bags a bot or alt may throw away grey items first
    // (ProgressTogether.DropTrashWhenFull); if there is still no room it shouts that its bags are full.
    // Real players never lose items. Returns true when the member got the item.
    bool GiveQuestItem(Player* member, uint32 itemId, int32 count, LocaleConstant locale)
    {
        if (!MayShareItem(itemId))
            return false;

        auto fits = [&]()
        {
            ItemPosCountVec dest;
            return member->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, itemId, count) == EQUIP_ERR_OK;
        };

        bool room = fits();
        while (!room && s_cfg.DropTrashWhenFull && IsBot(member) && DropOneTrashStack(member))
            room = fits();

        if (room)
        {
            return member->AddItem(itemId, count);
        }

        ItemTemplate const* item = sObjectMgr->GetItemTemplate(itemId);
        std::string name = item ? item->GetName(LOCALE_enUS) : std::to_string(itemId);
        member->Yell(locale == LOCALE_deDE
            ? Trinity::StringFormat("Mein Inventar ist voll! Ich kann {} nicht aufnehmen.", name)
            : Trinity::StringFormat("My bags are full! I can't pick up {}.", name), LANG_UNIVERSAL);
        return false;
    }

    // ---- Applying events (world thread) --------------------------------------------------------------------------

    void GiveObjectiveProgress(Player* member, QuestObjective const& objective, int32 amount, LocaleConstant locale)
    {
        if (objective.Type == QUEST_OBJECTIVE_ITEM)
        {
            // the item check updates the counter, and turn-in needs the items; never more than the quest asks for
            amount = std::min(amount, objective.Amount - int32(member->GetItemCount(objective.ObjectID)));
            if (amount > 0)
                GiveQuestItem(member, objective.ObjectID, amount, locale);
        }
        else
            member->UpdateQuestObjectiveProgress(QuestObjectiveType(objective.Type), objective.ObjectID, amount);
    }

    // One kill near the group gives every nearby member credit through the core already. So per group and objective,
    // a tick counts the biggest single step, not the sum: nearby members are not counted twice, far ones catch up.
    void ApplyProgress(std::vector<Event const*> const& events)
    {
        using Key = std::tuple<ObjectGuid, uint32, uint32>;
        struct Pool { int32 Max = 0; std::map<ObjectGuid, int32> Own; Event const* Speaker = nullptr; };
        std::map<Key, Pool> pools;

        for (Event const* ev : events)
        {
            Pool& pool = pools[Key(ev->Group, ev->QuestId, ev->ObjectiveId)];
            pool.Max = std::max(pool.Max, ev->Delta);
            pool.Own[ev->Player] = std::max(pool.Own[ev->Player], ev->Delta);
            if (!pool.Speaker || ev->NewAmount > pool.Speaker->NewAmount)
                pool.Speaker = ev;
        }

        for (auto const& [key, pool] : pools)
        {
            Group* group = sGroupMgr->GetGroupByGUID(std::get<0>(key));
            Quest const* quest = sObjectMgr->GetQuestTemplate(std::get<1>(key));
            QuestObjective const* objective = sObjectMgr->GetQuestObjective(std::get<2>(key));
            if (!group || !quest || !objective)
                continue;

            for (GroupReference const& ref : group->GetMembers())
            {
                Player* member = ref.GetSource();
                if (!member || member->GetQuestStatus(quest->GetQuestId()) != QUEST_STATUS_INCOMPLETE)
                    continue;

                auto own = pool.Own.find(member->GetGUID());
                int32 extra = pool.Max - (own != pool.Own.end() ? own->second : 0);
                if (extra > 0)
                    GiveObjectiveProgress(member, *objective, extra, GroupLocale(group));
            }

            if (s_cfg.BotChat && pool.Speaker)
                if (Player* speaker = ObjectAccessor::FindConnectedPlayer(pool.Speaker->Player))
                    if (IsBot(speaker))
                    {
                        speaker->Say(BuildChatLine(GroupLocale(group), *objective, objective->Amount - pool.Speaker->NewAmount), LANG_UNIVERSAL);
                    }
        }
    }

    void ApplyAccepted(Event const& ev)
    {
        Group* group = sGroupMgr->GetGroupByGUID(ev.Group);
        Quest const* quest = sObjectMgr->GetQuestTemplate(ev.QuestId);
        if (!group || !quest)
            return;

        for (GroupReference const& ref : group->GetMembers())
        {
            Player* member = ref.GetSource();
            if (!member || member->GetGUID() == ev.Player || member->GetQuestStatus(quest->GetQuestId()) != QUEST_STATUS_NONE)
                continue;
            if (MayShareQuest(member, quest))
                member->AddQuestAndCheckCompletion(quest, nullptr);
        }
    }

    void ApplyCompleted(Event const& ev)
    {
        Group* group = sGroupMgr->GetGroupByGUID(ev.Group);
        Quest const* quest = sObjectMgr->GetQuestTemplate(ev.QuestId);
        if (!group || !quest)
            return;

        for (GroupReference const& ref : group->GetMembers())
        {
            Player* member = ref.GetSource();
            if (!member || member->GetQuestStatus(quest->GetQuestId()) != QUEST_STATUS_INCOMPLETE)
                continue;

            // Turn-in takes the quest items, so a member gets the ones still missing. Without them (full bags) the quest stays
            // open: a complete quest that can not be turned in would leave the member stuck.
            bool hasItems = true;
            for (QuestObjective const& objective : quest->GetObjectives())
                if (objective.Type == QUEST_OBJECTIVE_ITEM)
                {
                    int32 have = int32(member->GetItemCount(objective.ObjectID));
                    if (have < objective.Amount && !GiveQuestItem(member, objective.ObjectID, objective.Amount - have, GroupLocale(group)))
                        hasItems = false;
                }

            if (hasItems && member->GetQuestStatus(quest->GetQuestId()) == QUEST_STATUS_INCOMPLETE)
                member->CompleteQuest(quest->GetQuestId());
        }
    }

    // Called once per member when the leader gained a level. Everyone below the leader's new level follows, also members who were
    // several levels behind.
    void ApplyLeaderLevelUp(Player const* leader, Player* member)
    {
        if (member->GetLevel() >= leader->GetLevel())
            return;
        member->GiveLevel(leader->GetLevel());
        member->SetXP(0);
    }

    void ApplyLevelUp(Event const& ev)
    {
        Group* group = sGroupMgr->GetGroupByGUID(ev.Group);
        Player* leader = ObjectAccessor::FindConnectedPlayer(ev.Player);
        if (!group || !leader || !group->IsLeader(leader->GetGUID()))
            return;

        for (GroupReference const& ref : group->GetMembers())
            if (Player* member = ref.GetSource())
                if (member != leader)
                    ApplyLeaderLevelUp(leader, member);
    }
}

class progress_together_world : public WorldScript
{
public:
    progress_together_world() : WorldScript("progress_together_world") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        s_cfg.Enable = sConfigMgr->GetBoolDefault("ProgressTogether.Enable", false);
        s_cfg.ShareAccepted = sConfigMgr->GetBoolDefault("ProgressTogether.ShareAcceptedQuests", true);
        s_cfg.ShareProgress = sConfigMgr->GetBoolDefault("ProgressTogether.ShareProgress", true);
        s_cfg.ShareCompletion = sConfigMgr->GetBoolDefault("ProgressTogether.ShareCompletion", true);
        s_cfg.LevelCap = sConfigMgr->GetBoolDefault("ProgressTogether.LevelCap", true);
        s_cfg.BotChat = sConfigMgr->GetBoolDefault("ProgressTogether.BotChat", true);
        s_cfg.DropTrashWhenFull = sConfigMgr->GetBoolDefault("ProgressTogether.DropTrashWhenFull", false);
        s_cfg.ShareTradableItems = sConfigMgr->GetBoolDefault("ProgressTogether.ShareTradableItems", false);
    }

    void OnBeforeMapsUpdate(uint32 /*diff*/) override
    {
        std::vector<Event> events;
        {
            std::lock_guard<std::mutex> guard(s_lock);
            if (s_queue.empty())
                return;
            events.swap(s_queue);
        }

        s_applying = true;
        std::vector<Event const*> progress;
        for (Event const& ev : events)
        {
            switch (ev.Kind)
            {
                case EventKind::Progress: progress.push_back(&ev); break;
                case EventKind::Accepted: ApplyAccepted(ev); break;
                case EventKind::Completed: ApplyCompleted(ev); break;
                case EventKind::LeaderLevelUp: ApplyLevelUp(ev); break;
            }
        }
        ApplyProgress(progress);
        s_applying = false;
    }
};

class progress_together_quest : public QuestScript
{
public:
    progress_together_quest() : QuestScript("progress_together_quest") { }

    void OnQuestStatusChange(Player* player, Quest const* quest, QuestStatus oldStatus, QuestStatus newStatus) override
    {
        if (!s_cfg.Enable || s_applying)
            return;
        Group* group = GetOwnGroup(player);
        if (!group || !group->IsLeader(player->GetGUID()))
            return;

        if (s_cfg.ShareAccepted && oldStatus == QUEST_STATUS_NONE && newStatus == QUEST_STATUS_INCOMPLETE)
            Push({ EventKind::Accepted, group->GetGUID(), player->GetGUID(), quest->GetQuestId() });
        else if (s_cfg.ShareCompletion && newStatus == QUEST_STATUS_COMPLETE)
            Push({ EventKind::Completed, group->GetGUID(), player->GetGUID(), quest->GetQuestId() });
    }

    void OnQuestObjectiveChange(Player* player, Quest const* quest, QuestObjective const& objective, int32 oldAmount, int32 newAmount) override
    {
        if (!s_cfg.Enable || !s_cfg.ShareProgress || s_applying || newAmount <= oldAmount || !IsSharedObjectiveType(QuestObjectiveType(objective.Type)))
            return;
        Group* group = GetOwnGroup(player);
        if (!group)
            return;

        Push({ EventKind::Progress, group->GetGUID(), player->GetGUID(), quest->GetQuestId(), objective.ID, newAmount - oldAmount, newAmount });
    }
};

class progress_together_player : public PlayerScript
{
public:
    progress_together_player() : PlayerScript("progress_together_player") { }

    // Members can not pass the leader: at the leader's level they stop one point short of the next level.
    void OnGiveXP(Player* player, uint32& amount, Unit* /*victim*/) override
    {
        if (!s_cfg.Enable || !s_cfg.LevelCap || !amount)
            return;
        Group* group = GetOwnGroup(player);
        if (!group || group->IsLeader(player->GetGUID()))
            return;
        Player* leader = GetLeader(group);
        if (!leader)
            return;

        if (player->GetLevel() > leader->GetLevel())
            amount = 0;
        else if (player->GetLevel() == leader->GetLevel())
        {
            uint32 room = player->GetXPForNextLevel() > player->GetXP() + 1 ? player->GetXPForNextLevel() - player->GetXP() - 1 : 0;
            amount = std::min(amount, room);
        }
    }

    void OnLevelChanged(Player* player, uint8 oldLevel) override
    {
        if (!s_cfg.Enable || !s_cfg.LevelCap || s_applying || player->GetLevel() <= oldLevel)
            return;
        Group* group = GetOwnGroup(player);
        if (!group || !group->IsLeader(player->GetGUID()))
            return;

        Push({ EventKind::LeaderLevelUp, group->GetGUID(), player->GetGUID() });
    }
};

void AddSC_progress_together()
{
    new progress_together_world();
    new progress_together_quest();
    new progress_together_player();
}
