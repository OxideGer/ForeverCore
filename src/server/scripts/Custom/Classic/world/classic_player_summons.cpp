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

// Classic 1.60: the guardians players summon from items and class spells, and what each does on its own.
// Live numbers where a measurement exists (wowsims/forever docs/evidence, MIT: EV-0241 Battle Chicken, EV-0270 Arcanite Dragonling);
// the rest is the vanilla behaviour of VMaNGOS src/scripts/world/npcs_special.cpp and its EventAI (ScriptDev2 lineage, GPL-2).
//
// These guardians have no charm info (they are not controllable pets), so they fight what their owner or the owner's pet fights
// (Creature::SelectVictim) and go back to following the owner when that is over (CreatureAI::EnterEvadeMode).

#include "ScriptMgr.h"
#include "CellImpl.h"
#include "Creature.h"
#include "GridNotifiersImpl.h"
#include "MotionMaster.h"
#include "Unit.h"
#include "ObjectAccessor.h"
#include "ScriptedCreature.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "TemporarySummon.h"

namespace
{
    // Cast time of a spell the guardian hardcasts, so the next cast is timed from the cast end as measured live.
    Milliseconds CastTimeOf(uint32 spellId)
    {
        if (SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE))
            return Milliseconds(spellInfo->CalcCastTime());
        return 0ms;
    }

    // The engineers' guardians have their owner's level and next to no health or damage of their own (EV-0241, EV-0270): a dragonling's come
    // from its passive spell, the chicken's from its summon. To be called in the first update and not when summoned: the summoning spell sets
    // the stats for the engineer's skill after that.
    void SetGadgetStats(Creature* me, uint32 health, float damage, uint32 passiveSpell)
    {
        TempSummon* summon = me->ToTempSummon();
        Unit* owner = summon ? summon->GetSummonerUnit() : nullptr;
        if (!owner || !me->IsGuardian())
            return;

        static_cast<Guardian*>(me)->InitStatsForLevel(owner->GetLevel());
        me->SetCreateHealth(health);
        me->SetCreateStat(STAT_STRENGTH, 10.0f);            // no attack power: the logged swings hold none
        me->SetBaseWeaponDamage(BASE_ATTACK, MINDAMAGE, damage);
        me->SetBaseWeaponDamage(BASE_ATTACK, MAXDAMAGE, damage);
        me->UpdateAllStats();
        if (passiveSpell)
            me->CastSpell(me, passiveSpell, true);
        me->SetFullHealth();
    }
}

/*######
## Explosive Sheep (2675), Explosive Sheep 4074; Pet Bomb (8937), Goblin Bomb Dispenser
######*/

// "Will charge at a nearby enemy and explode ... Lasts for 3 min or until it explodes" and "a mobile bomb that charges the nearest enemy and
// explodes": they run at the nearest enemy of their owner and blow up next to it (a fire blast on the enemies around, then they are gone).
// One that never reaches an enemy blows up after 3 minutes (VMaNGOS npc_explosive_sheep): the summon spell has no duration of its own.
// The client summons the sheep as no guardian: it is not told of its owner's fights and would keep the monster faction of its template.
enum ExplosiveSheep
{
    NPC_PET_BOMB                    = 8937,

    SPELL_EXPLOSIVE_SHEEP           = 4050,
    SPELL_PET_BOMB_EXPLOSION        = 13259,
    SPELL_SHEEP_STEALTH_DETECTION   = 8279
};

struct classic_npc_explosive_sheep : public ScriptedAI
{
    explicit classic_npc_explosive_sheep(Creature* creature) : ScriptedAI(creature) { }

    static constexpr Milliseconds LIFETIME = 3min;
    static constexpr Milliseconds LOOK_INTERVAL = 500ms;
    static constexpr float SEARCH_RANGE = 30.0f;

    void AttackStart(Unit* /*who*/) override { }

    void MoveInLineOfSight(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        if (!me->IsAlive())
            return;

        if (!_started)
        {
            _started = true;
            me->SetReactState(REACT_PASSIVE);
            if (Unit* owner = me->GetCharmerOrOwner())
                me->SetFaction(owner->GetFaction());
            if (me->GetEntry() != NPC_PET_BOMB)
                DoCastSelf(SPELL_SHEEP_STEALTH_DETECTION, true);
        }

        _lived += Milliseconds(diff);
        if (_lived >= LIFETIME)
        {
            Explode();
            return;
        }

        _nextLook -= Milliseconds(diff);
        if (_nextLook > 0ms)
            return;
        _nextLook = LOOK_INTERVAL;

        Unit* target = ObjectAccessor::GetUnit(*me, _targetGuid);
        if (!target || !IsEnemy(target) || !me->IsWithinDist(target, SEARCH_RANGE * 1.5f))
        {
            target = FindNearestEnemy();
            if (target)
                me->GetMotionMaster()->MoveChase(target);
            else if (!_targetGuid.IsEmpty())
            {
                me->GetMotionMaster()->Clear();
                if (Unit* owner = me->GetCharmerOrOwner())
                    me->GetMotionMaster()->MoveFollow(owner, PET_FOLLOW_DIST, me->GetFollowAngle());
            }
            _targetGuid = target ? target->GetGUID() : ObjectGuid::Empty;
        }

        if (target && me->IsWithinMeleeRange(target))
            Explode();
    }

private:
    void Explode()
    {
        DoCastSelf(me->GetEntry() == NPC_PET_BOMB ? SPELL_PET_BOMB_EXPLOSION : SPELL_EXPLOSIVE_SHEEP, true);
    }

    // hostile, or already fighting the owner: a neutral animal on the way is no target
    bool IsEnemy(Unit const* unit) const
    {
        if (!unit->IsAlive() || !me->IsValidAttackTarget(unit) || !me->CanSeeOrDetect(unit) || !me->IsWithinLOSInMap(unit))
            return false;
        Unit const* owner = me->GetCharmerOrOwner();
        return me->IsHostileTo(unit) || (owner && owner->IsInCombatWith(unit));
    }

    Unit* FindNearestEnemy() const
    {
        std::vector<Unit*> units;
        Trinity::AnyUnfriendlyUnitInObjectRangeCheck check(me, me, SEARCH_RANGE);
        Trinity::UnitListSearcher searcher(me, units, check);
        Cell::VisitAllObjects(me, searcher, SEARCH_RANGE);

        Unit* nearest = nullptr;
        for (Unit* unit : units)
            if (IsEnemy(unit) && (!nearest || me->GetDistanceOrder(unit, nearest)))
                nearest = unit;
        return nearest;
    }

    bool _started = false;
    Milliseconds _lived = 0ms;
    Milliseconds _nextLook = 0ms;
    ObjectGuid _targetGuid;
};

/*######
## Battle Chicken (8836), Gnomish Battle Chicken 23133 -> 13166
######*/

// Live (EV-0241): 90 s at the owner's level with the summon's base points (800) as health. Battle Squawk 23060 once, uniform 0 to 15 s
// after the summon, on itself and its owner. It hits for 1, or 101 under Chicken Fury. Chicken Fury 13168 on itself, first uniform 0 to
// 30 s after the summon, then every 15 to 30 s. (VMaNGOS cast the Squawk 30 to 80 s in and the Fury whenever the chicken took damage; live shows neither.)
enum BattleChicken
{
    SPELL_BATTLE_SQUAWK     = 23060,
    SPELL_CHICKEN_FURY      = 13168
};

struct classic_npc_battle_chicken : public ScriptedAI
{
    explicit classic_npc_battle_chicken(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();

        _scheduler.Schedule(0s, 15s, [this](TaskContext /*task*/)
        {
            DoCastSelf(SPELL_BATTLE_SQUAWK, true);
        });
        _scheduler.Schedule(0s, 30s, [this](TaskContext task)
        {
            DoCastSelf(SPELL_CHICKEN_FURY, true);
            task.Repeat(15s, 30s);
        });
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_started)
        {
            _started = true;
            if (SpellInfo const* summonSpell = sSpellMgr->GetSpellInfo(me->m_unitData->CreatedBySpell, DIFFICULTY_NONE))
                if (int32 health = int32(summonSpell->GetEffect(EFFECT_0).BasePoints); health > 1)
                    SetGadgetStats(me, health, 1.0f, 0);
        }

        _scheduler.Update(diff);

        if (!UpdateVictim())
            return;
    }

private:
    TaskScheduler _scheduler;
    bool _started = false;
};

/*######
## Arcanite Dragonling (12473), Arcanite Dragonling 19804
######*/

// Live (EV-0270): Flame Buffet 9658 at its target 6 to 24 s after the summon, then 7 to 20 s after each cast end; Flame Breath 8873
// first 2 to 65 s after the summon, then 40 to 60 s after each cast end; with both due, Flame Buffet goes first. A cast waits for a
// target. (VMaNGOS: Buffet every 22.5 s from 5 s, Breath every 10 to 60 s.) Its health (700) and its damage (115 a swing) come from its
// passive 23052.
enum ArcaniteDragonling
{
    SPELL_DRAGONLING_FLAME_BUFFET   = 9658,
    SPELL_DRAGONLING_FLAME_BREATH   = 8873,
    SPELL_ARCANITE_DRAGONLING       = 23052,

    EVENT_DRAGONLING_FLAME_BUFFET   = 1,
    EVENT_DRAGONLING_FLAME_BREATH   = 2
};

struct classic_npc_arcanite_dragonling : public ScriptedAI
{
    explicit classic_npc_arcanite_dragonling(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();
        _events.Reset();
        _events.ScheduleEvent(EVENT_DRAGONLING_FLAME_BUFFET, 6s, 24s);
        _events.ScheduleEvent(EVENT_DRAGONLING_FLAME_BREATH, 2s, 65s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_started)
        {
            _started = true;
            SetGadgetStats(me, 1, 0.0f, SPELL_ARCANITE_DRAGONLING);
        }

        // The timers run from the summon, in or out of a fight; a cast that comes due with no target waits for one.
        _events.Update(diff);

        if (!UpdateVictim())
        {
            if (_events.GetTimeUntilEvent(EVENT_DRAGONLING_FLAME_BUFFET) <= 0ms)
                _events.RescheduleEvent(EVENT_DRAGONLING_FLAME_BUFFET, 0s);
            if (_events.GetTimeUntilEvent(EVENT_DRAGONLING_FLAME_BREATH) <= 0ms)
                _events.RescheduleEvent(EVENT_DRAGONLING_FLAME_BREATH, 0s);
            return;
        }

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        // Flame Buffet first when both are due
        if (_events.GetTimeUntilEvent(EVENT_DRAGONLING_FLAME_BUFFET) <= 0ms)
        {
            if (DoCastVictim(SPELL_DRAGONLING_FLAME_BUFFET) == SPELL_CAST_OK)
            {
                _events.CancelEvent(EVENT_DRAGONLING_FLAME_BUFFET);
                _events.ScheduleEvent(EVENT_DRAGONLING_FLAME_BUFFET, CastTimeOf(SPELL_DRAGONLING_FLAME_BUFFET) + randtime(7s, 20s));
                return;
            }
        }
        else if (_events.GetTimeUntilEvent(EVENT_DRAGONLING_FLAME_BREATH) <= 0ms)
        {
            if (DoCastVictim(SPELL_DRAGONLING_FLAME_BREATH) == SPELL_CAST_OK)
            {
                _events.CancelEvent(EVENT_DRAGONLING_FLAME_BREATH);
                _events.ScheduleEvent(EVENT_DRAGONLING_FLAME_BREATH, CastTimeOf(SPELL_DRAGONLING_FLAME_BREATH) + randtime(40s, 60s));
                return;
            }
        }
    }

private:
    EventMap _events;
    bool _started = false;
};

/*######
## Mechanical Dragonling (2678), Mechanical Dragonling 4073; Mithril Dragonling (8615), Mithril Mechanical Dragonling 12749
######*/

// The same rule as the Arcanite Dragonling with their own passives; no live log shows them.
enum LesserDragonlings
{
    NPC_MITHRIL_DRAGONLING          = 8615,

    SPELL_MITHRIL_DRAGONLING        = 23050,
    SPELL_MECHANICAL_DRAGONLING     = 23051
};

struct classic_npc_lesser_dragonling : public ScriptedAI
{
    explicit classic_npc_lesser_dragonling(Creature* creature) : ScriptedAI(creature) { }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (!_started)
        {
            _started = true;
            SetGadgetStats(me, 1, 0.0f, me->GetEntry() == NPC_MITHRIL_DRAGONLING ? SPELL_MITHRIL_DRAGONLING : SPELL_MECHANICAL_DRAGONLING);
        }

        UpdateVictim();
    }

private:
    bool _started = false;
};

/*######
## Guardian Felhunter (10656), Spiked Collar 8176; Vanquished Tentacle (15901), Vanquished Tentacle of C'Thun 26270
######*/

// "Will protect you" and "to your aid": the client summons these two as plain allies, which neither follow their owner nor are told of the
// owner's fights, so they look for themselves.
struct ClassicItemProtectorAI : public ScriptedAI
{
    explicit ClassicItemProtectorAI(Creature* creature) : ScriptedAI(creature) { }

    static constexpr Milliseconds LOOK_INTERVAL = 500ms;

protected:
    void JoinOwnersFight(uint32 diff)
    {
        Unit* owner = me->GetCharmerOrOwner();
        if (!owner || me->IsEngaged())
            return;

        _nextLook -= Milliseconds(diff);
        if (_nextLook > 0ms)
            return;
        _nextLook = LOOK_INTERVAL;

        Unit* target = owner->GetVictim();
        if (!target && !owner->getAttackers().empty())
            target = *owner->getAttackers().begin();
        if (target && me->CanStartAttack(target, true))
            me->EngageWithTarget(target);
    }

private:
    Milliseconds _nextLook = 0ms;
};

// VMaNGOS npc_felhound_minion: Mana Burn 15980 on a target that uses mana, first 1 to 2.5 s into the fight, then every 9.8 to 15.2 s.
enum GuardianFelhunter
{
    SPELL_GUARDIAN_FELHUNTER_MANA_BURN = 15980
};

struct classic_npc_guardian_felhunter : public ClassicItemProtectorAI
{
    explicit classic_npc_guardian_felhunter(Creature* creature) : ClassicItemProtectorAI(creature) { }

    void Reset() override
    {
        _manaBurnIn = randtime(1s, 2500ms);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_started)
        {
            _started = true;
            if (Unit* owner = me->GetCharmerOrOwner())
                me->GetMotionMaster()->MoveFollow(owner, PET_FOLLOW_DIST, me->GetFollowAngle());
        }

        JoinOwnersFight(diff);

        if (!UpdateVictim())
            return;

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        _manaBurnIn -= Milliseconds(diff);
        if (_manaBurnIn <= 0ms)
        {
            if (me->GetVictim()->GetPowerType() == POWER_MANA)
                DoCastVictim(SPELL_GUARDIAN_FELHUNTER_MANA_BURN);
            _manaBurnIn = randtime(9800ms, 15200ms);
            return;
        }
    }

private:
    Milliseconds _manaBurnIn = 0ms;
    bool _started = false;
};

enum VanquishedTentacle
{
    SPELL_TENTACLE_BIRTH = 26262
};

struct classic_npc_vanquished_tentacle : public ClassicItemProtectorAI
{
    explicit classic_npc_vanquished_tentacle(Creature* creature) : ClassicItemProtectorAI(creature) { }

    void UpdateAI(uint32 diff) override
    {
        if (!_started)
        {
            _started = true;
            me->SetControlled(true, UNIT_STATE_ROOT);
            DoCastSelf(SPELL_TENTACLE_BIRTH, true);
        }

        JoinOwnersFight(diff);
        UpdateVictim();
    }

private:
    bool _started = false;
};

/*######
## Timbermaw Ancestor (15720), Defender of the Timbermaw 26066; Barkskin Ancestor (265155), Defender of the Barkskin 1294063
######*/

// VMaNGOS EventAI 15720 and spell list 157200: defensive; Healing Wave 26097 on its owner when the owner is under half health (every
// 7 s at most), else its Lightning Bolt (our creature spell, 20295) at its target.
enum TimbermawAncestor
{
    SPELL_TIMBERMAW_HEALING_WAVE    = 26097,
    SPELL_TIMBERMAW_LIGHTNING_BOLT  = 20295
};

struct classic_npc_timbermaw_ancestor : public ScriptedAI
{
    explicit classic_npc_timbermaw_ancestor(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();
        me->SetReactState(REACT_DEFENSIVE);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_healIn > 0ms)
            _healIn -= Milliseconds(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        if (_healIn <= 0ms)
            if (TempSummon* summon = me->ToTempSummon())
                if (Unit* owner = summon->GetSummonerUnit())
                    if (owner->IsAlive() && owner->HealthBelowPct(50) && me->IsWithinDistInMap(owner, 40.0f))
                        if (me->CastSpell(owner, SPELL_TIMBERMAW_HEALING_WAVE) == SPELL_CAST_OK)
                        {
                            _healIn = 7s;
                            return;
                        }

        if (!UpdateVictim())
            return;

        DoCastVictim(SPELL_TIMBERMAW_LIGHTNING_BOLT);
    }

private:
    Milliseconds _healIn = 0ms;
};

/*######
## Alarm-o-Bot (14434), Gnomish Alarm-o-Bot 23004
######*/

// VMaNGOS EventAI 14434 (1.10 and later): no melee; Alarm-o-bot 23002 (it strips stealth from the enemies around it) 3 s after the
// summon and then every 7 s, in a fight or out of one.
enum AlarmOBot
{
    SPELL_ALARM_O_BOT = 23002
};

struct classic_npc_alarm_o_bot : public ScriptedAI
{
    explicit classic_npc_alarm_o_bot(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();
        SetCombatMovement(false);
        me->SetReactState(REACT_PASSIVE);
        _scheduler.Schedule(3s, [this](TaskContext task)
        {
            DoCastSelf(SPELL_ALARM_O_BOT);
            task.Repeat(7s);
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
};

/*######
## Target Dummy (2673), Advanced Target Dummy (2674), Masterwork Target Dummy (12426)
######*/

// Vanilla (cMaNGOS ACID creature_ai_scripts 2673xx, 2674xx, 1242601): they stand still, draw the monsters around them and break after 15 s.
// Their owner may loot them for parts, whoever broke them.
enum TargetDummies
{
    NPC_ADVANCED_TARGET_DUMMY       = 2674,
    NPC_MASTERWORK_TARGET_DUMMY     = 12426,

    SPELL_TARGET_DUMMY_SPAWN        = 4507,     // taunts the enemies around it once
    SPELL_TARGET_DUMMY              = 4044,     // threat on the enemies around it every 3 s
    SPELL_ADVANCED_TARGET_DUMMY     = 4048,
    SPELL_MASTERWORK_TARGET_DUMMY   = 19809
};

struct classic_npc_target_dummy : public ScriptedAI
{
    explicit classic_npc_target_dummy(Creature* creature) : ScriptedAI(creature) { }

    static constexpr Milliseconds LIFETIME = 15s;

    void JustAppeared() override { }        // no following

    void AttackStart(Unit* /*who*/) override { }

    void MoveInLineOfSight(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        if (!_started)
        {
            _started = true;
            me->SetReactState(REACT_PASSIVE);
            me->GetMotionMaster()->Clear();
            me->SetControlled(true, UNIT_STATE_ROOT);
            if (Unit* owner = me->GetCharmerOrOwner())
                me->SetTappedBy(owner, false);

            DoCastSelf(SPELL_TARGET_DUMMY_SPAWN, true);
            switch (me->GetEntry())
            {
                case NPC_ADVANCED_TARGET_DUMMY:
                    DoCastSelf(SPELL_ADVANCED_TARGET_DUMMY, true);
                    break;
                case NPC_MASTERWORK_TARGET_DUMMY:
                    DoCastSelf(SPELL_MASTERWORK_TARGET_DUMMY, true);
                    break;
                default:
                    DoCastSelf(SPELL_TARGET_DUMMY, true);
                    break;
            }
        }

        _lived += Milliseconds(diff);
        if (_lived < LIFETIME)
            return;

        // killed by its owner, so that it leaves loot (a creature that kills itself leaves none); it gives no experience (flags_extra)
        if (Unit* owner = me->GetCharmerOrOwner())
            Unit::Kill(owner, me, false);
        else
            me->DespawnOrUnsummon();
    }

private:
    bool _started = false;
    Milliseconds _lived = 0ms;
};

/*######
## Eye of Kilrogg (4277), Eye of Kilrogg 126 (and its rune copy 445870)
######*/

// The summon spell puts its own aura on the warlock while the Eye is up. Cancelling that aura sends the Eye away and returns control
// to the warlock; a dead Eye takes the aura with it (Puppet::Update), as in VMaNGOS npc_summon_possessed.
class classic_spell_eye_of_kilrogg : public AuraScript
{
    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        for (Unit* controlled : target->m_Controlled)
        {
            if (controlled->GetEntry() != NPC_EYE_OF_KILROGG || *controlled->m_unitData->CreatedBySpell != int32(GetId()))
                continue;

            if (TempSummon* eye = controlled->ToTempSummon(); eye && eye->IsAlive())
                eye->UnSummon();
            break;
        }
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_eye_of_kilrogg::HandleRemove, EFFECT_1, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }

    static constexpr uint32 NPC_EYE_OF_KILROGG = 4277;
};

void AddSC_classic_player_summons()
{
    RegisterCreatureAI(classic_npc_explosive_sheep);
    RegisterCreatureAI(classic_npc_battle_chicken);
    RegisterCreatureAI(classic_npc_arcanite_dragonling);
    RegisterCreatureAI(classic_npc_lesser_dragonling);
    RegisterCreatureAI(classic_npc_guardian_felhunter);
    RegisterCreatureAI(classic_npc_vanquished_tentacle);
    RegisterCreatureAI(classic_npc_timbermaw_ancestor);
    RegisterCreatureAI(classic_npc_alarm_o_bot);
    RegisterCreatureAI(classic_npc_target_dummy);
    RegisterSpellScript(classic_spell_eye_of_kilrogg);
}
