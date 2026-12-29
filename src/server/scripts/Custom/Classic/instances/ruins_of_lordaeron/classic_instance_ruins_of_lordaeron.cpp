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

// Classic 1.60 (Forever): Ruins of Lordaeron (map 2999). The bosses run SmartAI, so the boss states come from
// ClassicDungeonEncounterTracker. Encounter to creature from the official dungeon sniff (ENCOUNTER_START / END next to the
// boss threat and kill packets): The Butcher encounter (3355) is The Baron. Viktor the Vile (3411) is from EG Link's
// encounter data (boss 256035 on map 2999); he comes when the Warm Kindling fire is lit (classic_go_rol_warm_kindling below).
// Lordaeron Captain (3408) is not seen yet and has no boss id here.

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "InstanceScript.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include <span>
#include "classic_dungeon_encounter_tracker.h"

namespace
{
constexpr uint32 CLASSIC_ROL_MAP_ID = 2999;

enum ClassicRuinsOfLordaeronEncounterBosses : uint32
{
    CROL_ENC_WITHERFANG = 0,
    CROL_ENC_RATHMAEL = 1,
    CROL_ENC_THE_BUTCHER = 2,
    CROL_ENC_THE_ABANDONED = 3,
    CROL_ENC_BJORK = 4,
    CROL_ENC_VIKTOR = 5,
    CROL_ENC_MAX
};

constexpr ClassicDungeonBossEntry ClassicRuinsOfLordaeronEncounterBossEntries[] =
{
    { CROL_ENC_WITHERFANG, 250483 },    // Witherfang
    { CROL_ENC_RATHMAEL, 250657 },      // Rath'mael
    { CROL_ENC_THE_BUTCHER, 250660 },   // The Baron
    { CROL_ENC_THE_ABANDONED, 250631 }, // The Abandoned (comes out of the statue)
    { CROL_ENC_BJORK, 256097 },         // Bjork
    { CROL_ENC_VIKTOR, 256035 }         // Viktor the Vile (summoned by the Warm Kindling fire)
};
}

class classic_instance_ruins_of_lordaeron : public InstanceMapScript
{
public:
    classic_instance_ruins_of_lordaeron() : InstanceMapScript("classic_instance_ruins_of_lordaeron", CLASSIC_ROL_MAP_ID) { }

    struct classic_instance_ruins_of_lordaeron_InstanceScript : public InstanceScript
    {
        classic_instance_ruins_of_lordaeron_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CROL");
            SetBossNumber(CROL_ENC_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CROL_ENC_WITHERFANG, {{ 3353 }} },
                { CROL_ENC_RATHMAEL, {{ 3354 }} },
                { CROL_ENC_THE_BUTCHER, {{ 3355 }} },
                { CROL_ENC_THE_ABANDONED, {{ 3357 }} },
                { CROL_ENC_BJORK, {{ 3412 }} },
                { CROL_ENC_VIKTOR, {{ 3411 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicRuinsOfLordaeronEncounterBossEntries };

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
        }

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
        }

        void OnUnitDeath(Unit* unit) override
        {
            _encounterTracker.OnUnitDeath(unit);
        }

        void Update(uint32 diff) override
        {
            _encounterTracker.Update(diff);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new classic_instance_ruins_of_lordaeron_InstanceScript(map);
    }
};

// Warm Kindling 616225: lighting it brings five waves of undead to the burned house, then Viktor the Vile. Waves, creatures,
// spots and timing are the live run of the 1 Dec capture (one full event): each wave comes the moment the last creature of
// the one before is dead (0-1 s on live; live has no timer that brings a wave early), two waves get a lone Skeleton later on
// (10.6 s into the first, 102 s and 133 s into the fifth), and Viktor comes when the fifth is cleared. The Flesh Golem and the
// Fallen Necromancer of the fifth wave stand until the group pulls them (live: pulled 89 s and 155 s after they came); the rest
// go for the group.
namespace
{
enum RuinsOfLordaeronWarmKindling : uint32
{
    NPC_ROL_SKELETON            = 250618,
    NPC_ROL_RAGGED_GHOUL        = 250622,
    NPC_ROL_SKELETAL_MAGE       = 250624,
    NPC_ROL_SKELETAL_SOLDIER    = 250626,
    NPC_ROL_PLAGUE_GHOUL        = 250630,
    NPC_ROL_MINDLESS_UNDEAD     = 250649,
    NPC_ROL_FLESH_GOLEM         = 255109,
    NPC_ROL_FALLEN_NECROMANCER  = 255964,
    NPC_ROL_VIKTOR_THE_VILE     = 256035,

    // the wave mobs with SmartAI engage on Set Data 2 1 (2026_10_11_03, 2026_11_19_46); the rest are put in combat here
    DATA_ROL_WAVE_ENGAGE        = 2
};

struct RolWaveMob
{
    uint32 Entry;
    Position Spot;
    Milliseconds Delay;     // after the wave starts
    bool Engage;            // false: stands until pulled
};

constexpr RolWaveMob RolWave1[] =
{
    { NPC_ROL_SKELETON, { 1527.70f, 397.70f, 61.62f, 3.395f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1529.76f, 368.92f, 61.72f, 2.607f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1531.16f, 383.91f, 61.72f, 3.153f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1536.47f, 402.37f, 62.07f, 3.542f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1537.11f, 393.23f, 61.72f, 3.355f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1501.07f, 384.21f, 62.51f, 2.655f }, 10600ms, true }
};
constexpr RolWaveMob RolWave2[] =
{
    { NPC_ROL_SKELETON, { 1513.53f, 411.28f, 61.68f, 4.489f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1522.29f, 400.07f, 61.72f, 3.577f }, 0ms, true },
    { NPC_ROL_SKELETON, { 1524.77f, 364.50f, 61.68f, 1.784f }, 0ms, true },
    { NPC_ROL_SKELETAL_SOLDIER, { 1480.31f, 378.11f, 61.67f, 0.283f }, 0ms, true },
    { NPC_ROL_SKELETAL_SOLDIER, { 1529.31f, 384.41f, 61.73f, 3.144f }, 0ms, true }
};
constexpr RolWaveMob RolWave3[] =
{
    { NPC_ROL_MINDLESS_UNDEAD, { 1482.45f, 392.50f, 61.69f, 5.918f }, 0ms, true },
    { NPC_ROL_MINDLESS_UNDEAD, { 1506.17f, 412.73f, 61.69f, 3.782f }, 0ms, true },
    { NPC_ROL_MINDLESS_UNDEAD, { 1516.68f, 404.63f, 61.69f, 3.855f }, 0ms, true },
    { NPC_ROL_MINDLESS_UNDEAD, { 1523.50f, 374.01f, 61.93f, 2.733f }, 0ms, true },
    { NPC_ROL_MINDLESS_UNDEAD, { 1524.38f, 389.95f, 61.62f, 3.181f }, 0ms, true }
};
constexpr RolWaveMob RolWave4[] =
{
    { NPC_ROL_SKELETON, { 1485.75f, 375.67f, 62.46f, 0.451f }, 0ms, true },
    { NPC_ROL_RAGGED_GHOUL, { 1485.62f, 409.38f, 61.77f, 5.846f }, 0ms, true },
    { NPC_ROL_PLAGUE_GHOUL, { 1538.02f, 406.21f, 62.46f, 3.852f }, 0ms, true }
};
constexpr RolWaveMob RolWave5[] =
{
    { NPC_ROL_SKELETAL_MAGE, { 1529.48f, 405.59f, 62.46f, 3.759f }, 0ms, true },
    { NPC_ROL_FLESH_GOLEM, { 1528.24f, 372.33f, 62.46f, 2.899f }, 0ms, false },
    { NPC_ROL_FALLEN_NECROMANCER, { 1538.54f, 397.55f, 62.46f, 3.444f }, 0ms, false },
    { NPC_ROL_SKELETON, { 1536.88f, 400.60f, 61.79f, 5.563f }, 102100ms, true },
    { NPC_ROL_SKELETON, { 1491.33f, 369.16f, 61.67f, 0.997f }, 133000ms, true }
};
constexpr RolWaveMob RolWave6[] = { { NPC_ROL_VIKTOR_THE_VILE, { 1482.12f, 392.30f, 61.62f, 0.000f }, 0ms, true } };

constexpr std::span<RolWaveMob const> RolWaves[] = { RolWave1, RolWave2, RolWave3, RolWave4, RolWave5, RolWave6 };

// The safety net with no wave timer: a wave creature that is out of combat for 120 s (fell through the floor, evaded, stuck
// where nobody can reach it) despawns, is no longer alive, and the next wave comes. A fight in progress never trips it.
constexpr Milliseconds RolWaveDespawnOutOfCombat = 120s;
constexpr Milliseconds RolWaveCheckInterval = 500ms;

void RolEngage(TempSummon* summon)
{
    if (!summon->AI())
        return;
    if (summon->GetAIName() == "SmartAI")
        summon->AI()->SetData(DATA_ROL_WAVE_ENGAGE, 1);
    else
        summon->AI()->DoZoneInCombat();
}
}

struct classic_go_rol_warm_kindling : public GameObjectAI
{
    classic_go_rol_warm_kindling(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* /*player*/) override
    {
        // false keeps the button's own use (state change) going, as under the old SmartGameObjectAI
        if (_running || IsViktorDone())
            return false;

        _running = true;
        _waveIndex = 0;
        StartWave();
        return false;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_running)
            return;

        _sinceWave += Milliseconds(diff);
        SummonDue();

        _sinceCheck += Milliseconds(diff);
        if (_sinceCheck < RolWaveCheckInterval)
            return;
        _sinceCheck = 0ms;

        if (IsWaveAlive())
            return;

        // Viktor is out: the event ends when he is gone. Killed = done for this instance (boss 5 DONE stops a new light);
        // left alone, he despawns 120 s out of combat and the fire can be lit again, as before.
        if (_waveIndex + 1 >= std::size(RolWaves))
        {
            _running = false;
            return;
        }

        // the wave is cleared (a late lone Skeleton not out yet does not come any more): the next one comes now
        ++_waveIndex;
        StartWave();
    }

private:
    bool IsViktorDone() const
    {
        InstanceScript const* instance = me->GetInstanceScript();
        return instance && instance->GetBossState(CROL_ENC_VIKTOR) == DONE;
    }

    void StartWave()
    {
        _waveGuids.clear();
        _summoned = 0;
        _sinceWave = 0ms;
        _sinceCheck = 0ms;
        SummonDue();
    }

    // the wave's creatures are listed by delay; summon the ones whose time has come
    void SummonDue()
    {
        std::span<RolWaveMob const> wave = RolWaves[_waveIndex];
        while (_summoned < wave.size() && wave[_summoned].Delay <= _sinceWave)
        {
            RolWaveMob const& mob = wave[_summoned++];
            TempSummon* summon = me->SummonCreature(mob.Entry, mob.Spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat);
            if (!summon)
                continue;

            _waveGuids.push_back(summon->GetGUID());
            if (mob.Engage)
                RolEngage(summon);
        }
    }

    bool IsWaveAlive() const
    {
        for (ObjectGuid const& guid : _waveGuids)
            if (Creature* creature = ObjectAccessor::GetCreature(*me, guid))
                if (creature->IsAlive())
                    return true;
        return false;
    }

    GuidVector _waveGuids;
    std::size_t _waveIndex = 0;
    std::size_t _summoned = 0;
    Milliseconds _sinceWave = 0ms;
    Milliseconds _sinceCheck = 0ms;
    bool _running = false;
};

// The statue in the courtyard (Stalker spawn 21300268): a player within 25 y starts it. Blue Eyes, Ghost Light and Statue Shake
// with 8 Skeletons, Green Eyes with 4 Ghouls, Red Eyes with three mixed undead, then Statue Shake and The Abandoned comes out
// of the statue. Spells, mobs and spots are from the sniff of 2026-10-11 (2026_10_11_03). Pacing from the 1 Dec capture (one
// full event): each wave comes about 4 s after the last creature of the one before dies (4.1 s and 4.3 s), and The
// Abandoned 4.4 s after the third wave is cleared; there is no clock that brings a wave early.
namespace
{
enum RuinsOfLordaeronStatue : uint32
{
    NPC_ROL_GHOUL               = 250627,
    NPC_ROL_THE_ABANDONED       = 250631,

    SPELL_ROL_GHOST_LIGHT       = 1265983,
    SPELL_ROL_STATUE_SHAKE      = 1264413,
    SPELL_ROL_BLUE_EYES         = 1264377,
    SPELL_ROL_GREEN_EYES        = 1264400,
    SPELL_ROL_RED_EYES          = 1264401
};

constexpr Position RolStatueWave1Spots[] =
{
    { 1548.99f, 343.74f, 61.76f, 0.341f }, { 1551.02f, 346.38f, 61.76f, 0.341f }, { 1553.99f, 342.22f, 61.79f, 0.136f },
    { 1558.84f, 344.20f, 61.76f, 0.233f }, { 1619.32f, 393.05f, 62.49f, 4.073f }, { 1621.65f, 391.09f, 62.69f, 4.437f },
    { 1622.90f, 396.84f, 62.49f, 4.180f }, { 1626.79f, 392.83f, 62.49f, 3.155f }
};
constexpr Position RolStatueWave2Spots[] =
{
    { 1585.65f, 364.27f, 61.72f, 0.000f }, { 1586.16f, 358.15f, 61.72f, 0.424f }, { 1591.46f, 348.04f, 61.72f, 1.352f },
    { 1593.44f, 371.22f, 61.72f, 5.224f }
};
constexpr Position RolStatueSoldierSpot = { 1618.27f, 393.95f, 62.43f, 4.221f };
constexpr Position RolStatuePlagueGhoulSpot = { 1621.80f, 391.40f, 62.44f, 3.918f };
constexpr Position RolStatueMageSpot = { 1560.15f, 344.06f, 61.70f, 0.268f };
constexpr Position RolStatueAbandonedSpot = { 1601.37f, 340.69f, 69.49f, 1.272f };

constexpr float RolStatueStartRange = 25.0f;
constexpr Milliseconds RolStatueNextWaveDelay = 4200ms;
constexpr Milliseconds RolStatueAbandonedDelay = 4400ms;

enum class RolStatueStep : uint8
{
    Ready,
    Wave1,
    Wave2,
    Wave3,
    Cleared,    // a wave is down: the next comes after RolStatueNextWaveDelay
    Shake,      // Statue Shake cast, The Abandoned is on his way out
    Abandoned,  // The Abandoned is out; the event ends when he is gone
    Done
};
}

struct classic_npc_rol_statue_stalker : public ScriptedAI
{
    classic_npc_rol_statue_stalker(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override { }

    void MoveInLineOfSight(Unit* who) override
    {
        if (_step != RolStatueStep::Ready || !who->IsPlayer() || !who->IsAlive())
            return;
        if (!me->IsWithinDistInMap(who, RolStatueStartRange) || !me->IsWithinLOSInMap(who))
            return;
        if (IsAbandonedDone())
        {
            _step = RolStatueStep::Done;
            return;
        }

        DoCastSelf(SPELL_ROL_GHOST_LIGHT, true);
        DoCastSelf(SPELL_ROL_STATUE_SHAKE, true);
        DoCastSelf(SPELL_ROL_BLUE_EYES, true);
        BeginStep(RolStatueStep::Wave1);
        for (Position const& spot : RolStatueWave1Spots)
            SummonWaveMob(NPC_ROL_SKELETON, spot);
    }

    void AttackStart(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        switch (_step)
        {
            case RolStatueStep::Ready:
            case RolStatueStep::Done:
                return;
            default:
                break;
        }

        _sinceStep += Milliseconds(diff);
        _sinceCheck += Milliseconds(diff);

        if (_step == RolStatueStep::Shake)
        {
            if (_sinceStep < RolStatueAbandonedDelay)
                return;
            BeginStep(RolStatueStep::Abandoned);
            // The Abandoned flies out of the statue and engages by his own SmartAI (2026_10_11_03)
            if (TempSummon* abandoned = me->SummonCreature(NPC_ROL_THE_ABANDONED, RolStatueAbandonedSpot,
                TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat))
                _waveGuids.push_back(abandoned->GetGUID());
            return;
        }

        if (_step == RolStatueStep::Cleared)
        {
            if (_sinceStep < RolStatueNextWaveDelay)
                return;
            NextWave();
            return;
        }

        if (_sinceCheck < RolWaveCheckInterval)
            return;
        _sinceCheck = 0ms;

        bool const waveAlive = IsWaveAlive();

        if (_step == RolStatueStep::Abandoned)
        {
            // killed = boss 3 DONE and the statue stays quiet; a wipe (he despawns unkilled) re-arms it, as before
            if (!waveAlive)
                _step = IsAbandonedDone() ? RolStatueStep::Done : RolStatueStep::Ready;
            return;
        }

        if (waveAlive)
            return;

        if (_step == RolStatueStep::Wave3)
        {
            // the last wave is down: the statue shakes and The Abandoned comes out
            DoCastSelf(SPELL_ROL_STATUE_SHAKE, true);
            BeginStep(RolStatueStep::Shake);
            return;
        }

        _clearedStep = _step;
        BeginStep(RolStatueStep::Cleared);
    }

private:
    void NextWave()
    {
        switch (_clearedStep)
        {
            case RolStatueStep::Wave1:
                DoCastSelf(SPELL_ROL_GREEN_EYES, true);
                BeginStep(RolStatueStep::Wave2);
                for (Position const& spot : RolStatueWave2Spots)
                    SummonWaveMob(NPC_ROL_GHOUL, spot);
                break;
            case RolStatueStep::Wave2:
                DoCastSelf(SPELL_ROL_RED_EYES, true);
                BeginStep(RolStatueStep::Wave3);
                SummonWaveMob(NPC_ROL_SKELETAL_SOLDIER, RolStatueSoldierSpot);
                SummonWaveMob(NPC_ROL_PLAGUE_GHOUL, RolStatuePlagueGhoulSpot);
                SummonWaveMob(NPC_ROL_SKELETAL_MAGE, RolStatueMageSpot);
                break;
            default:
                break;
        }
    }

    bool IsAbandonedDone() const
    {
        InstanceScript const* instance = me->GetInstanceScript();
        return instance && instance->GetBossState(CROL_ENC_THE_ABANDONED) == DONE;
    }

    void BeginStep(RolStatueStep step)
    {
        _step = step;
        _waveGuids.clear();
        _sinceStep = 0ms;
        _sinceCheck = 0ms;
    }

    void SummonWaveMob(uint32 entry, Position const& spot)
    {
        TempSummon* summon = me->SummonCreature(entry, spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat);
        if (!summon)
            return;

        _waveGuids.push_back(summon->GetGUID());
        if (summon->AI())
            summon->AI()->SetData(DATA_ROL_WAVE_ENGAGE, 1);
    }

    bool IsWaveAlive() const
    {
        for (ObjectGuid const& guid : _waveGuids)
            if (Creature* creature = ObjectAccessor::GetCreature(*me, guid))
                if (creature->IsAlive())
                    return true;
        return false;
    }

    GuidVector _waveGuids;
    RolStatueStep _step = RolStatueStep::Ready;
    RolStatueStep _clearedStep = RolStatueStep::Ready;
    Milliseconds _sinceStep = 0ms;
    Milliseconds _sinceCheck = 0ms;
};

void AddSC_classic_instance_ruins_of_lordaeron()
{
    new classic_instance_ruins_of_lordaeron();
    RegisterGameObjectAI(classic_go_rol_warm_kindling);
    RegisterCreatureAI(classic_npc_rol_statue_stalker);
}
