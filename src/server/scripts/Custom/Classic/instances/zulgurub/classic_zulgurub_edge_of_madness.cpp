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

// Zul'Gurub, Edge of Madness: Gurubashi Mojo Madness (19931) opens the Brazier of Madness (180327, lock 1619) with
// its spell Extinguish (24264), and the madness boss of the fortnight rises beside it. Nothing on the realm did that:
// the instance script picks a boss, but its SpawnRandomBoss() is the VMaNGOS one, which VMaNGOS left switched off.
//
// The boss is the one whose game event (29 Gri'lek, 30 Hazza'rah, 31 Renataki, 32 Wushoolay) is active: each event
// shows its own brazier, so the boss always matches the brazier players see. It rises where VMaNGOS's switched-off
// SpawnRandomBoss() would have put it (-11901.45, -1906.337, 65.37), with its green ghost visual (25039). One boss per
// instance: none while one stands alive, and none once the instance's random boss is done (its death sets
// CLASSIC_ZG_TYPE_RANDOM_BOSS to DONE, and GetData then answers 0).
//
// INFERRED: no sniff or source says how live brings the boss in; the spot is VMaNGOS's, the trigger is the item's
// own spell. Spell row: sql/custom/world/2026_11_29_41_world_classic_zg_edge_of_madness.sql.
//
// The boss is a summon, and TC deletes a summon when its grid unloads (5 min with nobody near): a long corpse run after a wipe cost
// the raid its Mojo Madness. The instance script keeps him as an active object and, after a restart, summons him again.

#include "ScriptMgr.h"
#include "Creature.h"
#include "GameEventMgr.h"
#include "GameObject.h"
#include "InstanceScript.h"
#include "Map.h"
#include "Player.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include "classic_zulgurub.h"

namespace
{
constexpr uint32 GO_BRAZIER_OF_MADNESS = 180327;
constexpr uint32 SPELL_GREEN_GHOST_VISUAL = 25039;
Position const MadnessBossSpot = { CLASSIC_ZG_MADNESS_SPOT_X, CLASSIC_ZG_MADNESS_SPOT_Y, CLASSIC_ZG_MADNESS_SPOT_Z, 0.855f };

// game_event 29-32: "Edge of Madness, <boss>"
uint32 ActiveMadnessBoss()
{
    struct { uint16 event; uint32 boss; } const rotation[] =
    {
        { 29, CLASSIC_ZG_BOSS_ENTRY_GRILEK },
        { 30, CLASSIC_ZG_BOSS_ENTRY_HAZZARAH },
        { 31, CLASSIC_ZG_BOSS_ENTRY_RENATAKI },
        { 32, CLASSIC_ZG_BOSS_ENTRY_WUSHOOLAY },
    };
    for (auto const& r : rotation)
        if (sGameEventMgr->IsActiveEvent(r.event))
            return r.boss;
    return 0;
}
}

// Summons the madness boss at his spot with his ghost visual. Shared with the instance script, which brings him back after a restart.
Creature* ClassicZgSummonMadnessBoss(Map* map, uint32 entry)
{
    Creature* summoned = map->SummonCreature(entry, MadnessBossSpot);
    if (summoned)
        summoned->CastSpell(summoned, SPELL_GREEN_GHOST_VISUAL, true);
    return summoned;
}

namespace
{
bool MadnessBossStands(GameObject const* near)
{
    for (uint32 entry = CLASSIC_ZG_BOSS_ENTRY_GRILEK; entry <= CLASSIC_ZG_BOSS_ENTRY_WUSHOOLAY; ++entry)
        if (near->FindNearestCreature(entry, 100.0f, true))
            return true;
    return false;
}

// The ritual around the lit brazier, VMaNGOS gameobject_scripts 21608-21610/28704 and generic_scripts 180327: three Troll Hero
// Lightning objects (180252) play their lightning waves for about a minute, and after 9 s the fire and air portals (180254,
// 180253) and the portal sound (180385) appear for 16 s. Spawn ids are the VMaNGOS guids + 30000000.
constexpr ObjectGuid::LowType LIGHTNING_A = 30028670;
constexpr ObjectGuid::LowType LIGHTNING_B = 30028671;
constexpr ObjectGuid::LowType LIGHTNING_C = 30028672;
constexpr ObjectGuid::LowType PORTAL_SPAWNS[] = { 30396314, 30396315, 30396316 };
constexpr uint32 PORTAL_SECONDS = 16;

struct LightningWave
{
    uint32 AtMs;
    ObjectGuid::LowType SpawnId;
    uint32 Anim;
};

// VMaNGOS generic_scripts 180327, started 3 s after the brazier is used (delays below include those 3 s)
LightningWave const LightningWaves[] =
{
    {  3000, LIGHTNING_A, 0 }, {  3000, LIGHTNING_B, 0 }, {  3000, LIGHTNING_C, 0 },
    {  6000, LIGHTNING_C, 0 },
    {  8000, LIGHTNING_A, 0 }, {  8000, LIGHTNING_B, 0 },
    { 10000, LIGHTNING_C, 0 },
    { 12000, LIGHTNING_A, 0 },
    { 14000, LIGHTNING_B, 0 }, { 14000, LIGHTNING_C, 0 },
    { 16000, LIGHTNING_A, 0 },
    { 19000, LIGHTNING_A, 1 }, { 19000, LIGHTNING_B, 1 }, { 19000, LIGHTNING_C, 1 },
    { 21000, LIGHTNING_A, 2 }, { 21000, LIGHTNING_B, 2 },
    { 23000, LIGHTNING_C, 2 },
    { 25000, LIGHTNING_A, 2 }, { 25000, LIGHTNING_B, 2 },
    { 30000, LIGHTNING_A, 0 }, { 30000, LIGHTNING_C, 0 },
    { 59000, LIGHTNING_B, 0 },
};

GameObject* SpawnedObject(Map* map, ObjectGuid::LowType spawnId)
{
    auto bounds = map->GetGameObjectBySpawnIdStore().equal_range(spawnId);
    return bounds.first != bounds.second ? bounds.first->second : nullptr;
}

void StartMadnessRitual(GameObject* brazier)
{
    for (LightningWave const& wave : LightningWaves)
    {
        brazier->m_Events.AddEventAtOffset([brazier, wave]()
        {
            if (GameObject* lightning = SpawnedObject(brazier->GetMap(), wave.SpawnId))
                lightning->SendCustomAnim(wave.Anim);
        }, Milliseconds(wave.AtMs));
    }

    brazier->m_Events.AddEventAtOffset([brazier]()
    {
        for (ObjectGuid::LowType spawnId : PORTAL_SPAWNS)
            if (GameObject* portal = SpawnedObject(brazier->GetMap(), spawnId))
                if (!portal->isSpawnedByDefault())
                    portal->SetRespawnTime(PORTAL_SECONDS);
    }, 9s);
}
}

// 24264 Extinguish (Gurubashi Mojo Madness): opens the Brazier of Madness
class classic_spell_zg_brazier_of_madness : public SpellScript
{
    void HandleOpen(SpellEffIndex /*effIndex*/)
    {
        GameObject* brazier = GetHitGObj();
        if (!brazier || brazier->GetEntry() != GO_BRAZIER_OF_MADNESS)
            return;

        InstanceScript* instance = brazier->GetInstanceScript();
        if (!instance || !instance->GetData(CLASSIC_ZG_TYPE_RANDOM_BOSS))   // 0: this instance's madness boss is dead
            return;
        if (MadnessBossStands(brazier))
            return;

        uint32 boss = ActiveMadnessBoss();
        if (!boss)
            boss = instance->GetData(CLASSIC_ZG_TYPE_RANDOM_BOSS);
        instance->SetData(CLASSIC_ZG_TYPE_RANDOM_BOSS, boss);

        if (ClassicZgSummonMadnessBoss(brazier->GetMap(), boss))
        {
            instance->SetData(CLASSIC_ZG_TYPE_MADNESS_SUMMONED, 1);
            StartMadnessRitual(brazier);
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_zg_brazier_of_madness::HandleOpen, EFFECT_0, SPELL_EFFECT_OPEN_LOCK);
    }
};

void AddSC_classic_zulgurub_edge_of_madness()
{
    RegisterSpellScript(classic_spell_zg_brazier_of_madness);
}
