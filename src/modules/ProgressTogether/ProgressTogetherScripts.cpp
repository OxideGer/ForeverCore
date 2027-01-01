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

#include "Chat.h"
#include "Config.h"
#include "CriteriaHandler.h"
#include "CreatureData.h"
#include "DisableMgr.h"
#include "GameObjectData.h"
#include "Group.h"
#include "GroupMgr.h"
#include "InstanceScript.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PrerequisitePlan.h"
#include "QuestPackets.h"
#include "QuestPools.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "World.h"
#include "WorldPacket.h"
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
        bool CompletePrevious = false;
        bool GMBossCredit = false;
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

    // ---- Earlier quests (ProgressTogether.CompletePreviousQuests) ------------------------------------------------

    // Everything CanTakeQuest asks for except the earlier quests: when one of these fails, finishing earlier quests would not help
    // and the member keeps them.
    bool FitsApartFromPrevious(Player const* member, Quest const* quest)
    {
        return !DisableMgr::IsDisabledFor(DISABLE_TYPE_QUEST, quest->GetQuestId(), member)
            && member->SatisfyQuestStatus(quest, false) && member->SatisfyQuestExclusiveGroup(quest, false)
            && member->SatisfyQuestClass(quest, false) && member->SatisfyQuestRace(quest, false)
            && member->SatisfyQuestLevel(quest, false) && member->SatisfyQuestSkill(quest, false)
            && member->SatisfyQuestReputation(quest, false) && member->SatisfyQuestTimed(quest, false)
            && member->SatisfyQuestDay(quest, false) && member->SatisfyQuestWeek(quest, false)
            && member->SatisfyQuestMonth(quest, false) && member->SatisfyQuestSeasonal(quest, false)
            && member->SatisfyQuestConditions(quest, false) && member->SatisfyQuestExpansion(quest, false)
            && member->CanAddQuest(quest, false);
    }

    ProgressTogether::PrerequisitePlan PlanFor(Player const* member, Player const* leader, Quest const* quest)
    {
        ProgressTogether::QuestFacts facts;
        facts.Links = [](uint32 id)
        {
            ProgressTogether::QuestLinks links;
            if (Quest const* q = sObjectMgr->GetQuestTemplate(id))
            {
                links.Previous = q->GetPrevQuestId();
                links.AnyOf = q->DependentPreviousQuests;
                if (q->GetExclusiveGroup() < 0)
                {
                    auto bounds = sObjectMgr->GetExclusiveQuestGroupBounds(q->GetExclusiveGroup());
                    for (auto itr = bounds.first; itr != bounds.second; ++itr)
                        if (itr->second != id)
                            links.AllOfGroup.push_back(itr->second);
                }
            }
            return links;
        };
        facts.Rewarded = [member](uint32 id) { return member->IsQuestRewarded(id); };
        facts.Running = [member](uint32 id) { return member->GetQuestStatus(id) == QUEST_STATUS_INCOMPLETE; };
        facts.InLog = [member](uint32 id)
        {
            QuestStatus const status = member->GetQuestStatus(id);
            return status != QUEST_STATUS_NONE && status != QUEST_STATUS_REWARDED;
        };
        facts.LeaderRewarded = [leader](uint32 id) { return leader && leader->IsQuestRewarded(id); };
        facts.Fits = [member](uint32 id)
        {
            Quest const* q = sObjectMgr->GetQuestTemplate(id);
            return q && member->SatisfyQuestClass(q, false) && member->SatisfyQuestRace(q, false) && member->SatisfyQuestSkill(q, false)
                && member->SatisfyQuestExclusiveGroup(q, false);
        };
        return ProgressTogether::PlanPrerequisites(quest->GetQuestId(), facts);
    }

    // Brings a member to the leader's place in the quest line: the earlier quests count as turned in (without their rewards), then it may
    // take the quest like everybody else.
    void CatchUp(Player* member, Player const* leader, Quest const* quest)
    {
        if (!member->IsInWorld() || !FitsApartFromPrevious(member, quest))
            return;
        ProgressTogether::PrerequisitePlan const plan = PlanFor(member, leader, quest);
        if (!plan.Possible || (plan.Finish.empty() && plan.Start.empty()))
            return;
        for (uint32 id : plan.Start)
            if (Quest const* parent = sObjectMgr->GetQuestTemplate(id); !parent || !FitsApartFromPrevious(member, parent))
                return;

        if (!plan.Finish.empty())
        {
            member->SkipQuests(plan.Finish);
            TC_LOG_INFO("scripts", "Progress Together: {} earlier quests of {} count as done for quest {}", plan.Finish.size(), member->GetName(), quest->GetQuestId());
            if (!IsBot(member))
            {
                bool const german = member->GetSession()->GetSessionDbLocaleIndex() == LOCALE_deDE;
                ChatHandler(member->GetSession()).SendSysMessage(german
                    ? Trinity::StringFormat("Gemeinsam voran: {} Vorquest(s) gelten als abgeschlossen, damit du mit der Gruppe weitermachen kannst.", plan.Finish.size())
                    : Trinity::StringFormat("Progress Together: {} earlier quest(s) count as done, so you can go on with the group.", plan.Finish.size()));
            }
        }
        for (uint32 id : plan.Start)
            if (Quest const* parent = sObjectMgr->GetQuestTemplate(id); parent && MayShareQuest(member, parent))
                member->AddQuestAndCheckCompletion(parent, nullptr);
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
            if (s_cfg.CompletePrevious && !member->SatisfyQuestDependentQuests(quest, false))
                CatchUp(member, ObjectAccessor::FindConnectedPlayer(ev.Player), quest);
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

// The bosses a quest objective asks for, all dead in this instance. Only boss criteria count, anything else is never met here.
bool BossesDone(InstanceScript const* instance, CriteriaTree const* tree)
{
    if (!tree || !tree->Entry)
        return false;
    if (tree->Children.empty())
        return tree->Criteria && CriteriaType(tree->Criteria->Entry->Type) == CriteriaType::DefeatDungeonEncounter &&
            instance->IsEncounterCompleted(tree->Criteria->Entry->Asset.DungeonEncounterID);
    size_t const done = std::count_if(tree->Children.begin(), tree->Children.end(), [&](CriteriaTree const* child) { return BossesDone(instance, child); });
    if (CriteriaTreeOperator(tree->Entry->Operator) == CriteriaTreeOperator::CompleteAll)
        return done == tree->Children.size();
    return done >= std::max<size_t>(1, tree->Entry->Amount);
}

// The core counts no criteria for a player in GM mode, so a game master who leads a raid never finishes its boss quests. World thread.
void CreditBossesToGameMasters()
{
    for (auto const& [id, session] : sWorld->GetAllSessions())
    {
        Player* player = session->GetPlayer();
        if (!player || !player->IsInWorld() || !player->IsGameMaster() || !player->GetMap()->IsDungeon())
            continue;
        InstanceScript const* instance = player->GetInstanceScript();
        if (!instance)
            continue;
        for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
        {
            Quest const* quest = sObjectMgr->GetQuestTemplate(player->GetQuestSlotQuestId(slot));
            if (!quest || player->GetQuestStatus(quest->GetQuestId()) != QUEST_STATUS_INCOMPLETE)
                continue;
            for (QuestObjective const& objective : quest->GetObjectives())
                if (objective.Type == QUEST_OBJECTIVE_CRITERIA_TREE && !player->IsQuestObjectiveComplete(slot, quest, objective) &&
                    BossesDone(instance, sCriteriaMgr->GetCriteriaTree(objective.ObjectID)))
                {
                    player->KillCreditCriteriaTreeObjective(objective);
                    TC_LOG_INFO("server.loading", "[progress_together] {} (GM mode) gets objective {} of quest {} for the bosses killed here",
                        player->GetName(), objective.ID, quest->GetQuestId());
                }
        }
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
        s_cfg.CompletePrevious = sConfigMgr->GetBoolDefault("ProgressTogether.CompletePreviousQuests", false);
        s_cfg.GMBossCredit = sConfigMgr->GetBoolDefault("ProgressTogether.GMBossCredit", false);
    }

    void OnBeforeMapsUpdate(uint32 diff) override
    {
        if (s_cfg.Enable && s_cfg.GMBossCredit)
        {
            _sinceCredit += diff;
            if (_sinceCredit >= 3000)
            {
                _sinceCredit = 0;
                CreditBossesToGameMasters();
            }
        }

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

private:
    uint32 _sinceCredit = 0;
};

// The leader shares a quest from the quest log. The core refuses every member that misses an earlier quest, so those members catch up
// right before it looks; then it offers the quest as always. World thread: the opcode is not handled on map threads.
class progress_together_server : public ServerScript
{
public:
    progress_together_server() : ServerScript("progress_together_server") { }

    void OnPacketReceive(WorldSession* session, WorldPacket& packet) override
    {
        if (packet.GetOpcode() != CMSG_PUSH_QUEST_TO_PARTY || !s_cfg.Enable || !s_cfg.CompletePrevious || !session || !session->GetPlayer())
            return;

        Player* leader = session->GetPlayer();
        Group* group = GetOwnGroup(leader);
        if (!group || !group->IsLeader(leader->GetGUID()))
            return;

        WorldPackets::Quest::PushQuestToParty push{ WorldPacket(packet) };
        push.Read();
        Quest const* quest = sObjectMgr->GetQuestTemplate(push.QuestID);
        if (!quest || !leader->CanShareQuest(quest->GetQuestId()) || !sQuestPoolMgr->IsQuestActive(quest->GetQuestId()))
            return;

        s_applying = true;
        for (GroupReference const& ref : group->GetMembers())
        {
            Player* member = ref.GetSource();
            // dead or busy with another offer: the core refuses them, so they keep their quests
            if (!member || member == leader || !member->IsAlive() || !member->GetPlayerSharingQuest().IsEmpty())
                continue;
            if (!member->SatisfyQuestDependentQuests(quest, false))
                CatchUp(member, leader, quest);
        }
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
    new progress_together_server();
    new progress_together_quest();
    new progress_together_player();
}
