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

#include "CreatureGroups.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Map.h"
#include "MapUtils.h"
#include "MotionMaster.h"
#include "MovementGenerator.h"
#include "ObjectMgr.h"
#include "PoolMgr.h"
#include "ZoneScript.h"

FormationMgr::FormationMgr() = default;
FormationMgr::~FormationMgr() = default;

FormationMgr* FormationMgr::instance()
{
    static FormationMgr instance;
    return &instance;
}

void FormationMgr::AddCreatureToGroup(ObjectGuid::LowType leaderSpawnId, Creature* creature)
{
    Map* map = creature->GetMap();

    auto [itr, isNew] = map->CreatureGroupHolder.try_emplace(leaderSpawnId, nullptr);
    if (!isNew)
    {
        //Add member to an existing group
        TC_LOG_DEBUG("entities.unit", "Group found: {}, inserting creature {}, Group InstanceID {}", leaderSpawnId, creature->GetGUID(), creature->GetInstanceId());

        // With dynamic spawn the creature may have just respawned
        // we need to find previous instance of creature and delete it from the formation, as it'll be invalidated
        auto bounds = Trinity::Containers::MapEqualRange(map->GetCreatureBySpawnIdStore(), creature->GetSpawnId());
        for (auto const& [spawnId, other] : bounds)
        {
            if (other == creature)
                continue;

            if (itr->second->HasMember(other))
                itr->second->RemoveMember(other);
        }
    }
    else
    {
        //Create new group
        TC_LOG_DEBUG("entities.unit", "Group not found: {}. Creating new group.", leaderSpawnId);
        itr->second = new CreatureGroup(leaderSpawnId);
    }

    itr->second->AddMember(creature);
}

void FormationMgr::RemoveCreatureFromGroup(CreatureGroup* group, Creature* member)
{
    ObjectGuid::LowType leaderSpawnId = group->GetLeaderSpawnId();

    TC_LOG_DEBUG("entities.unit", "Deleting member pointer to GUID: {} from group {}", leaderSpawnId, member->GetSpawnId());
    group->RemoveMember(member);

    // If removed member was alive we need to check if we have any other alive members
    // if not - fire OnCreatureGroupDepleted
    if (ZoneScript* script = member->GetZoneScript())
        if (member->IsAlive() && !group->HasAliveMembers())
            script->OnCreatureGroupDepleted(group);

    if (group->IsEmpty())
    {
        if (leaderSpawnId)
        {
            Map* map = member->GetMap();
            TC_LOG_DEBUG("entities.unit", "Deleting group with InstanceID {}", map->GetInstanceId());
            std::size_t erased = map->CreatureGroupHolder.erase(leaderSpawnId);
            ASSERT(erased, "Not registered group " UI64FMTD " in map %u", leaderSpawnId, map->GetId());
        }

        delete group;
    }
}

void FormationMgr::LoadCreatureFormations()
{
    uint32 oldMSTime = getMSTime();

    //Get group data
    QueryResult result = WorldDatabase.Query("SELECT leaderGUID, memberGUID, dist, angle, groupAI, point_1, point_2 FROM creature_formations ORDER BY leaderGUID");
    if (!result)
    {
        TC_LOG_INFO("server.loading", ">>  Loaded 0 creatures in formations. DB table `creature_formations` is empty!");
        return;
    }

    uint32 count = 0;
    std::unordered_set<ObjectGuid::LowType> leaderSpawnIds;
    do
    {
        Field* fields = result->Fetch();

        //Load group member data
        ObjectGuid::LowType leaderSpawnId = fields[0].GetUInt64();
        ObjectGuid::LowType memberSpawnId = fields[1].GetUInt64();

        // check data correctness
        {
            if (!sObjectMgr->GetCreatureData(leaderSpawnId))
            {
                TC_LOG_ERROR("sql.sql", "creature_formations table leader guid {} incorrect (not exist)", leaderSpawnId);
                continue;
            }

            if (!sObjectMgr->GetCreatureData(memberSpawnId))
            {
                TC_LOG_ERROR("sql.sql", "creature_formations table member guid {} incorrect (not exist)", memberSpawnId);
                continue;
            }

            leaderSpawnIds.insert(leaderSpawnId);
        }

        FormationInfo& member             = _creatureGroupMap[memberSpawnId];
        member.LeaderSpawnId              = leaderSpawnId;
        member.FollowDist                 = 0.f;
        member.FollowAngle                = 0.f;

        //If creature is group leader we may skip loading of dist/angle
        if (member.LeaderSpawnId != memberSpawnId)
        {
            member.FollowDist             = fields[2].GetFloat();
            member.FollowAngle            = fields[3].GetFloat() * float(M_PI) / 180.0f;
        }

        member.GroupAI                    = fields[4].GetUInt32();
        for (uint8 i = 0; i < 2; ++i)
            member.LeaderWaypointIDs[i]   = fields[5 + i].GetUInt16();

        ++count;
    } while (result->NextRow());

    for (ObjectGuid::LowType leaderSpawnId : leaderSpawnIds)
    {
        if (!_creatureGroupMap.contains(leaderSpawnId))
        {
            TC_LOG_ERROR("sql.sql", "creature_formation contains leader spawn {} which is not included on its formation, removing", leaderSpawnId);
            for (auto itr = _creatureGroupMap.begin(); itr != _creatureGroupMap.end();)
            {
                if (itr->second.LeaderSpawnId == leaderSpawnId)
                {
                    itr = _creatureGroupMap.erase(itr);
                    continue;
                }

                ++itr;
            }
        }
    }

    _groupMemberSpawnIds.clear();
    for (auto const& [memberSpawnId, info] : _creatureGroupMap)
        _groupMemberSpawnIds[info.LeaderSpawnId].push_back(memberSpawnId);

    TC_LOG_INFO("server.loading", ">> Loaded {} creatures in formations in {} ms", count, GetMSTimeDiffToNow(oldMSTime));
}

std::vector<ObjectGuid::LowType> const* FormationMgr::GetGroupMemberSpawnIds(ObjectGuid::LowType leaderSpawnId) const
{
    return Trinity::Containers::MapGetValuePtr(_groupMemberSpawnIds, leaderSpawnId);
}

FormationInfo* FormationMgr::GetFormationInfo(ObjectGuid::LowType spawnId)
{
    return Trinity::Containers::MapGetValuePtr(_creatureGroupMap, spawnId);
}

void FormationMgr::AddFormationMember(ObjectGuid::LowType spawnId, float followAng, float followDist, ObjectGuid::LowType leaderSpawnId, uint32 groupAI)
{
    FormationInfo& member = _creatureGroupMap[spawnId];
    if (member.LeaderSpawnId && member.LeaderSpawnId != leaderSpawnId)
        if (std::vector<ObjectGuid::LowType>* old = Trinity::Containers::MapGetValuePtr(_groupMemberSpawnIds, member.LeaderSpawnId))
            std::erase(*old, spawnId);
    std::vector<ObjectGuid::LowType>& members = _groupMemberSpawnIds[leaderSpawnId];
    if (std::find(members.begin(), members.end(), spawnId) == members.end())
        members.push_back(spawnId);
    member.LeaderSpawnId = leaderSpawnId;
    member.FollowDist    = followDist;
    member.FollowAngle   = followAng;
    member.GroupAI       = groupAI;
    for (uint8 i = 0; i < 2; ++i)
        member.LeaderWaypointIDs[i] = 0;
}

CreatureGroup::CreatureGroup(ObjectGuid::LowType leaderSpawnId) : _leader(nullptr), _members(), _leaderSpawnId(leaderSpawnId), _formed(false), _engaging(false), _evading(false), _respawning(false)
{
}

CreatureGroup::~CreatureGroup() = default;

void CreatureGroup::AddMember(Creature* member)
{
    TC_LOG_DEBUG("entities.unit", "CreatureGroup::AddMember: Adding unit {}.", member->GetGUID());

    //Check if it is a leader
    if ((_leaderSpawnId && member->GetSpawnId() == _leaderSpawnId)
        || IsLeaderPoolAlternate(member)
        || (!_leaderSpawnId && !_leader))   // in formations made of tempsummons first member to be added is leader
    {
        TC_LOG_DEBUG("entities.unit", "Unit {} is formation leader. Adding group.", member->GetGUID());
        _leader = member;
    }

    _members.emplace(member, sFormationMgr->GetFormationInfo(member->GetSpawnId()));
    member->SetFormation(this);
}

// A leader spawn that is one of several creatures (a pool holding one of them at a time) leads with whichever pool
// member is spawned; the other pool members carry a formation row whose leader is the original leader spawn.
bool CreatureGroup::IsLeaderPoolAlternate(Creature const* member) const
{
    if (!_leaderSpawnId || member->GetSpawnId() == _leaderSpawnId)
        return false;

    uint32 leaderPoolId = sPoolMgr->IsPartOfAPool<Creature>(_leaderSpawnId);
    return leaderPoolId && sPoolMgr->IsPartOfAPool<Creature>(member->GetSpawnId()) == leaderPoolId;
}

void CreatureGroup::RemoveMember(Creature* member)
{
    if (_leader == member)
        _leader = nullptr;

    _members.erase(member);
    member->SetFormation(nullptr);
}

void CreatureGroup::MemberEngagingTarget(Creature* member, Unit* target)
{
    // used to prevent recursive calls
    if (_engaging)
        return;

    FormationInfo const* formationInfo = Trinity::Containers::MapGetValuePtr(_members, member);
    if (!formationInfo)
        return;

    uint32 groupAI = formationInfo->GroupAI;
    if (!groupAI)
        return;

    if (member == _leader)
    {
        if (!(groupAI & FLAG_MEMBERS_ASSIST_LEADER))
            return;
    }
    else if (!(groupAI & FLAG_LEADER_ASSISTS_MEMBER))
        return;

    _engaging = true;

    for (auto const& [other, _] : _members)
    {
        if (other == member)
            continue;

        if (!other->IsAlive())
            continue;

        if (((other != _leader && (groupAI & FLAG_MEMBERS_ASSIST_LEADER)) || (other == _leader && (groupAI & FLAG_LEADER_ASSISTS_MEMBER))) && other->IsValidAttackTarget(target))
            other->EngageWithTarget(target);
    }

    _engaging = false;
}

// VMaNGOS CreatureGroup::OnLeaveCombat + RespawnAll: a group flagged on its leader's row brings its dead members back when the
// leader (or, with the any-member flag, any member) leaves combat alive, so a wipe on Garr gives back the Firesworn that died in
// it. A dead member comes back from its corpse when that is still on the map, otherwise from its respawn entry.
void CreatureGroup::MemberDisengaged(Creature* member)
{
    // a member a player has charmed (Enslave Demon) leaves combat as the player's pet, not as part of its group
    FormationInfo const* leaderInfo = sFormationMgr->GetFormationInfo(_leaderSpawnId);
    if (!leaderInfo || !member->IsAlive() || member->IsCharmed())
        return;

    // the leader, also a pooled alternate of the leader spawn that AddMember made the leader
    bool leaderEvaded = member == _leader;
    if ((leaderInfo->GroupAI & FLAG_EVADE_TOGETHER) && !_evading)
    {
        // a respawn below can add members, so walk a copy
        std::vector<Creature*> others;
        others.reserve(_members.size());
        for (auto const& [other, _] : _members)
            if (other != member)
                others.push_back(other);

        // An evade script can despawn members, and a creature leaves its group at once when it leaves the world; the last one
        // out deletes the group. So after each evade the group is looked up again, and this stops if it is gone.
        Map* map = member->GetMap();
        ObjectGuid::LowType const leaderSpawnId = _leaderSpawnId;
        _evading = true;
        for (Creature* other : others)
        {
            if (!HasMember(other) || !other->IsInWorld() || !other->IsAlive() || !other->IsAIEnabled() || !other->IsEngaged())
                continue;

            other->AI()->EnterEvadeMode(EvadeReason::Other);

            auto itr = map->CreatureGroupHolder.find(leaderSpawnId);
            if (itr == map->CreatureGroupHolder.end() || itr->second != this)
                return;
        }
        _evading = false;

        if (!HasMember(member))
            return;

        if (_leader && _leader->IsAlive())
            leaderEvaded = true;
    }

    if (!(leaderInfo->GroupAI & FLAG_RESPAWN_ALL_ON_ANY_EVADE) && !((leaderInfo->GroupAI & FLAG_RESPAWN_ALL_ON_LEADER_EVADE) && leaderEvaded))
        return;

    if (uint32 respawned = RespawnDeadMembers(member, false))
        TC_LOG_DEBUG("entities.unit", "Group {} on map {} instance {}: {} left combat, {} dead member(s) respawned", _leaderSpawnId,
            member->GetMap()->GetId(), member->GetMap()->GetInstanceId(), member->GetGUID(), respawned);
}

void CreatureGroup::MemberRespawned(Creature* member)
{
    FormationInfo const* leaderInfo = sFormationMgr->GetFormationInfo(_leaderSpawnId);
    if (!leaderInfo || !(leaderInfo->GroupAI & FLAG_RESPAWN_TOGETHER))
        return;

    // the dead do not stand up in the middle of a fight of a living member; they keep their own respawn times then
    for (auto const& [other, _] : _members)
        if (other != member && other->IsAlive() && other->IsEngaged())
            return;

    if (uint32 respawned = RespawnDeadMembers(member, true))
        TC_LOG_DEBUG("entities.unit", "Group {} on map {} instance {}: {} respawned, {} dead member(s) with it", _leaderSpawnId,
            member->GetMap()->GetId(), member->GetMap()->GetInstanceId(), member->GetGUID(), respawned);
}

uint32 CreatureGroup::RespawnDeadMembers(Creature const* except, bool withRespawningMember)
{
    // a member respawned here reports its own respawn back (MemberRespawned)
    if (_respawning)
        return 0;

    std::vector<ObjectGuid::LowType> const* spawnIds = sFormationMgr->GetGroupMemberSpawnIds(_leaderSpawnId);
    if (!spawnIds)
        return 0;

    // With a member that respawned on its own timer, a mate whose own respawn delay is longer stays dead: a group can hold a
    // boss or a named creature among its trash (Venoxis and his cobras, Loksey and his hounds), and its delay keeps it down
    // for the lockout. A wipe (MemberDisengaged) brings back every dead member, as the fight starts over.
    CreatureData const* exceptData = except->GetCreatureData();
    int32 const exceptDelay = exceptData ? exceptData->spawntimesecs : 0;

    _respawning = true;
    Map* map = except->GetMap();
    uint32 respawned = 0;
    for (ObjectGuid::LowType spawnId : *spawnIds)
    {
        if (spawnId == except->GetSpawnId())
            continue;

        if (withRespawningMember)
        {
            CreatureData const* data = sObjectMgr->GetCreatureData(spawnId);
            if (!data || data->spawntimesecs > exceptDelay)
                continue;
        }

        Creature* corpse = nullptr;
        bool alive = false;
        for (auto const& [_, creature] : Trinity::Containers::MapEqualRange(map->GetCreatureBySpawnIdStore(), spawnId))
        {
            if (creature->IsAlive())
                alive = true;
            else if (!creature->IsDestroyedObject())
                corpse = creature;
        }
        if (alive)
            continue;

        if (corpse)
        {
            // a respawn through the map's queue (below) passes Map::CheckRespawn; a corpse that respawns in place has to pass the
            // same two checks here: its spawn group is active, and it is not held dead by a linked respawn (trash of a killed boss)
            if (CreatureData const* data = corpse->GetCreatureData())
                if (!map->IsSpawnGroupActive(data->spawnGroupData->groupId))
                    continue;
            if (map->GetLinkedRespawnTime(ObjectGuid::Create<HighGuid::Creature>(map->GetId(), corpse->GetEntry(), spawnId)))
                continue;
            corpse->Respawn();
        }
        else if (map->GetCreatureRespawnTime(spawnId))
            map->Respawn(SPAWN_TYPE_CREATURE, spawnId);
        else
            continue;
        ++respawned;
    }
    _respawning = false;
    return respawned;
}

void CreatureGroup::FormationReset(bool dismiss)
{
    for (auto const& [member, _] : _members)
    {
        if (member != _leader && member->IsAlive())
        {
            if (dismiss)
                member->GetMotionMaster()->Remove(FORMATION_MOTION_TYPE, MOTION_SLOT_DEFAULT);
            else
                member->GetMotionMaster()->MoveIdle();

            TC_LOG_DEBUG("entities.unit", "CreatureGroup::FormationReset: Set {} movement for member {}", dismiss ? "default" : "idle", member->GetGUID());
        }
    }

    _formed = !dismiss;
}

void CreatureGroup::LeaderStartedMoving()
{
    if (!_leader)
        return;

    for (auto const& [member, formationInfo] : _members)
    {
        if (member == _leader || !member->IsAlive() || member->IsEngaged() || !formationInfo || !(formationInfo->GroupAI & FLAG_IDLE_IN_FORMATION))
            continue;

        float angle = formationInfo->FollowAngle + float(M_PI); // for some reason, someone thought it was a great idea to invert relativ angles...
        float dist = formationInfo->FollowDist;

        if (member->GetMotionMaster()->GetCurrentMovementGeneratorType(MOTION_SLOT_DEFAULT) != FORMATION_MOTION_TYPE)
            member->GetMotionMaster()->MoveFormation(_leader, dist, angle, formationInfo->LeaderWaypointIDs[0], formationInfo->LeaderWaypointIDs[1]);
    }
}

bool CreatureGroup::CanLeaderStartMoving() const
{
    for (auto const& [member, _] : _members)
    {
        if (member != _leader && member->IsAlive())
        {
            if (member->IsEngaged() || member->IsReturningHome())
                return false;
        }
    }

    return true;
}

bool CreatureGroup::HasAliveMembers() const
{
    return std::ranges::any_of(_members, [](Creature const* member) { return member->IsAlive(); }, Trinity::Containers::MapKey);
}

bool CreatureGroup::LeaderHasStringId(std::string_view id) const
{
    if (_leader)
        return _leader->HasStringId(id);

    if (CreatureData const* leaderCreatureData = sObjectMgr->GetCreatureData(_leaderSpawnId))
    {
        if (leaderCreatureData->StringId == id)
            return true;

        if (ASSERT_NOTNULL(sObjectMgr->GetCreatureTemplate(leaderCreatureData->id))->StringId == id)
            return true;
    }

    return false;
}
