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

// Classic 1.60 (Forever): Krol'dok Stronghold (map 3039, Riverglades, levels 40-45). Encounters from the 70862
// DungeonEncounter.db2: 3450 Slavecrusher Grox, 3452 Twilight Commander Zarmok, 3453 Handler Ashka, 3449 Nar'gurk,
// 3451 Overseer Mugg (the creature is Overlord Mugg). Bossman Toof (264773) guards the way to Mugg with his shamans but has
// no encounter of his own.
//
// No sniff of this dungeon exists. The spells each boss casts are the ones live players' combat logs show (EG Link, Efficient
// Games, CC BY 4.0, client builds 70938 and 70959): Grox Knockdown and Bloodlust; Zarmok Strike, Rending Whirl and Enrage;
// Ashka Strike, Battle Shout and Command: Kill! with her wolves Snarlfang and Terrorhowl; Nar'gurk Shadow Bolt Volley and
// Convert (he takes a player's mind); Toof Mortal Strike and Demoralizing Shout; Mugg Set of Maces / Set of Mauls and Crushing
// Slam. The trash and its spawns are 2026_11_19_66. Grox's Force Compliance and Ashka's Command: Kill! are server-side dummies
// on live, so what they do here is ours: Command: Kill! sends both wolves at one player. Timers and damage values are INFERRED
// (picked for a level 40-45 group); a sniff of the fights should replace them.
//
// 19 Nov: timers checked against the live casts per pull (EG Link, builds 70205-70959, one pull of each boss, so thin data):
// each boss casts each spell once or twice a pull and Mugg leaps 4 times, so the repeats are set so a fight of the boss's
// live health (about 350 damage a second from a level 43 group, INFERRED) does about that. Mugg's Cleave was ours, not
// live (no Cleave in the pull, 4 Crushing Slams), so it is gone.
//
// 25 Dec: twelve live runs captured 5-8 Dec replace most of the above: the layout, patrols and gates (2026_12_28_15/_18),
// the boss lines (2026_12_28_16) and the spell timings below now follow those pulls.

#include "ScriptMgr.h"
#include "Creature.h"
#include "InstanceScript.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptedCreature.h"
#include "ScriptedEscortAI.h"
#include "SpellInfo.h"
#include "TemporarySummon.h"
#include "classic_dungeon_encounter_tracker.h"
#include <iterator>
#include <list>
#include <vector>

namespace
{
constexpr uint32 CLASSIC_KDS_MAP_ID = 3039;

enum ClassicKroldokBosses : uint32
{
    CKDS_ENC_GROX = 0,
    CKDS_ENC_ZARMOK = 1,
    CKDS_ENC_ASHKA = 2,
    CKDS_ENC_NARGURK = 3,
    CKDS_ENC_MUGG = 4,
    CKDS_ENC_MAX
};

enum ClassicKroldokCreatures : uint32
{
    NPC_KDS_GROX = 258966,
    NPC_KDS_ZARMOK = 258972,
    NPC_KDS_ASHKA = 259281,
    NPC_KDS_NARGURK = 258964,
    NPC_KDS_MUGG = 258968,
    NPC_KDS_TOOF = 264773,
    NPC_KDS_SHAMAN = 257888,            // Krol'dok Shaman: five stand with Toof
    NPC_KDS_CENTURION = 257885,         // Krol'dok Centurion: two stand with Mugg
    NPC_KDS_SNARLFANG = 259283,         // Ashka's wolves
    NPC_KDS_TERRORHOWL = 259285
};

enum ClassicKroldokSpells : uint32
{
    // the spells the live combat logs show for each boss
    SPELL_KDS_KNOCKDOWN = 11428,        // Grox
    SPELL_KDS_BLOODLUST = 21049,        // Grox
    SPELL_KDS_STRIKE = 12057,           // Zarmok, Ashka
    SPELL_KDS_RENDING_WHIRL = 1296130,  // Zarmok: charges his target, then Rending Whirl (1280011, damage and a bleed
                                        // around him) on arrival; live logs show both, one each time
    SPELL_KDS_ZARMOK_ENRAGE = 8599,
    SPELL_KDS_BATTLE_SHOUT = 9128,      // Ashka
    SPELL_KDS_COMMAND_KILL = 1282076,   // Ashka: live dummy, the wolves' attack is ours
    SPELL_KDS_SHADOW_BOLT_VOLLEY = 1280356, // Nar'gurk
    SPELL_KDS_CONVERT = 1280259,        // Nar'gurk: control of a player's mind
    SPELL_KDS_MORTAL_STRIKE = 16856,    // Toof
    SPELL_KDS_DEMORALIZING_SHOUT = 16244, // Toof
    SPELL_KDS_THUNDERCLAP = 15548,      // Toof (live logs: once a kill)
    SPELL_KDS_CRUSHING_SLAM = 1282397,  // damage and knock back where Mugg lands
    SPELL_KDS_MUGGS_FURY = 1282386,
    SPELL_KDS_SET_OF_MACES = 1282393,
    SPELL_KDS_SET_OF_MAULS = 1282394,
    SPELL_KDS_ENRAGE = 1284435          // not cast on live; only cleared on reset from older fights
};

// creature_text groups (2026_12_28_16): the lines live says, in the order of the 5-8 Dec captures
enum ClassicKroldokTexts : uint8
{
    SAY_KDS_AGGRO = 0,
    SAY_KDS_ZARMOK_ENRAGE = 1,          // emote with Enrage
    SAY_KDS_TOOF_DEATH = 1,
    SAY_KDS_MUGG_MACES = 1,
    SAY_KDS_MUGG_MAULS = 2
};

// The two locked gates (2026_12_28_18) stand closed when the group comes in, as in every live capture. Live shows the Guard
// Tower Portcullis open only after Zarmok's kill and the Krol'dok Gate shut up to Mugg's fight; what opens them on live is
// not in the captures, so these kills are INFERRED. Neither is on the way to a boss.
enum ClassicKroldokGates : uint32
{
    GO_KDS_GUARD_TOWER_PORTCULLIS = 701656,
    GO_KDS_KROLDOK_GATE = 701671
};

constexpr DoorData ClassicKroldokDoors[] =
{
    { GO_KDS_GUARD_TOWER_PORTCULLIS, CKDS_ENC_ZARMOK, EncounterDoorBehavior::OpenWhenDone },
    { GO_KDS_KROLDOK_GATE, CKDS_ENC_MUGG, EncounterDoorBehavior::OpenWhenDone }
};

constexpr ClassicDungeonBossEntry ClassicKroldokBossEntries[] =
{
    { CKDS_ENC_GROX, NPC_KDS_GROX },
    { CKDS_ENC_ZARMOK, NPC_KDS_ZARMOK },
    { CKDS_ENC_ASHKA, NPC_KDS_ASHKA },
    { CKDS_ENC_NARGURK, NPC_KDS_NARGURK },
    { CKDS_ENC_MUGG, NPC_KDS_MUGG }
};


void KdsCallGuards(Creature* me, uint32 entry, float range, Unit* who)
{
    std::list<Creature*> guards;
    me->GetCreatureListWithEntryInGrid(guards, entry, range);
    for (Creature* guard : guards)
        if (guard->IsAlive() && !guard->IsEngaged() && who)
            guard->AI()->AttackStart(who);
}

// a boss whose whole fight is a few spells on timers
struct KdsTimedSpell
{
    uint32 Spell;
    bool OnVictim;          // false: on itself (an area spell around it)
    Milliseconds First;
    Milliseconds RepeatMin;
    Milliseconds RepeatMax;
};

class KdsTimedBossAI : public ScriptedAI
{
public:
    KdsTimedBossAI(Creature* creature, std::initializer_list<KdsTimedSpell> spells) : ScriptedAI(creature), _spells(spells) { }

    void Reset() override { _events.Reset(); }

    void JustEngagedWith(Unit* /*who*/) override
    {
        for (uint32 i = 0; i < _spells.size(); ++i)
            _events.ScheduleEvent(i + 1, _spells[i].First);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 ev = _events.ExecuteEvent())
        {
            KdsTimedSpell const& spell = _spells[ev - 1];
            if (spell.OnVictim)
                DoCastVictim(spell.Spell);
            else
                DoCastSelf(spell.Spell);
            _events.Repeat(spell.RepeatMin, spell.RepeatMax);
        }
    }

protected:
    EventMap _events;
    std::vector<KdsTimedSpell> _spells;
};
}

class classic_instance_kroldok_stronghold : public InstanceMapScript
{
public:
    classic_instance_kroldok_stronghold() : InstanceMapScript("classic_instance_kroldok_stronghold", CLASSIC_KDS_MAP_ID) { }

    struct classic_instance_kroldok_stronghold_InstanceScript : public InstanceScript
    {
        classic_instance_kroldok_stronghold_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CKDS");
            SetBossNumber(CKDS_ENC_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CKDS_ENC_GROX, {{ 3450 }} },
                { CKDS_ENC_ZARMOK, {{ 3452 }} },
                { CKDS_ENC_ASHKA, {{ 3453 }} },
                { CKDS_ENC_NARGURK, {{ 3449 }} },
                { CKDS_ENC_MUGG, {{ 3451 }} }
            };
            LoadDungeonEncounterData(encounters);
            LoadDoorData(ClassicKroldokDoors);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicKroldokBossEntries };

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
        return new classic_instance_kroldok_stronghold_InstanceScript(map);
    }
};

// Slavecrusher Grox (the Redridge Prisoners stand with him): Knockdown on the tank and Bloodlust.
// Live (five pulls in the 5-7 Dec captures): he yells as he pulls, Knockdown 2-5 s in and again some 16 s later, Bloodlust
// 12-19 s in. His second yell goes with Force Compliance (1280081/1280085, at the pull and 16 s later), a spell we do not
// have yet. He walks his live patrol between the pens (waypoint path, 2026_12_28_15).
struct classic_boss_kds_grox : public KdsTimedBossAI
{
    classic_boss_kds_grox(Creature* creature) : KdsTimedBossAI(creature, {
        { SPELL_KDS_KNOCKDOWN, true, 3s, 16s, 17s },
        { SPELL_KDS_BLOODLUST, false, 15s, 45s, 50s } }) { }

    void JustEngagedWith(Unit* who) override
    {
        Talk(SAY_KDS_AGGRO);
        KdsTimedBossAI::JustEngagedWith(who);
    }
};

// Twilight Commander Zarmok: Strike on the tank, Rending Whirl (a charge, then damage and a bleed around him), and Enrage
// when he gets low.
struct classic_boss_kds_zarmok : public KdsTimedBossAI
{
    // live (six pulls): Strike from about 5 s and every 4-8 s, Rending Whirl 4-10 s in and every 12-14 s
    classic_boss_kds_zarmok(Creature* creature) : KdsTimedBossAI(creature, {
        { SPELL_KDS_STRIKE, true, 5s, 4s, 8s },
        { SPELL_KDS_RENDING_WHIRL, true, 6s, 12s, 14s } }) { }

    void JustEngagedWith(Unit* who) override
    {
        Talk(SAY_KDS_AGGRO);
        KdsTimedBossAI::JustEngagedWith(who);
    }

    void Reset() override
    {
        KdsTimedBossAI::Reset();
        _enraged = false;
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*type*/, SpellInfo const* /*spellInfo*/) override
    {
        if (!_enraged && me->HealthBelowPctDamaged(30, damage))     // INFERRED health
        {
            _enraged = true;
            DoCastSelf(SPELL_KDS_ZARMOK_ENRAGE, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
            Talk(SAY_KDS_ZARMOK_ENRAGE);
        }
    }

private:
    bool _enraged = false;
};

// War Handler Ashka: Strike and Battle Shout; Snarlfang and Terrorhowl fight with her, and Command: Kill! sends both of them
// at one player.
struct classic_boss_kds_ashka : public ScriptedAI
{
    classic_boss_kds_ashka(Creature* creature) : ScriptedAI(creature) { }

    enum : uint32 { EV_STRIKE = 1, EV_SHOUT, EV_COMMAND };

    void Reset() override { _events.Reset(); }

    void JustEngagedWith(Unit* who) override
    {
        Talk(SAY_KDS_AGGRO);
        KdsCallGuards(me, NPC_KDS_SNARLFANG, 25.0f, who);
        KdsCallGuards(me, NPC_KDS_TERRORHOWL, 25.0f, who);
        // live (three pulls): Battle Shout with her yell about 1 s in, Strike from about 5 s and every 4-8 s, Command: Kill!
        // about 10 s in and again some 27 s later
        _events.ScheduleEvent(EV_SHOUT, 1s);
        _events.ScheduleEvent(EV_STRIKE, 5s);
        _events.ScheduleEvent(EV_COMMAND, 10s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 ev = _events.ExecuteEvent())
        {
            switch (ev)
            {
                case EV_STRIKE: DoCastVictim(SPELL_KDS_STRIKE); _events.Repeat(4s, 8s); break;
                case EV_SHOUT: DoCastSelf(SPELL_KDS_BATTLE_SHOUT); _events.Repeat(60s); break;
                case EV_COMMAND:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                    {
                        DoCast(target, SPELL_KDS_COMMAND_KILL, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
                        for (uint32 entry : { NPC_KDS_SNARLFANG, NPC_KDS_TERRORHOWL })
                            if (Creature* wolf = me->FindNearestCreature(entry, 60.0f))
                                if (wolf->IsAIEnabled())
                                {
                                    AddThreat(target, 10000.0f, wolf);
                                    wolf->AI()->AttackStart(target);
                                }
                    }
                    _events.Repeat(26s, 28s);
                    break;
                default: break;
            }
        }
    }

private:
    EventMap _events;
};

// Nar'gurk the Corruptor: Shadow Bolt Volley, and Convert takes a player's mind for a while (not the tank).
struct classic_boss_kds_nargurk : public ScriptedAI
{
    classic_boss_kds_nargurk(Creature* creature) : ScriptedAI(creature) { }

    enum : uint32 { EV_CONVERT = 1, EV_VOLLEY };

    void Reset() override
    {
        _events.Reset();
        _secondVolley = false;
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        Talk(SAY_KDS_AGGRO);
        // live (three pulls): Shadow Bolt Volley twice, 3 s apart, from 2-3 s and again some 17 s later; Convert 11-15 s in
        _events.ScheduleEvent(EV_VOLLEY, 2s);
        _events.ScheduleEvent(EV_CONVERT, 12s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 ev = _events.ExecuteEvent())
        {
            switch (ev)
            {
                case EV_VOLLEY:
                    DoCastSelf(SPELL_KDS_SHADOW_BOLT_VOLLEY);
                    _secondVolley = !_secondVolley;
                    if (_secondVolley)
                        _events.Repeat(3s);
                    else
                        _events.Repeat(14s, 15s);
                    break;
                case EV_CONVERT:
                    // Convert carries the charm itself (SpellEffect: MOD_CHARM on the target); only with someone else left
                    // to fight, never the tank
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 30.0f, true))
                        DoCast(target, SPELL_KDS_CONVERT);
                    _events.Repeat(30s, 35s);
                    break;
                default: break;
            }
        }
    }

private:
    EventMap _events;
    bool _secondVolley = false;
};

// Bossman Toof (on the way to Mugg, no encounter of his own): Mortal Strike, Demoralizing Shout and Thunderclap (all three in the
// live logs; Thunderclap timer INFERRED), and his shamans join him.
struct classic_boss_kds_toof : public KdsTimedBossAI
{
    // live (three pulls): Mortal Strike about 4-8 s in, Demoralizing Shout 1-2 s after it, Thunderclap some 6 s after that;
    // "To battle! Defend the bridge!" as he pulls and his dying words for Mugg
    classic_boss_kds_toof(Creature* creature) : KdsTimedBossAI(creature, {
        { SPELL_KDS_MORTAL_STRIKE, true, 5s, 15s, 20s },
        { SPELL_KDS_DEMORALIZING_SHOUT, false, 7s, 25s, 30s },
        { SPELL_KDS_THUNDERCLAP, false, 13s, 25s, 30s } }) { }

    void JustEngagedWith(Unit* who) override
    {
        Talk(SAY_KDS_AGGRO);
        KdsTimedBossAI::JustEngagedWith(who);
        KdsCallGuards(me, NPC_KDS_SHAMAN, 25.0f, who);
    }

    void JustDied(Unit* /*killer*/) override
    {
        Talk(SAY_KDS_TOOF_DEATH);
    }
};

// Overlord Mugg (top of the stronghold). Live (three pulls in the 5-6 Dec captures): Mugg's Fury with "fists" as he pulls,
// three leaps onto players about 2 s apart (Crushing Slam: damage and a knock back where he lands) from about 6-9 s and
// again some 22-25 s later, the set of maces about half way down ("sticks and stones") and the mauls near the end ("more
// stones, more sticks"). Live never casts Enrage 1284435 in his fight. Health points INFERRED from the pull times. The two Krol'dok Centurions who stand
// with him (the live kills put them 7-8 y from him) join his fight.
struct classic_boss_kds_mugg : public ScriptedAI
{
    classic_boss_kds_mugg(Creature* creature) : ScriptedAI(creature) { }

    enum : uint32 { EV_LEAP = 1 };
    static constexpr uint8 LeapsPerBurst = 3;
    static constexpr uint32 PointLeap = 1;

    void Reset() override
    {
        _events.Reset();
        _maces = false;
        _mauls = false;
        _leapsLeft = 0;
        me->RemoveAurasDueToSpell(SPELL_KDS_SET_OF_MACES);
        me->RemoveAurasDueToSpell(SPELL_KDS_SET_OF_MAULS);
        me->RemoveAurasDueToSpell(SPELL_KDS_MUGGS_FURY);
        me->RemoveAurasDueToSpell(SPELL_KDS_ENRAGE);
    }

    void JustEngagedWith(Unit* who) override
    {
        DoCastSelf(SPELL_KDS_MUGGS_FURY, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        Talk(SAY_KDS_AGGRO);
        KdsCallGuards(me, NPC_KDS_CENTURION, 20.0f, who);
        _events.ScheduleEvent(EV_LEAP, 6s);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*type*/, SpellInfo const* /*spellInfo*/) override
    {
        if (!_maces && me->HealthBelowPctDamaged(50, damage))
        {
            _maces = true;
            me->RemoveAurasDueToSpell(SPELL_KDS_MUGGS_FURY);
            DoCastSelf(SPELL_KDS_SET_OF_MACES, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
            Talk(SAY_KDS_MUGG_MACES);
        }
        else if (_maces && !_mauls && me->HealthBelowPctDamaged(25, damage))
        {
            _mauls = true;
            me->RemoveAurasDueToSpell(SPELL_KDS_SET_OF_MACES);
            DoCastSelf(SPELL_KDS_SET_OF_MAULS, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
            Talk(SAY_KDS_MUGG_MAULS);
        }
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE || id != PointLeap)
            return;
        // the client's own value: a Forever spell, its base points are a share of the expected creature spell damage at
        // Mugg's level (SpellEffectInfo::UsesClassicFlatBasePoints), so a flat number here would multiply it many times
        me->CastSpell(me->GetPosition(), SPELL_KDS_CRUSHING_SLAM, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;
        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING | UNIT_STATE_JUMPING))
            return;

        while (uint32 ev = _events.ExecuteEvent())
        {
            switch (ev)
            {
                case EV_LEAP:
                    if (!_leapsLeft)
                        _leapsLeft = LeapsPerBurst;
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        me->GetMotionMaster()->MoveJump(PointLeap, target->GetPosition(), 25.0f, {}, 8.0f);
                    if (--_leapsLeft)
                        _events.Repeat(2s);
                    else
                        _events.Repeat(20s, 23s);
                    break;
                default: break;
            }
        }
    }

private:
    EventMap _events;
    bool _maces = false;
    bool _mauls = false;
    uint8 _leapsLeft = 0;
};

// Marcus Tilwell (259253), a prisoner by Slavecrusher Grox: "Krol'dok No More!" (94969, Alliance) has the party walk him out
// of the stronghold. The quest is live (EG Link); no sniff exists, so the walk, the wait for the turn-in and his lines are ours.
// He stays silent and gives no quest while Grox lives. Once the escort starts he walks the cleared way back to the entrance
// (the navmesh-checked bot route of 0046, Grox to the door), completes the quest for the group there, and waits a few
// minutes for the turn-in before he leaves. If he dies the escort fails for the group (EscortAI); if the party leaves him
// he slips away and comes back to his spot.
enum ClassicKroldokMarcus : uint32
{
    QUEST_KDS_KROLDOK_NO_MORE = 94969,
    SAY_KDS_MARCUS_START = 0,
    SAY_KDS_MARCUS_ATTACKED = 1,
    SAY_KDS_MARCUS_SAFE = 2
};

// from his spot by Grox back to the entrance (route 0046 points 13 to 0)
constexpr Position KdsMarcusPath[] =
{
    { -7519.87f, -3851.64f, 124.14f },
    { -7521.00f, -3827.13f, 125.11f },
    { -7527.38f, -3806.58f, 125.23f },
    { -7530.13f, -3788.98f, 131.98f },
    { -7518.27f, -3774.67f, 139.01f },
    { -7522.76f, -3755.02f, 141.14f },
    { -7528.53f, -3737.49f, 147.93f },
    { -7542.73f, -3726.40f, 151.17f },
    { -7563.20f, -3720.53f, 153.01f },
    { -7583.47f, -3719.33f, 156.61f },
    { -7601.38f, -3716.18f, 157.43f },
    { -7620.36f, -3719.29f, 157.44f },
    { -7640.49f, -3716.40f, 157.43f },
    { -7659.97f, -3713.10f, 157.51f, 0.17f }
};

constexpr uint32 KDS_MARCUS_LAST_POINT = std::size(KdsMarcusPath) - 1;
constexpr Milliseconds KDS_MARCUS_TURN_IN_WAIT = 3min;

struct classic_npc_kds_marcus_tilwell : public EscortAI
{
    classic_npc_kds_marcus_tilwell(Creature* creature) : EscortAI(creature) { }

    void JustAppeared() override
    {
        EscortAI::JustAppeared();
        me->RestoreFaction();
        me->SetImmuneToNPC(true);
        _saidAttacked = false;
        _safe = false;
        _gateTimer = 0;
        UpdateQuestGiver();
    }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_KDS_KROLDOK_NO_MORE || HasEscortState(STATE_ESCORT_ESCORTING))
            return;

        me->RemoveNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        me->SetFaction(FACTION_ESCORTEE_A_NEUTRAL_PASSIVE);
        me->SetImmuneToNPC(false);

        ResetPath();
        for (uint32 i = 0; i < std::size(KdsMarcusPath); ++i)
            AddWaypoint(i, KdsMarcusPath[i].GetPositionX(), KdsMarcusPath[i].GetPositionY(), KdsMarcusPath[i].GetPositionZ(),
                KdsMarcusPath[i].GetOrientation(), {}, false);

        SetDespawnAtEnd(false);
        Start(true, player->GetGUID(), quest);
        Talk(SAY_KDS_MARCUS_START, player);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        if (!_saidAttacked && HasEscortState(STATE_ESCORT_ESCORTING))
        {
            _saidAttacked = true;
            Talk(SAY_KDS_MARCUS_ATTACKED);
        }
    }

    void WaypointReached(uint32 waypointId, uint32 /*pathId*/) override
    {
        if (waypointId != KDS_MARCUS_LAST_POINT)
            return;

        _safe = true;
        Player* player = GetPlayerForEscort();
        if (player)
            player->GroupEventHappens(QUEST_KDS_KROLDOK_NO_MORE, me);
        Talk(SAY_KDS_MARCUS_SAFE, player);

        me->RestoreFaction();
        me->SetImmuneToNPC(true);
        me->SetNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        me->DespawnOrUnsummon(KDS_MARCUS_TURN_IN_WAIT);
    }

    void UpdateEscortAI(uint32 diff) override
    {
        if (!HasEscortState(STATE_ESCORT_ESCORTING) && !_safe)
        {
            if (_gateTimer <= diff)
            {
                UpdateQuestGiver();
                _gateTimer = 1000;
            }
            else
                _gateTimer -= diff;
        }

        EscortAI::UpdateEscortAI(diff);
    }

private:
    // the quest is offered only once Slavecrusher Grox is dead
    void UpdateQuestGiver()
    {
        InstanceScript* instance = me->GetInstanceScript();
        if (instance && instance->GetBossState(CKDS_ENC_GROX) == DONE)
            me->SetNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        else
            me->RemoveNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
    }

    bool _saidAttacked = false;
    bool _safe = false;
    uint32 _gateTimer = 0;
};

void AddSC_classic_instance_kroldok_stronghold()
{
    new classic_instance_kroldok_stronghold();
    RegisterCreatureAI(classic_npc_kds_marcus_tilwell);
    RegisterCreatureAI(classic_boss_kds_grox);
    RegisterCreatureAI(classic_boss_kds_zarmok);
    RegisterCreatureAI(classic_boss_kds_ashka);
    RegisterCreatureAI(classic_boss_kds_nargurk);
    RegisterCreatureAI(classic_boss_kds_toof);
    RegisterCreatureAI(classic_boss_kds_mugg);
}
