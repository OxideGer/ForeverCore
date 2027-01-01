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

// Classic 1.60 (Forever): the two raids live opened on 9 Dec 2026, Hyjal Summit (map 2981, 20 players, 13 bosses) and
// The Barrow Deeps (map 3052, 10 players, 8 bosses). EARLY VERSION: no sniff of either raid exists yet, so the bosses are
// simple stand-ins (their own SmartAI: melee plus the few spells the client and DBM name for them) that drop the loot the
// public loot reads list. These scripts only keep the boss states, so kills save to the weekly raid lock and the client gets
// ENCOUNTER_START / ENCOUNTER_END / BOSS_KILL. Replace the stand-ins boss by boss as live data appears.
//
// Encounter ids: client 71346 DungeonEncounter (opened by the live keys, raidkeys-1210; Hyjal 3337-3349 also in the live
// hotfix cache, push 114938). 3488 Umbrinoth is in the client too but not on live yet; since
// 2026_12_16_82 he is the last boss; live id 259913 since 2026_12_19_80. Creature ids: DBM-Vanilla for Chillhowl 259867 /
// Well of Sorrow 259866; every other boss is a stand-in entry 8387000-8387027 (2026_12_10_90 world SQL) until the live
// creature is known. Live ids (world 2026_12_10_97, ForeverDB loot
// lists): Bandalar 249790, Old Gloomlurker 250070, Tracker Stillwind 250074, Gharalis 250075, Ancient of Decay 250076,
// Kathris 250077, Khalith 259902, Elder Tangleclaw 259904; part 2 (world 2026_12_10_98): Time-Lost Battalion 263564,
// Sylvestris 257638, Anara 249787, Elder Minderel 253861, Nythus 250078, Amethrax 259907.

#include "ScriptMgr.h"
#include "InstanceScript.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "Log.h"
#include "Map.h"
#include "MotionMaster.h"
#include "SpellAuraEffects.h"
#include "TemporarySummon.h"
#include "SpellScript.h"
#include "Unit.h"
#include "SpellScript.h"
#include "Unit.h"
#include "classic_dungeon_encounter_tracker.h"
#include "Containers.h"
#include "CreatureTextMgr.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Group.h"
#include "AreaTrigger.h"
#include "AreaTriggerAI.h"
#include "ScriptedCreature.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

namespace
{
constexpr uint32 CLASSIC_HYJAL_SUMMIT_MAP_ID = 2981;
constexpr uint32 CLASSIC_BARROW_DEEPS_MAP_ID = 3052;

enum ClassicHyjalSummitBosses : uint32
{
    CHS_BANDALAR = 0,           // 3337 Bandalar, Summit Guardian
    CHS_OLD_GLOOMLURKER,        // 3338
    CHS_TIME_LOST_BATTALION,    // 3339
    CHS_SYLVESTRIS,             // 3340 Sylvestris and Stormwraith
    CHS_PRIESTESS_ECLIPSE,      // 3341 Priestess of the Eclipse (Anara Chillwind)
    CHS_RESTORATION_ALARO,      // 3342 The Restoration of Ala'ro (Elder Minderel)
    CHS_TRACKER_STILLWIND,      // 3343
    CHS_ANCIENT_OF_DECAY,       // 3344
    CHS_GHARALIS,               // 3345 Gharalis the Abyssal
    CHS_KATHRIS,                // 3346 Kathris the Haunted
    CHS_COUNCIL_OF_THORNS,      // 3347
    CHS_NYTHUS,                 // 3348 Nythus the Dreambound
    CHS_WILD_KING,              // 3349 The Wild King
    CHS_MAX
};

enum ClassicBarrowDeepsBosses : uint32
{
    CBD_CHILLHOWL = 0,          // 3491 Yeti (Chillhowl)
    CBD_ELDER_TANGLECLAW,       // 3486 Furbolg Shaman (Elder Tangleclaw)
    CBD_KHALITH,                // 3489 Khalith the Dreadspinner
    CBD_WELL_OF_SORROW,         // 3483
    CBD_AMETHRAX,               // 3484
    CBD_DELLYNAR,               // 3487 Del'lynar Songwood
    CBD_RAVUS_DARLISSA,         // 3485 Torment of the Sayaad (Ravus and Darlissa)
    CBD_SONYA,                  // 3490 The Fallen Warden (Sonya Darkhallow)
    CBD_UMBRINOTH,              // 3488 Umbrinoth 259913 (live id from wowsims logs, world 2026_12_19_80)
    CBD_MAX
};

constexpr ClassicDungeonBossEntry ClassicHyjalSummitBossEntries[] =
{
    { CHS_BANDALAR, 249790 },
    { CHS_OLD_GLOOMLURKER, 250070 },
    { CHS_TIME_LOST_BATTALION, 250081 },    // Vaelorian (live id; was 263564, world 2026_12_17_86): the three hand over by health,
    { CHS_TIME_LOST_BATTALION, 250080 },    // Basaltus                                         all three must die
    { CHS_TIME_LOST_BATTALION, 261790 },    // Astraea
    { CHS_SYLVESTRIS, 257638 },            // Sylvestris Dusksong
    { CHS_SYLVESTRIS, 250071 },             // Stormwraith, her hippogryph (live id, world 2026_12_17_81): both must die
    { CHS_PRIESTESS_ECLIPSE, 249787 },
    { CHS_RESTORATION_ALARO, 253861 },
    { CHS_RESTORATION_ALARO, 254160, CLASSIC_DUNGEON_BOSS_ENGAGE_ONLY },   // Huntress Aelandra, Huntress Sylandris: event adds
    { CHS_RESTORATION_ALARO, 254161, CLASSIC_DUNGEON_BOSS_ENGAGE_ONLY },
    { CHS_TRACKER_STILLWIND, 250074 },
    { CHS_ANCIENT_OF_DECAY, 250076 },
    { CHS_GHARALIS, 250075 },
    { CHS_GHARALIS, 254472, CLASSIC_DUNGEON_BOSS_ENGAGE_ONLY },  // Kathris's spirit: keeps the fight going while Gharalis is down
    { CHS_KATHRIS, 250077 },
    { CHS_COUNCIL_OF_THORNS, 250082 },      // Elder Sendariel: the four live council members (world 2026_12_17_81), all must die
    { CHS_COUNCIL_OF_THORNS, 250083 },      // Lady Starsong
    { CHS_COUNCIL_OF_THORNS, 250084 },      // Baelin Ashleaf
    { CHS_COUNCIL_OF_THORNS, 250085 },      // Mave Whisperwind
    { CHS_NYTHUS, 250078 },
    { CHS_WILD_KING, 250079 }              // Valdrus Blackthorne, the Wild King (live id, world 2026_12_17_84)
};

constexpr ClassicDungeonBossEntry ClassicBarrowDeepsBossEntries[] =
{
    { CBD_CHILLHOWL, 259867 },
    { CBD_ELDER_TANGLECLAW, 259904 },
    { CBD_KHALITH, 259902 },
    { CBD_KHALITH, 271308 },                // Broodweaver Arrax (world 2026_12_14_81): both must die
    { CBD_WELL_OF_SORROW, 259866 },
    { CBD_AMETHRAX, 259907 },
    { CBD_DELLYNAR, 259911 },               // live ids for the four (world 2026_12_16_83)
    { CBD_RAVUS_DARLISSA, 259905 },         // Ravus
    { CBD_RAVUS_DARLISSA, 259906 },         // Darlissa: both must die
    { CBD_SONYA, 259912 },
    { CBD_UMBRINOTH, 259913 }
};

// one Server.log line per boss state change, so a test run can check pulls, wipes and kills without a client
void ClassicForeverRaidLogBossState(InstanceScript const& script, char const* raid, uint32 bossId, EncounterState state)
{
    TC_LOG_INFO("server.raids", "[raids] {} instance {} boss {} state {}", raid, script.instance->GetInstanceId(), bossId, InstanceScript::GetBossStateName(state));
}
}

class classic_instance_hyjal_summit : public InstanceMapScript
{
public:
    classic_instance_hyjal_summit() : InstanceMapScript("classic_instance_hyjal_summit", CLASSIC_HYJAL_SUMMIT_MAP_ID) { }

    struct classic_instance_hyjal_summit_InstanceScript : public InstanceScript
    {
        static constexpr uint32 GO_ROOTSPIRE_TRAPDOOR = 660993;

        classic_instance_hyjal_summit_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CHS");
            SetBossNumber(CHS_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CHS_BANDALAR, {{ 3337 }} },
                { CHS_OLD_GLOOMLURKER, {{ 3338 }} },
                { CHS_TIME_LOST_BATTALION, {{ 3339 }} },
                { CHS_SYLVESTRIS, {{ 3340 }} },
                { CHS_PRIESTESS_ECLIPSE, {{ 3341 }} },
                { CHS_RESTORATION_ALARO, {{ 3342 }} },
                { CHS_TRACKER_STILLWIND, {{ 3343 }} },
                { CHS_ANCIENT_OF_DECAY, {{ 3344 }} },
                { CHS_GHARALIS, {{ 3345 }} },
                { CHS_KATHRIS, {{ 3346 }} },
                { CHS_COUNCIL_OF_THORNS, {{ 3347 }} },
                { CHS_NYTHUS, {{ 3348 }} },
                { CHS_WILD_KING, {{ 3349 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicHyjalSummitBossEntries , ClassicDungeonWipeReset::WholeEncounter };

        bool SetBossState(uint32 id, EncounterState state) override
        {
            EncounterState const old = GetBossState(id);
            if (!InstanceScript::SetBossState(id, state))
                return false;
            if (old != state)
                ClassicForeverRaidLogBossState(*this, "Hyjal Summit", id, state);
            UpdateRootspireGate();
            return true;
        }

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
            if (IsRootspireBoss(creature->GetEntry()))
            {
                _rootspireBosses.push_back(creature->GetGUID());
                if (!IsRootspireBossOpen(creature->GetEntry()))
                    creature->SetImmuneToPC(true, false);
            }
        }

        // Live: the three wings (north Undergrove, east Verdant Labyrinth, south Southern Peaks; nine bosses) must all be
        // cleared before "the circle under Bandalar" opens the way to the last three (Council of Thorns, Nythus, the Wild
        // King; Warcraft Tavern's guide). The circle is the stone trapdoor 660993: it opens when the ninth wing boss is dead. Until then
        // the last three cannot be attacked either, so nobody can pull them through the floor.
        // They open one after the other: Nythus lies at the edge of the council's platform and wakes when the council is dead, the
        // way to the Wild King opens when Nythus is dead (player report and world first video, 24 Dec).
        // GMs: .instance setbossstate <id> 3 marks a boss done.
        static bool IsRootspireBoss(uint32 entry)
        {
            switch (entry)
            {
                case 250082: case 250083: case 250084: case 250085:    // Council of Thorns
                case 250078:                                           // Nythus the Dreambound
                case 250079:                                           // the Wild King
                    return true;
                default:
                    return false;
            }
        }

        bool WingsCleared() const
        {
            for (uint32 bossId : { CHS_OLD_GLOOMLURKER, CHS_TIME_LOST_BATTALION, CHS_SYLVESTRIS, CHS_PRIESTESS_ECLIPSE, CHS_RESTORATION_ALARO,
                                   CHS_TRACKER_STILLWIND, CHS_ANCIENT_OF_DECAY, CHS_GHARALIS, CHS_KATHRIS })
                if (GetBossState(bossId) != DONE)
                    return false;
            return true;
        }

        bool IsRootspireBossOpen(uint32 entry) const
        {
            if (!WingsCleared())
                return false;
            switch (entry)
            {
                case 250078:                                           // Nythus the Dreambound
                    return GetBossState(CHS_COUNCIL_OF_THORNS) == DONE;
                case 250079:                                           // the Wild King
                    return GetBossState(CHS_NYTHUS) == DONE;
                default:
                    return true;
            }
        }

        void OnGameObjectCreate(GameObject* go) override
        {
            InstanceScript::OnGameObjectCreate(go);
            if (go->GetEntry() != GO_ROOTSPIRE_TRAPDOOR)
                return;
            _trapdoorGUID = go->GetGUID();
            if (WingsCleared())
                go->SetGoState(GO_STATE_ACTIVE);
        }

        void UpdateRootspireGate()
        {
            if (GameObject* trapdoor = instance->GetGameObject(_trapdoorGUID))
            {
                GOState const state = WingsCleared() ? GO_STATE_ACTIVE : GO_STATE_READY;
                if (trapdoor->GetGoState() != state)
                {
                    trapdoor->SetGoState(state);
                    TC_LOG_INFO("server.raids", "[raids] Hyjal Summit instance {}: the trapdoor to The Rootspire is {}", instance->GetInstanceId(),
                        state == GO_STATE_ACTIVE ? "open" : "closed");
                }
            }
            for (ObjectGuid const& guid : _rootspireBosses)
                if (Creature* boss = instance->GetCreature(guid))
                    if (boss->IsImmuneToPC() && IsRootspireBossOpen(boss->GetEntry()))
                        boss->SetImmuneToPC(false, false);
        }

        GuidVector _rootspireBosses;
        ObjectGuid _trapdoorGUID;

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
            std::erase(_rootspireBosses, creature->GetGUID());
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
        return new classic_instance_hyjal_summit_InstanceScript(map);
    }
};

class classic_instance_barrow_deeps : public InstanceMapScript
{
public:
    classic_instance_barrow_deeps() : InstanceMapScript("classic_instance_barrow_deeps", CLASSIC_BARROW_DEEPS_MAP_ID) { }

    struct classic_instance_barrow_deeps_InstanceScript : public InstanceScript
    {
        classic_instance_barrow_deeps_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CBD");
            SetBossNumber(CBD_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CBD_CHILLHOWL, {{ 3491 }} },
                { CBD_ELDER_TANGLECLAW, {{ 3486 }} },
                { CBD_KHALITH, {{ 3489 }} },
                { CBD_WELL_OF_SORROW, {{ 3483 }} },
                { CBD_AMETHRAX, {{ 3484 }} },
                { CBD_DELLYNAR, {{ 3487 }} },
                { CBD_RAVUS_DARLISSA, {{ 3485 }} },
                { CBD_SONYA, {{ 3490 }} },
                { CBD_UMBRINOTH, {{ 3488 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicBarrowDeepsBossEntries , ClassicDungeonWipeReset::WholeEncounter };

        bool SetBossState(uint32 id, EncounterState state) override
        {
            EncounterState const old = GetBossState(id);
            if (!InstanceScript::SetBossState(id, state))
                return false;
            if (old != state)
                ClassicForeverRaidLogBossState(*this, "Barrow Deeps", id, state);
            return true;
        }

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
        return new classic_instance_barrow_deeps_InstanceScript(map);
    }
};

// Ancient of Decay (250076), Putrefaction. Client spell data: the 8 s channel 1258974 ticks 1259290 every second; 1259290 is a
// dummy on up to 3 enemies within 28 yd. Each hit sends the missile 1259678 at that player, which lands as 1315449 and summons
// a Fungi (274411) on the spot; the Fungi casts Spore Explosion 1315458 (world SQL 2026_12_10_99). The dummy has no effect of
// its own, so this script does that step. 1315449 is cast straight at the player (it is a missile itself, speed 1000): our core
// hands 1259678's trigger the boss as target, and 1315449 is flagged only-on-player, so that chain summoned nothing (r9 test).
class classic_spell_ancient_of_decay_putrefaction : public SpellScript
{
    static constexpr uint32 SPELL_PUTREFACTION_SUMMON_FUNGI = 1315449;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_PUTREFACTION_SUMMON_FUNGI });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target)
            return;

        TC_LOG_DEBUG("server.raids", "[raids] Putrefaction: Fungi at {}", target->GetName());
        caster->CastSpell(target, SPELL_PUTREFACTION_SUMMON_FUNGI, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_ancient_of_decay_putrefaction::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Putrefaction channel 1258974: effect 1 is a stun on the boss itself (it stands still for the 8 s). Our core stops every
// current cast when a stun lands (Unit::SetStunned -> CastStop), which would end this channel the moment it starts, even
// though the spell is flagged usable while stunned. So the stun's default handler is skipped here; a channelling creature
// neither moves nor swings anyway, so the fight looks the same.
class classic_aura_ancient_of_decay_putrefaction_channel : public AuraScript
{
    void PreventSelfStun(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_aura_ancient_of_decay_putrefaction_channel::PreventSelfStun, EFFECT_1, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_aura_ancient_of_decay_putrefaction_channel::PreventSelfStun, EFFECT_1, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

// Chillhowl (259867), Stalagmite Upheaval. Client spell data (71346): 1302987 is a dummy on the enemies around him, and its
// tooltip says it "summons a stalagmite at an enemy's location, inflicting Frost damage to that enemy and all enemies within
// 5 yds". The 5 yd damage is 1305105 (area enemy around a destination, 5 yd) and 1310274 is the short dummy aura that marks the
// player first. So this script picks one player, marks them, and when the mark runs out the stalagmite lands where they stand
// then (players who move off the spot dodge it). Live combat logs (EG Link, CC BY 4.0) show about 23 casts per pull; the
// timer is in world SQL 2026_12_14_84 (INFERRED from that count).
class classic_spell_chillhowl_stalagmite_upheaval : public SpellScript
{
    static constexpr uint32 SPELL_STALAGMITE_UPHEAVAL_MARK = 1310274;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STALAGMITE_UPHEAVAL_MARK });
    }

    void PickOnePlayer(std::list<WorldObject*>& targets)
    {
        targets.remove_if([](WorldObject* target) { return !target->IsPlayer(); });
        if (targets.size() > 1)
            Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        if (Unit* target = GetHitUnit())
            GetCaster()->CastSpell(target, SPELL_STALAGMITE_UPHEAVAL_MARK, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_chillhowl_stalagmite_upheaval::PickOnePlayer, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_chillhowl_stalagmite_upheaval::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class classic_aura_chillhowl_stalagmite_upheaval_mark : public AuraScript
{
    static constexpr uint32 SPELL_STALAGMITE_UPHEAVAL_DAMAGE = 1305105;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STALAGMITE_UPHEAVAL_DAMAGE });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive())
            return;

        Position const spot = GetTarget()->GetPosition();
        caster->CastSpell(spot, SPELL_STALAGMITE_UPHEAVAL_DAMAGE, CastSpellExtraArgs(true));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_chillhowl_stalagmite_upheaval_mark::HandleRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Umbrinoth (259913), Barrow Deeps. Live behaviour from wowsims/forever docs/evidence/EV-0317-umbrinoth-tank-encounter.md (MIT,
// build 71427 logs, facts only).
// Infernal Slash (1295687): 10,048 damage split between everyone in the cone (spell_custom_attr share damage, world
// 2026_12_19_81). Each hit leaves a 20 s stack; live multiplies a player's share by 1 + 0.50 x stacks / previous soak size, so
// a big soak barely grows. The client aura gives +50% per stack whatever the soak size: this scales it back by the current
// soak size (the previous one is not kept; soaks are steady in the logs).
class classic_spell_barrow_umbrinoth_infernal_slash : public SpellScript
{
    static constexpr uint32 SPELL_INFERNAL_SLASH = 1295687;

    void ScaleStacks(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target)
            return;

        Aura const* stacks = target->GetAura(SPELL_INFERNAL_SLASH, GetCaster() ? GetCaster()->GetGUID() : ObjectGuid::Empty);
        if (!stacks)
            return;

        int64 const soak = std::max<int64>(1, GetUnitTargetCountForEffect(EFFECT_0));
        if (soak <= 1)
            return;

        float const s = float(stacks->GetStackAmount());
        float const factor = (1.0f + 0.5f * s / float(soak)) / (1.0f + 0.5f * s);
        SetHitDamage(int32(GetHitDamage() * factor));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_barrow_umbrinoth_infernal_slash::ScaleStacks, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

// Mark of Doom (1295704): a 10 s mark on one player; when it runs out a splash lands around them. The client makes the marked
// player cast 1295713 (600 points, about 20,000 from a level 63 caster), which would hit the boss and his adds. The live logs
// only show Mark of Doom 1296053 hitting players, at 2,304-2,532 before mitigation, which is what 1296053's 65 points give.
// So Umbrinoth casts 1296053 at the player's spot instead, and it hits the raid around them.
class classic_aura_barrow_umbrinoth_mark_of_doom : public AuraScript
{
    static constexpr uint32 SPELL_MARK_OF_DOOM_SPLASH = 1296053;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_MARK_OF_DOOM_SPLASH });
    }

    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        PreventDefaultAction();

        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive())
            return;

        Position const spot = GetTarget()->GetPosition();
        caster->CastSpell(spot, SPELL_MARK_OF_DOOM_SPLASH, CastSpellExtraArgs(true));
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_barrow_umbrinoth_mark_of_doom::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// Torment of the Sayaad, Barrow Deeps: Ravus (259905) and Darlissa (259906). Out With a Bang (Ravus 1292397, Darlissa 1292407)
// marks one player, who has to run out (DBM-Raids-Forever, DBM-Vanilla f986c0eca, facts only). The mark itself only grows the
// player; the blast is Out With a Bang 1292406 (damage around a spot, plus the Wicked Discharge pool area trigger 42623, which
// we have no data for). Best guess: the blast lands on the player's spot when the mark runs out, cast by the boss who marked them.
class classic_aura_barrow_sayaad_out_with_a_bang : public AuraScript
{
    static constexpr uint32 SPELL_OUT_WITH_A_BANG_BLAST = 1292406;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_OUT_WITH_A_BANG_BLAST });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive())
            return;

        Position const spot = GetTarget()->GetPosition();
        caster->CastSpell(spot, SPELL_OUT_WITH_A_BANG_BLAST, CastSpellExtraArgs(true));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_barrow_sayaad_out_with_a_bang::HandleRemove, EFFECT_0, SPELL_AURA_MOD_SCALE, AURA_EFFECT_HANDLE_REAL);
    }
};

// Khalith the Dreadspinner (259902), with Broodweaver Arrax (271308, SmartAI). From DBM-Raids-Forever (DBM-Vanilla, facts only)
// and the client spell data: Khalith does no damage himself. 1.2-2.4 s into the pull he casts Fixate (1308207: 1.0 s cast, then
// a 20 s channel on a random player that he may move during; its aura fixes his threat on that player). If he reaches the
// player he stops the channel and casts Coiled Gallows (1308194, 4.0 s) on them; a player who gets away interrupts it. After a
// full channel, a Gallows or an escape he fixates again (channel start to the next: 21.0-21.9 s). Gallows makes the player cast
// 1292098 on themselves: pacified, no actions, 25 damage a second, and a linked web (264331) the raid kills to free them
// (the web's death casts 1292326, which removes 1292098). The spell's vehicle ride (1292100) has no vehicle data, so the
// "immobilized" part of its tooltip is done here as a root. Arrax tells Khalith when it is pulled (data 1) and when it dies
// (data 2: Enrage 1303979, guides). The webs are cleared from every player on a wipe or a kill.
struct classic_boss_khalith_dreadspinner : public ScriptedAI
{
    enum
    {
        NPC_BROODWEAVER_ARRAX = 271308,
        SPELL_FIXATE          = 1308207,
        SPELL_COILED_GALLOWS  = 1308194,
        SPELL_GALLOWS_WEB     = 1292098,
        SPELL_KHALITH_ENRAGE  = 1303979,
        EVENT_FIXATE          = 1,
        EVENT_CHECK_REACH     = 2,
        DATA_BOND_PULLED      = 1,
        DATA_ARRAX_DIED       = 2
    };

    explicit classic_boss_khalith_dreadspinner(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetCanMelee(false);
        ScriptedAI::InitializeAI();
    }

    void Reset() override
    {
        _events.Reset();
        _fixateTarget.Clear();
        _gallowsTarget.Clear();
        me->SetCanMelee(false);
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        DoZoneInCombat();
        if (Creature* arrax = me->FindNearestCreature(NPC_BROODWEAVER_ARRAX, 60.0f))
            if (!arrax->IsInCombat() && arrax->AI())
                arrax->AI()->SetData(DATA_BOND_PULLED, DATA_BOND_PULLED);
        _events.ScheduleEvent(EVENT_FIXATE, 1200ms, 2400ms);
        _events.ScheduleEvent(EVENT_CHECK_REACH, 250ms);
    }

    void SetData(uint32 id, uint32 value) override
    {
        if (id == DATA_BOND_PULLED && value == DATA_BOND_PULLED && !me->IsInCombat() && me->IsAlive())
            DoZoneInCombat();
        else if (id == DATA_ARRAX_DIED && value == DATA_ARRAX_DIED && me->IsAlive())
            DoCastSelf(SPELL_KHALITH_ENRAGE, true);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        ClearWebs();
        ScriptedAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* /*killer*/) override
    {
        ClearWebs();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_FIXATE:
                    if (me->HasUnitState(UNIT_STATE_CASTING))
                    {
                        _events.Repeat(500ms);
                        break;
                    }
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 0.0f, true))
                    {
                        _fixateTarget = target->GetGUID();
                        DoCast(target, SPELL_FIXATE);
                        TC_LOG_DEBUG("server.raids", "[raids] Khalith fixates {}", target->GetName());
                    }
                    _events.Repeat(21000ms, 21900ms);
                    break;
                case EVENT_CHECK_REACH:
                    CheckReach();
                    _events.Repeat(250ms);
                    break;
                default:
                    break;
            }
        }
    }

private:
    void CheckReach()
    {
        // Gallows cast running: a player who got out of reach breaks it, then he fixates again.
        if (!_gallowsTarget.IsEmpty())
        {
            Spell* spell = me->GetCurrentSpell(CURRENT_GENERIC_SPELL);
            if (!spell || spell->GetSpellInfo()->Id != SPELL_COILED_GALLOWS)
            {
                _gallowsTarget.Clear();
                _events.RescheduleEvent(EVENT_FIXATE, 500ms);
                return;
            }
            Unit* target = ObjectAccessor::GetUnit(*me, _gallowsTarget);
            if (!target || !target->IsAlive() || !me->IsWithinMeleeRange(target))
            {
                me->InterruptSpell(CURRENT_GENERIC_SPELL);
                _gallowsTarget.Clear();
                _events.RescheduleEvent(EVENT_FIXATE, 500ms);
            }
            return;
        }

        if (_fixateTarget.IsEmpty())
            return;

        Spell* channel = me->GetCurrentSpell(CURRENT_CHANNELED_SPELL);
        if (!channel || channel->GetSpellInfo()->Id != SPELL_FIXATE)
            return;

        Unit* target = ObjectAccessor::GetUnit(*me, _fixateTarget);
        if (!target || !target->IsAlive() || target->HasAura(SPELL_GALLOWS_WEB) || !me->IsWithinMeleeRange(target))
            return;

        me->InterruptSpell(CURRENT_CHANNELED_SPELL);
        _fixateTarget.Clear();
        _gallowsTarget = target->GetGUID();
        DoCast(target, SPELL_COILED_GALLOWS);
        _events.RescheduleEvent(EVENT_FIXATE, 4500ms);
        TC_LOG_DEBUG("server.raids", "[raids] Khalith casts Coiled Gallows on {}", target->GetName());
    }

    void ClearWebs()
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_GALLOWS_WEB);
    }

    EventMap _events;
    ObjectGuid _fixateTarget;
    ObjectGuid _gallowsTarget;
};

// Coiled Gallows web on the player (1292098): its tooltip says "pacifying and immobilizing"; the immobilizing comes from a
// vehicle ride we have no data for, so the player is rooted while the web lasts.
class classic_aura_khalith_coiled_gallows_web : public AuraScript
{
    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->SetControlled(true, UNIT_STATE_ROOT);
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->SetControlled(false, UNIT_STATE_ROOT);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_aura_khalith_coiled_gallows_web::HandleApply, EFFECT_2, SPELL_AURA_MOD_NO_ACTIONS, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_khalith_coiled_gallows_web::HandleRemove, EFFECT_2, SPELL_AURA_MOD_NO_ACTIONS, AURA_EFFECT_HANDLE_REAL);
    }
};

// ---------------------------------------------------------------------------------------------------------------------------
// Hyjal Summit best-guess fights (world 2026_12_17_81). Live has these three
// fights, but nobody has logged them for us: the spells, their numbers and their tooltips are the client's (71346), the order
// of spells comes from Warcraft Logs cast lists of top kills (lorrgs) where there are any, and the rest is a guess. Every guess
// is listed in RAID-GUESSES-1216.md, so a later sniff can replace it.
// ---------------------------------------------------------------------------------------------------------------------------
namespace ClassicHyjalBestGuess
{
// Units of a fight close to the caller (same map and phase), alive or not.
std::vector<Creature*> FindFightUnits(Creature const* me, std::initializer_list<uint32> entries, float range = 120.0f)
{
    std::vector<Creature*> units;
    for (uint32 entry : entries)
    {
        std::list<Creature*> found;
        me->GetCreatureListWithEntryInGrid(found, entry, range);
        units.insert(units.end(), found.begin(), found.end());
    }
    return units;
}

// Puts a short copy of an aura on a unit, refreshed by the caller every second: the client spell is endless (its own area
// trigger normally keeps it up only while the unit stands close), so here it lasts 3 s and fades soon after the unit leaves.
void RefreshProximityAura(Unit* caster, Unit* target, uint32 spellId)
{
    if (Aura* aura = caster->AddAura(spellId, target))
    {
        aura->SetMaxDuration(3000);
        aura->SetDuration(3000);
    }
}

void RemoveAuraFromPlayers(Creature* me, std::initializer_list<uint32> spellIds)
{
    if (InstanceScript* instance = me->GetInstanceScript())
        for (uint32 spellId : spellIds)
            instance->DoRemoveAurasDueToSpellOnPlayers(spellId);
}
}

// Council of Thorns (encounter 3347): Elder Sendariel 250082, Lady Starsong 250083, Baelin Ashleaf 250084 and Mave Whisperwind
// 250085 (live ids, names, displays and health from EG Link 71427). All four fight at once and share one health pool: each
// puts Emerald Communion (1289122, 100% of damage taken is copied to the caster) on the other three when the fight starts, so
// a hit on one hits all four, and they die together.
// Auras and timers follow the guides of the live fight after the 16 December 2026 nerfs (read 31 Dec 2026):
//   https://classicwowforever.com/boss-guides/council-of-thorns/ , https://www.neverff.com/wow-forever/raids/hyjal-summit/council-of-thorns ,
//   https://muscalab.com/boss-strategies/hyjal-summit/council-of-thorns (logged kills), https://www.warcrafttavern.com/forever/guides/council-of-thorns/
// Proximity auras, 20 yd (client spells 1289126-1289139):
//   Sendariel: players take 15% less healing (Emerald Weakness 1289126).
//   Starsong:  players take 25% more arcane and nature damage (Astral Weakness 1289131).
//   Mave:      members deal 15% more damage (Lunar Guidance 1289135).
//   Baelin:    members take 5% less damage (Savage Guidance 1289139).
//   Sendariel: Force of Nature, a seed at 16 s and every 40 s, 6 Treants (275929) 5 s later that stay until they are killed; Hurricane
//              1289129 at a random player within 40 yd at 33 s, every 49 s; Barkskin 1289128 (-75% damage taken, 30 s) on a member or a
//              Treant every 20 s. No guide and no log lists the Entangling Roots 1281781 this script used to cast, so they are gone.
//   Starsong:  Arcane Wrath 1280471 at her target about every 2.4 s, Starsurge 1280472 at 16 s and every 23 s, Moonfire 1280468 on her
//              target every 16 s, Mass Insect Swarm 1289133 on five players at 47 s and every 46 s.
//   Mave:      Sunfire 1280669 at her target every 6-7 s, Tranquility 1280634 (1.5 s cast, 10 s channel) at 20 s and every 21 s,
//              Rejuvenation 1280564 every 15-18 s (INFERRED timer).
//   Baelin:    a 70 s loop: cat (1289136), from 36 s bear (1289137) for 26 s, then Empowering Roar 1289145 (stacks until the end), a 10 s
//              stun with 25% more damage taken (1289143), cat again. Bear: Maul 1289144 every 5-6 s. Cat: Rake 1289140, Rip 1289141,
//              Ferocious Bite 1289142 (INFERRED timers). Tiger's Fury 1289238 (can be tranquilized) at 22.1 s, then every 70.3 s
//              (DBM-Vanilla 4e8e90068).
//   All four:  Berserk 1289125 at 9 minutes.
struct classic_boss_hyjal_council_of_thorns : public ScriptedAI
{
    enum
    {
        NPC_SENDARIEL           = 250082,
        NPC_STARSONG            = 250083,
        NPC_BAELIN              = 250084,
        NPC_MAVE                = 250085,
        NPC_THORNS_TREANT       = 275929,

        SPELL_EMERALD_COMMUNION = 1289122,
        SPELL_EMERALD_WEAKNESS  = 1289126,
        SPELL_ASTRAL_WEAKNESS   = 1289131,
        SPELL_LUNAR_GUIDANCE    = 1289135,
        SPELL_SAVAGE_GUIDANCE   = 1289139,
        SPELL_BERSERK           = 1289125,

        SPELL_HURRICANE         = 1289129,
        SPELL_ARCANE_WRATH      = 1280471,
        SPELL_STARSURGE         = 1280472,
        SPELL_MOONFIRE          = 1280468,
        SPELL_MASS_INSECT_SWARM = 1289133,
        SPELL_SUNFIRE           = 1280669,
        SPELL_REJUVENATION      = 1280564,
        SPELL_TRANQUILITY       = 1280634,
        SPELL_DIRE_BEAR_FORM    = 1289137,
        SPELL_DIRE_CAT_FORM     = 1289136,
        SPELL_MAUL              = 1289144,
        SPELL_EMPOWERING_ROAR   = 1289145,
        SPELL_RAKE              = 1289140,
        SPELL_RIP               = 1289141,
        SPELL_FEROCIOUS_BITE    = 1289142,
        SPELL_BARKSKIN          = 1289128,
        SPELL_BAELIN_STUN       = 1289143,
        SPELL_TIGERS_FURY       = 1289238,

        EVENT_PROXIMITY = 1,
        EVENT_BERSERK,
        EVENT_TREANTS,
        EVENT_HURRICANE,
        EVENT_FORCE_OF_NATURE,
        EVENT_FILLER,
        EVENT_STARSURGE,
        EVENT_MOONFIRE,
        EVENT_INSECT_SWARM,
        EVENT_REJUVENATION,
        EVENT_TRANQUILITY,
        EVENT_FORM_SWAP,
        EVENT_MAUL,
        EVENT_ROAR,
        EVENT_RAKE,
        EVENT_RIP,
        EVENT_BITE,
        EVENT_BARKSKIN,
        EVENT_TIGERS_FURY,

        DATA_COUNCIL_PULLED = 1
    };

    explicit classic_boss_hyjal_council_of_thorns(Creature* creature) : ScriptedAI(creature), _summons(creature) { }

    void Reset() override
    {
        _events.Reset();
        _summons.DespawnAll();
        me->RemoveAurasDueToSpell(SPELL_EMPOWERING_ROAR);
        _bear = false;
        _formsDone = 0;
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        DoZoneInCombat();
        for (Creature* member : Members())
        {
            if (member == me || !member->IsAlive())
                continue;
            if (!member->IsInCombat() && member->AI())
                member->AI()->SetData(DATA_COUNCIL_PULLED, DATA_COUNCIL_PULLED);
            // damage taken by the other member is copied to me: with all four doing this, the pool is shared
            me->AddAura(SPELL_EMERALD_COMMUNION, member);
        }

        _events.ScheduleEvent(EVENT_PROXIMITY, 1s);
        _events.ScheduleEvent(EVENT_BERSERK, 9min);
        switch (me->GetEntry())
        {
            case NPC_SENDARIEL:
                _events.ScheduleEvent(EVENT_HURRICANE, 33s);
                _events.ScheduleEvent(EVENT_FORCE_OF_NATURE, 16s);
                _events.ScheduleEvent(EVENT_BARKSKIN, 10s);
                break;
            case NPC_STARSONG:
                _events.ScheduleEvent(EVENT_FILLER, 2s);
                _events.ScheduleEvent(EVENT_STARSURGE, 16s);
                _events.ScheduleEvent(EVENT_MOONFIRE, 6s);
                _events.ScheduleEvent(EVENT_INSECT_SWARM, 47s);
                break;
            case NPC_MAVE:
                _events.ScheduleEvent(EVENT_FILLER, 2s);
                _events.ScheduleEvent(EVENT_REJUVENATION, 10s, 12s);
                _events.ScheduleEvent(EVENT_TRANQUILITY, 20s);
                break;
            case NPC_BAELIN:
                _events.ScheduleEvent(EVENT_FORM_SWAP, 1s);
                _events.ScheduleEvent(EVENT_TIGERS_FURY, 22100ms);   // DBM-Vanilla 4e8e90068: first 22.1 s, then every 70.3 s
                break;
            default:
                break;
        }
    }

    void SetData(uint32 id, uint32 value) override
    {
        if (id == DATA_COUNCIL_PULLED && value == DATA_COUNCIL_PULLED && me->IsAlive() && !me->IsInCombat())
            DoZoneInCombat();
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 60.0f, true))
            summon->AI()->AttackStart(target);
    }

    void JustDied(Unit* killer) override
    {
        _summons.DespawnAll();
        // the shared pool: whoever dies first takes the others along (a sliver of health can be left after healing drift)
        for (Creature* member : Members())
            if (member != me && member->IsAlive())
                Unit::Kill(killer ? killer : me, member);
        ClassicHyjalBestGuess::RemoveAuraFromPlayers(me, { SPELL_EMERALD_WEAKNESS, SPELL_ASTRAL_WEAKNESS });
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        _summons.DespawnAll();
        ClassicHyjalBestGuess::RemoveAuraFromPlayers(me, { SPELL_EMERALD_WEAKNESS, SPELL_ASTRAL_WEAKNESS });
        ScriptedAI::EnterEvadeMode(why);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_PROXIMITY:
                    PulseProximityAuras();
                    _events.Repeat(1s);
                    break;
                case EVENT_BERSERK:
                    DoCastSelf(SPELL_BERSERK, true);
                    break;
                case EVENT_HURRICANE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        me->CastSpell(target->GetPosition(), SPELL_HURRICANE, CastSpellExtraArgs());
                    _events.Repeat(49s);
                    break;
                case EVENT_FORCE_OF_NATURE:
                    // the seed: the wave comes out where it was planted
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                    {
                        _seed = target->GetPosition();
                        _events.ScheduleEvent(EVENT_TREANTS, 5s);
                    }
                    _events.Repeat(40s);
                    break;
                case EVENT_TREANTS:
                    for (uint8 i = 0; i < 6; ++i)
                    {
                        Position pos = _seed;
                        pos.m_positionX += frand(-4.0f, 4.0f);
                        pos.m_positionY += frand(-4.0f, 4.0f);
                        me->SummonCreature(NPC_THORNS_TREANT, pos, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 5s);
                    }
                    break;
                case EVENT_BARKSKIN:
                {
                    std::vector<Unit*> alive;
                    for (Creature* member : Members())
                        if (member->IsAlive())
                            alive.push_back(member);
                    for (ObjectGuid const& guid : _summons)
                        if (Creature* treant = ObjectAccessor::GetCreature(*me, guid); treant && treant->IsAlive())
                        {
                            alive.push_back(treant);
                            break;
                        }
                    if (!alive.empty())
                        me->AddAura(SPELL_BARKSKIN, Trinity::Containers::SelectRandomContainerElement(alive));
                    _events.Repeat(20s);
                    break;
                }
                case EVENT_FILLER:
                    DoCastVictim(me->GetEntry() == NPC_STARSONG ? SPELL_ARCANE_WRATH : SPELL_SUNFIRE);
                    if (me->GetEntry() == NPC_STARSONG)
                        _events.Repeat(2400ms);
                    else
                        _events.Repeat(6s, 7s);
                    break;
                case EVENT_STARSURGE:
                    DoCastVictim(SPELL_STARSURGE);
                    _events.Repeat(23s);
                    break;
                case EVENT_MOONFIRE:
                    DoCastVictim(SPELL_MOONFIRE);
                    _events.Repeat(16s);
                    break;
                case EVENT_INSECT_SWARM:
                    DoCastVictim(SPELL_MASS_INSECT_SWARM);
                    _events.Repeat(46s);
                    break;
                case EVENT_REJUVENATION:
                    DoCastSelf(SPELL_REJUVENATION);
                    _events.Repeat(15s, 18s);
                    break;
                case EVENT_TRANQUILITY:
                    DoCastSelf(SPELL_TRANQUILITY);
                    _events.Repeat(21s);
                    break;
                case EVENT_FORM_SWAP:
                    SwapForm();
                    _events.Repeat(_bear ? 26s : _formsDone == 1 ? 35s : 44s);
                    break;
                case EVENT_TIGERS_FURY:
                    if (me->HasUnitState(UNIT_STATE_STUNNED))   // his own end-of-bear stun: right after it
                    {
                        _events.Repeat(500ms);
                        break;
                    }
                    DoCastSelf(SPELL_TIGERS_FURY);
                    _events.Repeat(70300ms);
                    break;
                case EVENT_MAUL:
                    if (_bear)
                    {
                        DoCastVictim(SPELL_MAUL);
                        _events.Repeat(5s, 6s);
                    }
                    break;
                case EVENT_ROAR:
                    if (_bear)
                        DoCastSelf(SPELL_EMPOWERING_ROAR);
                    break;
                case EVENT_RAKE:
                    if (!_bear)
                    {
                        DoCastVictim(SPELL_RAKE);
                        _events.Repeat(9s, 11s);
                    }
                    break;
                case EVENT_RIP:
                    if (!_bear)
                    {
                        DoCastVictim(SPELL_RIP);
                        _events.Repeat(14s, 16s);
                    }
                    break;
                case EVENT_BITE:
                    if (!_bear)
                    {
                        DoCastVictim(SPELL_FEROCIOUS_BITE);
                        _events.Repeat(10s, 12s);
                    }
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    std::vector<Creature*> Members() const
    {
        return ClassicHyjalBestGuess::FindFightUnits(me, { NPC_SENDARIEL, NPC_STARSONG, NPC_BAELIN, NPC_MAVE });
    }

    void PulseProximityAuras()
    {
        uint32 playerAura = 0;
        uint32 allyAura = 0;
        switch (me->GetEntry())
        {
            case NPC_SENDARIEL: playerAura = SPELL_EMERALD_WEAKNESS; break;
            case NPC_STARSONG: playerAura = SPELL_ASTRAL_WEAKNESS; break;
            case NPC_MAVE:     allyAura = SPELL_LUNAR_GUIDANCE; break;
            case NPC_BAELIN:   allyAura = SPELL_SAVAGE_GUIDANCE; break;
            default: return;
        }

        if (playerAura)
        {
            std::list<Player*> players;
            me->GetPlayerListInGrid(players, 20.0f);
            for (Player* player : players)
                if (!player->IsGameMaster())
                    ClassicHyjalBestGuess::RefreshProximityAura(me, player, playerAura);
        }

        if (allyAura)
            for (Creature* member : Members())
                if (member != me && member->IsAlive() && me->IsWithinDist(member, 20.0f))
                    ClassicHyjalBestGuess::RefreshProximityAura(me, member, allyAura);
    }

    void SwapForm()
    {
        _bear = _formsDone > 0 && !_bear;   // cat first
        me->RemoveAurasDueToSpell(_bear ? SPELL_DIRE_CAT_FORM : SPELL_DIRE_BEAR_FORM);
        DoCastSelf(_bear ? SPELL_DIRE_BEAR_FORM : SPELL_DIRE_CAT_FORM, true);
        if (_bear)
        {
            _events.RescheduleEvent(EVENT_MAUL, 3s);
            _events.RescheduleEvent(EVENT_ROAR, 25s);
        }
        else
        {
            // the end of bear: he stuns himself for 10 s (taking 25% more damage), then fights as a cat
            if (_formsDone > 0)
                DoCastSelf(SPELL_BAELIN_STUN, true);
            Milliseconds const delay = _formsDone > 0 ? 10s : 0s;
            _events.RescheduleEvent(EVENT_RAKE, delay + 2s);
            _events.RescheduleEvent(EVENT_RIP, delay + 6s);
            _events.RescheduleEvent(EVENT_BITE, delay + 10s);
        }
        ++_formsDone;
    }

    EventMap _events;
    SummonList _summons;
    Position _seed;
    bool _bear = false;
    uint32 _formsDone = 0;
};

// Sylvestris and Stormwraith (encounter 3340): Sylvestris Dusksong 257638 and her hippogryph Stormwraith 250071 (live ids and
// health from EG Link 71427). Everlasting Bond (1272446 / 1272371, 100% of damage shared) ties them into one health pool. The
// phases follow the method.gg guide of the live fight (health of the pool):
//   100-80%: Sylvestris alone; Stormwraith stays out of it (Elune's Grace 1272804: -99% damage taken, silenced; no melee).
//   80-60%:  Stormwraith fights; Sylvestris is under Elune's Grace 1272794 (-99%, stunned).
//   60-0%:   she mounts him: no grace on either, both fight, Stormwraith pulses Lightning Aura 1307008 (10 yd) every 2 s.
// Sylvestris when free: Charged Shot 1272771 at her target every 11.8-17.9 s (DBM 12-18), Ruination 1272973 on the raid about every
// 20 s (live), Ricochet 1272758 on a random player every 6.5-11.3 s (DBM 12-18), Rain of Arrows (area trigger of 1272594) at a random player
// every 20-24 s. Stormwraith when active: Storm Leap 1272959 at a random player every 18-22 s, Rupture 1272982 at its target
// every 9-12 s. Both: Berserk 1289125 at 8 minutes.
// INFERRED: Ricochet, Rain of Arrows, Storm Leap and Rupture timers, the berserk, how "alone" is done (grace and no melee).
struct classic_boss_hyjal_sylvestris_stormwraith : public ScriptedAI
{
    enum
    {
        NPC_SYLVESTRIS          = 257638,
        NPC_STORMWRAITH         = 250071,

        SPELL_BOND_SYLVESTRIS   = 1272446,  // cast by Sylvestris on Stormwraith
        SPELL_BOND_STORMWRAITH  = 1272371,  // cast by Stormwraith on Sylvestris
        SPELL_GRACE_SYLVESTRIS  = 1272794,
        SPELL_GRACE_STORMWRAITH = 1272804,
        SPELL_RICOCHET          = 1272758,
        SPELL_CHARGED_SHOT      = 1272771,
        SPELL_RAIN_OF_ARROWS    = 1272594,
        SPELL_RUINATION         = 1272973,
        SPELL_STORM_LEAP        = 1272959,
        SPELL_RUPTURE           = 1272982,
        SPELL_LIGHTNING_AURA    = 1307008,
        SPELL_BERSERK           = 1289125,

        EVENT_BERSERK = 1,
        EVENT_RICOCHET,
        EVENT_CHARGED_SHOT,
        EVENT_RAIN_OF_ARROWS,
        EVENT_RUINATION,
        EVENT_STORM_LEAP,
        EVENT_RUPTURE,
        EVENT_LIGHTNING_AURA,

        DATA_BOND_PULLED = 1,

        PHASE_ALONE   = 1,  // 100-80%
        PHASE_SWAP    = 2,  // 80-60%
        PHASE_MOUNTED = 3   // 60-0%
    };

    explicit classic_boss_hyjal_sylvestris_stormwraith(Creature* creature) : ScriptedAI(creature) { }

    bool IsSylvestris() const { return me->GetEntry() == NPC_SYLVESTRIS; }

    void Reset() override
    {
        _events.Reset();
        _phase = PHASE_ALONE;
        me->SetCanMelee(true);
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        DoZoneInCombat();
        if (Creature* partner = me->FindNearestCreature(IsSylvestris() ? NPC_STORMWRAITH : NPC_SYLVESTRIS, 80.0f))
        {
            if (!partner->IsInCombat() && partner->AI())
                partner->AI()->SetData(DATA_BOND_PULLED, DATA_BOND_PULLED);
            me->AddAura(IsSylvestris() ? SPELL_BOND_SYLVESTRIS : SPELL_BOND_STORMWRAITH, partner);
        }

        _phase = PHASE_ALONE;
        _events.ScheduleEvent(EVENT_BERSERK, 8min);
        if (IsSylvestris())
        {
            _events.ScheduleEvent(EVENT_RICOCHET, 5s, 8s);
            _events.ScheduleEvent(EVENT_CHARGED_SHOT, 10s, 12s);
            _events.ScheduleEvent(EVENT_RAIN_OF_ARROWS, 15s, 18s);
            _events.ScheduleEvent(EVENT_RUINATION, 18s, 22s);
        }
        else
        {
            me->SetCanMelee(false);
            DoCastSelf(SPELL_GRACE_STORMWRAITH, true);
        }
    }

    void SetData(uint32 id, uint32 value) override
    {
        if (id == DATA_BOND_PULLED && value == DATA_BOND_PULLED && me->IsAlive() && !me->IsInCombat())
            DoZoneInCombat();
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        // the pool is shared, so both see the same health and change phase together
        if (_phase == PHASE_ALONE && me->HealthBelowPctDamaged(80, damage))
            EnterPhase(PHASE_SWAP);
        else if (_phase == PHASE_SWAP && me->HealthBelowPctDamaged(60, damage))
            EnterPhase(PHASE_MOUNTED);
    }

    void JustDied(Unit* killer) override
    {
        // any distance: a partner out of reach would stay alive, and the encounter would not count
        Creature* partner = me->FindNearestCreature(IsSylvestris() ? NPC_STORMWRAITH : NPC_SYLVESTRIS, 500.0f);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit {} died; partner {}", me->GetName(),
            !partner ? "already dead or not found" : "killed with her/him (the encounter needs both)");
        if (partner)
            Unit::Kill(killer ? killer : me, partner);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        bool const sylvestrisFree = !me->HasAura(SPELL_GRACE_SYLVESTRIS);
        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_BERSERK:
                    DoCastSelf(SPELL_BERSERK, true);
                    break;
                case EVENT_RICOCHET:
                    if (sylvestrisFree)
                        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                            DoCast(target, SPELL_RICOCHET);
                    _events.Repeat(6500ms, 11300ms);    // DBM 12-18
                    break;
                case EVENT_CHARGED_SHOT:
                    if (sylvestrisFree)
                        DoCastVictim(SPELL_CHARGED_SHOT);
                    _events.Repeat(11800ms, 17900ms);   // DBM 12-18
                    break;
                case EVENT_RAIN_OF_ARROWS:
                    if (sylvestrisFree)
                        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                            me->CastSpell(target->GetPosition(), SPELL_RAIN_OF_ARROWS, CastSpellExtraArgs());
                    _events.Repeat(20s, 24s);
                    break;
                case EVENT_RUINATION:
                    if (sylvestrisFree)
                        DoCastSelf(SPELL_RUINATION);
                    _events.Repeat(19s, 22s);
                    break;
                case EVENT_STORM_LEAP:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        DoCast(target, SPELL_STORM_LEAP);
                    _events.Repeat(18s, 22s);
                    break;
                case EVENT_RUPTURE:
                    DoCastVictim(SPELL_RUPTURE);
                    _events.Repeat(9s, 12s);
                    break;
                case EVENT_LIGHTNING_AURA:
                    DoCastSelf(SPELL_LIGHTNING_AURA, true);
                    _events.Repeat(2s);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void EnterPhase(uint8 phase)
    {
        _phase = phase;
        if (phase == PHASE_SWAP)
        {
            if (IsSylvestris())
                DoCastSelf(SPELL_GRACE_SYLVESTRIS, true);
            else
            {
                me->RemoveAurasDueToSpell(SPELL_GRACE_STORMWRAITH);
                me->SetCanMelee(true);
                _events.ScheduleEvent(EVENT_STORM_LEAP, 4s, 6s);
                _events.ScheduleEvent(EVENT_RUPTURE, 2s, 4s);
            }
        }
        else if (phase == PHASE_MOUNTED)
        {
            if (IsSylvestris())
                me->RemoveAurasDueToSpell(SPELL_GRACE_SYLVESTRIS);
            else
                _events.ScheduleEvent(EVENT_LIGHTNING_AURA, 1s);
        }
    }

    EventMap _events;
    uint8 _phase = PHASE_ALONE;
};

// The Wild King (encounter 3349): Valdrus Blackthorne 250079 (live id from Wowhead's Forever NPC page, 17 Dec; was stand-in
// 8387015). His client spells give the fight; the phases follow the mobalytics guide of the live fight:
//   Timeline measured on the kill video of the live fight (cast bar of the boss frame): he starts as a man and casts Cosmic Wrath
//     1270178 on his target for 20 s, then the first form (3 s cast). After each form he is a man again: 11 to 12 s of Cosmic Wrath,
//     or 3 s of Dreamfall or Convoke when their health mark was passed, then the next form.
//   Phase 1 (100-45%): animal forms of 30 s in random order, never the same twice in a row: Dread Raven 1268774 (Dreadful
//     Screech 1269585 fear about 15 s in, Dire Laceration), Spider 1268815 (Malignancy 1269624 on the raid, Silken Tomb 1269767 cocoons on five
//     non-tanks near the end of the form; the web 256746 must be killed to free them), Thunder Lizard 1268826 (Savage Slam:
//     charges a random player, casts 1269868 for 3 s, then 1269877 hits and stuns everyone within 15 yd, 13 and 23 s into the
//     form; Chain Lightning 1269904 on his target, 15 jumps: method.gg, 20 Dec 2026; the melee stand opposite the tank, a jump away).
//     From 85%: Dreamfall 1269185 on the raid every 2 s, to the end. From 65%: Convoke the Spirits, a Wild Spirit 256654 every
//     8 s (aura 1269910) from the edge of the room that fixates a player and detonates (1269508) on reaching them.
//   Phase 2 (45%): Wild Form 1269150 (15 s cast, Kingly Conviction 1294510 makes him immune while he casts), permanent. One
//     Screech at once, then Chain Lightning every 13 s, Malignancy and Dire Laceration every 20 s, and Assimilation drops 3 pools
//     (1269525) every 10 s that drain players to heal him. No Slam and no cocoons any more (method.gg, classicwowforever.com and
//     talentsforever.com, read 31 Dec 2026).
//   Dire Laceration 1269603 (tank bleed, -50% healing taken) in Dread Raven form and in Wild Form. Berserk 1289125 at 10 minutes.
// INFERRED: every timer inside an animal form, the first use of each spell in Wild Form, the berserk.
struct classic_boss_hyjal_wild_king : public ScriptedAI
{
    enum
    {
        NPC_WILD_SPIRIT         = 256654,

        SPELL_RAVEN_FORM        = 1268774,
        SPELL_SPIDER_FORM       = 1268815,
        SPELL_LIZARD_FORM       = 1268826,
        SPELL_WILD_FORM         = 1269150,
        SPELL_KINGLY_CONVICTION = 1294510,
        SPELL_DREAMFALL_DAMAGE  = 1269185,
        SPELL_ASSIMILATION_POOL = 1269525,
        SPELL_ASSIMILATION_DOT  = 1269532,
        SPELL_DREADFUL_SCREECH  = 1269585,
        SPELL_DIRE_LACERATION   = 1269603,
        SPELL_MALIGNANCY        = 1269624,
        SPELL_SILKEN_TOMB       = 1269767,
        SPELL_SAVAGE_SLAM_CAST  = 1269868,
        SPELL_SAVAGE_SLAM       = 1269877,
        SPELL_CHAIN_LIGHTNING   = 1269904,
        SPELL_COSMIC_WRATH      = 1270178,
        SPELL_BERSERK           = 1289125,

        EVENT_NEXT_FORM = 1,
        EVENT_FORM_OVER,
        EVENT_COSMIC_WRATH,
        EVENT_SAVAGE_SLAM_HIT,
        EVENT_WILD_FORM_CAST,
        EVENT_WILD_FORM_DONE,
        EVENT_CONVOKE,
        EVENT_LACERATION,
        EVENT_SCREECH,
        EVENT_SILKEN_TOMB,
        EVENT_MALIGNANCY,
        EVENT_SAVAGE_SLAM,
        EVENT_CHAIN_LIGHTNING,
        EVENT_DREAMFALL,
        EVENT_ASSIMILATION,
        EVENT_BERSERK,

        POINT_SAVAGE_SLAM = 1
    };

    enum Form : uint8
    {
        FORM_NONE,
        FORM_RAVEN,
        FORM_SPIDER,
        FORM_LIZARD,
        FORM_WILD
    };

    explicit classic_boss_hyjal_wild_king(Creature* creature) : ScriptedAI(creature), _summons(creature) { }

    void Reset() override
    {
        _events.Reset();
        _summons.DespawnAll();
        _form = FORM_NONE;
        _lastAnimalForm = FORM_NONE;
        _wildFormStarted = false;
        _dreamfall = MARK_AHEAD;
        _convoke = MARK_AHEAD;
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        DoZoneInCombat();
        _events.ScheduleEvent(EVENT_COSMIC_WRATH, 500ms);
        _events.ScheduleEvent(EVENT_NEXT_FORM, 20s);
        _events.ScheduleEvent(EVENT_BERSERK, 10min);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        // both wait until the running form is over (video: 85% passed in the first form, Dreamfall right after it)
        if (_dreamfall == MARK_AHEAD && me->HealthBelowPctDamaged(85, damage))
            _dreamfall = MARK_PASSED;
        if (_convoke == MARK_AHEAD && me->HealthBelowPctDamaged(65, damage))
            _convoke = MARK_PASSED;
        if (!_wildFormStarted && me->HealthBelowPctDamaged(45, damage))
        {
            _wildFormStarted = true;
            _events.ScheduleEvent(EVENT_WILD_FORM_CAST, 0s);
        }
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE && type != EFFECT_MOTION_TYPE)
            return;
        if (id != POINT_SAVAGE_SLAM)
            return;

        // the 3 s cast bar is the time to get out of the 15 yd
        DoCastSelf(SPELL_SAVAGE_SLAM_CAST);
        _events.ScheduleEvent(EVENT_SAVAGE_SLAM_HIT, 3s);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        Cleanup();
        ScriptedAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* /*killer*/) override
    {
        Cleanup();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_NEXT_FORM:
                    NextAnimalForm();
                    break;
                case EVENT_FORM_OVER:
                    ClearFormEvents();
                    RemoveAnimalForms();
                    _form = FORM_NONE;
                    if (StartPassedMark())
                        _events.ScheduleEvent(EVENT_NEXT_FORM, 3500ms);
                    else
                    {
                        _events.ScheduleEvent(EVENT_COSMIC_WRATH, 500ms);
                        _events.ScheduleEvent(EVENT_NEXT_FORM, 11500ms);
                    }
                    break;
                case EVENT_COSMIC_WRATH:
                    // 10 mana in the client data, and he has none here
                    DoCastVictim(SPELL_COSMIC_WRATH, CastSpellExtraArgs(TRIGGERED_IGNORE_POWER_COST));
                    _events.Repeat(2500ms);
                    break;
                case EVENT_WILD_FORM_CAST:
                    _events.CancelEvent(EVENT_NEXT_FORM);
                    _events.CancelEvent(EVENT_FORM_OVER);
                    _events.CancelEvent(EVENT_COSMIC_WRATH);
                    // a raid that is faster than the forms still gets both for the second phase
                    while (StartPassedMark());
                    ClearFormEvents();
                    RemoveAnimalForms();
                    _form = FORM_NONE;
                    DoCastSelf(SPELL_KINGLY_CONVICTION, true);
                    DoCastSelf(SPELL_WILD_FORM);
                    _events.ScheduleEvent(EVENT_WILD_FORM_DONE, 1s);
                    break;
                case EVENT_WILD_FORM_DONE:
                    // the cast is over (or was stopped): he is in Wild Form from here on
                    if (!me->HasAura(SPELL_WILD_FORM))
                        DoCastSelf(SPELL_WILD_FORM, true);
                    me->RemoveAurasDueToSpell(SPELL_KINGLY_CONVICTION);
                    _form = FORM_WILD;
                    _events.ScheduleEvent(EVENT_ASSIMILATION, 4s);
                    _events.ScheduleEvent(EVENT_SCREECH, 2s);
                    _events.ScheduleEvent(EVENT_LACERATION, 8s);
                    _events.ScheduleEvent(EVENT_CHAIN_LIGHTNING, 6s);
                    _events.ScheduleEvent(EVENT_MALIGNANCY, 10s);
                    break;
                case EVENT_CONVOKE:
                {
                    // from the edge of the fight: 20-30 yd out (INFERRED, kept on his platform). GetRandomNearPosition takes any point inside that
                    // radius: every third spirit rose among the melee and went off at once.
                    Position place = me->GetPosition();
                    for (uint8 tries = 0; tries < 8; ++tries)
                    {
                        Position const at = me->GetNearPosition(frand(20.0f, 30.0f), rand_norm() * static_cast<float>(2 * M_PI));
                        if (me->GetExactDist2d(at) > me->GetExactDist2d(place) && std::abs(at.GetPositionZ() - me->GetPositionZ()) < 3.0f)
                            place = at;
                        if (me->GetExactDist2d(place) >= 19.0f)
                            break;
                    }
                    me->SummonCreature(NPC_WILD_SPIRIT, place, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 5s);
                    _events.Repeat(8s);
                    break;
                }
                case EVENT_LACERATION:
                    DoCastVictim(SPELL_DIRE_LACERATION);
                    if (_form == FORM_WILD)
                        _events.Repeat(20s);
                    else
                        _events.Repeat(12s, 14s);
                    break;
                case EVENT_SCREECH:
                    DoCastSelf(SPELL_DREADFUL_SCREECH);
                    break;
                case EVENT_SILKEN_TOMB:
                    for (uint8 i = 0; i < 5; ++i)
                        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 40.0f, true, true, -int32(SPELL_SILKEN_TOMB)))
                            DoCast(target, SPELL_SILKEN_TOMB, true);
                    break;
                case EVENT_MALIGNANCY:
                    DoCastSelf(SPELL_MALIGNANCY);
                    if (_form == FORM_WILD)
                        _events.Repeat(20s);
                    break;
                case EVENT_SAVAGE_SLAM:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        me->GetMotionMaster()->MoveCharge(target->GetPositionX(), target->GetPositionY(), target->GetPositionZ(), SPEED_CHARGE, POINT_SAVAGE_SLAM, true);
                    break;
                case EVENT_SAVAGE_SLAM_HIT:
                {
                    std::list<Player*> players;
                    me->GetPlayerListInGrid(players, 15.0f);
                    for (Player* player : players)
                        if (!player->IsGameMaster())
                            me->CastSpell(player, SPELL_SAVAGE_SLAM, true);
                    if (Unit* victim = me->GetVictim())
                        me->GetMotionMaster()->MoveChase(victim);
                    break;
                }
                case EVENT_CHAIN_LIGHTNING:
                    if (_form == FORM_LIZARD || _form == FORM_WILD)
                    {
                        DoCastVictim(SPELL_CHAIN_LIGHTNING);
                        if (_form == FORM_WILD)
                            _events.Repeat(13s);
                        else
                            _events.Repeat(9s, 11s);
                    }
                    break;
                case EVENT_DREAMFALL:
                    DoCastSelf(SPELL_DREAMFALL_DAMAGE, true);
                    _events.Repeat(2s);
                    break;
                case EVENT_ASSIMILATION:
                    for (uint8 i = 0; i < 3; ++i)
                        DoCastSelf(SPELL_ASSIMILATION_POOL, true);
                    _events.Repeat(10s);
                    break;
                case EVENT_BERSERK:
                    DoCastSelf(SPELL_BERSERK, true);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    enum HealthMark : uint8
    {
        MARK_AHEAD,
        MARK_PASSED,
        MARK_STARTED
    };

    // Dreamfall and Convoke the Spirits run to the end of the fight once started; both have a 3 s cast in the video.
    bool StartPassedMark()
    {
        if (_dreamfall == MARK_PASSED)
        {
            _dreamfall = MARK_STARTED;
            _events.ScheduleEvent(EVENT_DREAMFALL, 3s);
            return true;
        }
        if (_convoke == MARK_PASSED)
        {
            _convoke = MARK_STARTED;
            _events.ScheduleEvent(EVENT_CONVOKE, 3s);
            return true;
        }
        return false;
    }

    void NextAnimalForm()
    {
        _events.CancelEvent(EVENT_COSMIC_WRATH);

        std::vector<Form> choices;
        for (Form form : { FORM_RAVEN, FORM_SPIDER, FORM_LIZARD })
            if (form != _lastAnimalForm)
                choices.push_back(form);
        _form = Trinity::Containers::SelectRandomContainerElement(choices);
        _lastAnimalForm = _form;

        switch (_form)
        {
            case FORM_RAVEN:
                DoCastSelf(SPELL_RAVEN_FORM);
                _events.ScheduleEvent(EVENT_LACERATION, 8s, 10s);
                _events.ScheduleEvent(EVENT_SCREECH, 18s);
                break;
            case FORM_SPIDER:
                DoCastSelf(SPELL_SPIDER_FORM);
                _events.ScheduleEvent(EVENT_MALIGNANCY, 9s);
                _events.ScheduleEvent(EVENT_SILKEN_TOMB, 27s);
                break;
            default:
                DoCastSelf(SPELL_LIZARD_FORM);
                _events.ScheduleEvent(EVENT_CHAIN_LIGHTNING, 6s);
                _events.ScheduleEvent(EVENT_SAVAGE_SLAM, 16s);
                _events.ScheduleEvent(EVENT_SAVAGE_SLAM, 26s);
                break;
        }
        // 3 s cast and 30 s of the form; the times above count from the start of the cast as well
        _events.ScheduleEvent(EVENT_FORM_OVER, 33s);
    }

    void ClearFormEvents()
    {
        _events.CancelEvent(EVENT_SCREECH);
        _events.CancelEvent(EVENT_SILKEN_TOMB);
        _events.CancelEvent(EVENT_MALIGNANCY);
        _events.CancelEvent(EVENT_SAVAGE_SLAM);
        _events.CancelEvent(EVENT_LACERATION);
        _events.CancelEvent(EVENT_CHAIN_LIGHTNING);
    }

    void RemoveAnimalForms()
    {
        me->RemoveAurasDueToSpell(SPELL_RAVEN_FORM);
        me->RemoveAurasDueToSpell(SPELL_SPIDER_FORM);
        me->RemoveAurasDueToSpell(SPELL_LIZARD_FORM);
    }

    void Cleanup()
    {
        _summons.DespawnAll();
        ClassicHyjalBestGuess::RemoveAuraFromPlayers(me, { SPELL_SILKEN_TOMB, SPELL_ASSIMILATION_DOT, SPELL_MALIGNANCY, SPELL_DIRE_LACERATION });
    }

    EventMap _events;
    SummonList _summons;
    Form _form = FORM_NONE;
    Form _lastAnimalForm = FORM_NONE;
    bool _wildFormStarted = false;
    HealthMark _dreamfall = MARK_AHEAD;
    HealthMark _convoke = MARK_AHEAD;
};

// Chain Lightning (1269904): a Grounding Totem that takes it takes all of it, the jumps too (mobalytics.gg and method.gg, read 31 Dec 2026). The
// core only moves the first target to the totem and lets it jump on from there, into the melee round the totem.
class classic_spell_hyjal_wild_king_chain_lightning : public SpellScript
{
    void StopAtTotem(std::list<WorldObject*>& targets)
    {
        if (Unit const* first = GetExplTargetUnit(); first && first->IsTotem())
            targets.clear();
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_wild_king_chain_lightning::StopAtTotem, EFFECT_0, TARGET_UNIT_TARGET_ENEMY);
    }
};

// Wild Spirit (256654), summoned by Convoke the Spirits: "these spirits will close in on the Wild King's enemies and
// detonate". It picks a random player, follows only them at a slow run (INFERRED 70%, so it can be outrun or killed), and
// detonates (1269508: nature damage within 10 yd, kills the spirit) when it reaches them.
struct classic_npc_hyjal_wild_spirit : public ScriptedAI
{
    enum
    {
        SPELL_DETONATE = 1269508
    };

    explicit classic_npc_hyjal_wild_spirit(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetCanMelee(false);
        me->SetSpeedRate(MOVE_RUN, 0.7f);
        ScriptedAI::InitializeAI();
    }

    void IsSummonedBy(WorldObject* /*summoner*/) override
    {
        PickTarget();
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (_detonated)
            return;

        Unit* target = ObjectAccessor::GetUnit(*me, _target);
        if (!target || !target->IsAlive())
        {
            PickTarget();
            return;
        }

        if (me->IsWithinDist(target, 4.0f))
        {
            _detonated = true;
            DoCastSelf(SPELL_DETONATE, true);
        }
    }

private:
    void PickTarget()
    {
        std::list<Player*> players;
        me->GetPlayerListInGrid(players, 80.0f);
        players.remove_if([](Player const* player) { return player->IsGameMaster() || !player->IsAlive(); });
        if (players.empty())
            return;

        Player* target = Trinity::Containers::SelectRandomContainerElement(players);
        _target = target->GetGUID();
        me->GetThreatManager().AddThreat(target, 100000.0f, nullptr, true, true);
        me->GetThreatManager().FixateTarget(target);
        AttackStart(target);
    }

    ObjectGuid _target;
    bool _detonated = false;
};

// Silken Tomb web (256746): rooted and passive; killing it frees the player in it (removes 1269767 from them).
struct classic_npc_hyjal_silken_tomb_web : public ScriptedAI
{
    enum
    {
        SPELL_SILKEN_TOMB = 1269767
    };

    explicit classic_npc_hyjal_silken_tomb_web(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetCanMelee(false);
        me->SetControlled(true, UNIT_STATE_ROOT);
        ScriptedAI::InitializeAI();
    }

    void SetGUID(ObjectGuid const& guid, int32 /*id*/) override
    {
        _prisoner = guid;
        // in combat from the start, so the raid (and bots) see it as an enemy to kill
        if (Unit* prisoner = ObjectAccessor::GetUnit(*me, guid))
        {
            me->EngageWithTarget(prisoner);
            me->Attack(prisoner, false);   // no melee; only so it has a target: raid bots leave out an enemy without one
        }
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (Unit* prisoner = ObjectAccessor::GetUnit(*me, _prisoner))
            prisoner->RemoveAurasDueToSpell(SPELL_SILKEN_TOMB);
    }

    void UpdateAI(uint32 /*diff*/) override { }

private:
    ObjectGuid _prisoner;
};

// Silken Tomb (1269767) on a player. Effect 2 (linked summon) would make the player summon the web with SummonProperties 64,
// which our client data has no row for; the Wild King summons it instead, on the player, for as long as the tomb lasts, and
// it goes away with the tomb.
class classic_aura_hyjal_silken_tomb : public AuraScript
{
    static constexpr uint32 NPC_SILKEN_TOMB_WEB = 256746;

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster)
            return;

        if (TempSummon* web = caster->SummonCreature(NPC_SILKEN_TOMB_WEB, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, Milliseconds(std::max(GetDuration(), 1000))))
        {
            _web = web->GetGUID();
            if (web->AI())
                web->AI()->SetGUID(target->GetGUID(), 0);
        }
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        if (Creature* web = ObjectAccessor::GetCreature(*GetTarget(), _web))
            if (web->IsAlive())
                web->DespawnOrUnsummon();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_aura_hyjal_silken_tomb::HandleApply, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_silken_tomb::HandleRemove, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
    }

    ObjectGuid _web;
};

// Assimilation pool damage (1269532): "inflicts nature damage every 2 sec, transferring that much health to the Wild King".
// The client spell has only the damage; the heal for the same amount goes to the caster here.
class classic_aura_hyjal_assimilation : public AuraScript
{
    void HandlePeriodic(AuraEffect const* aurEff)
    {
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive() || aurEff->GetAmount() <= 0)
            return;

        HealInfo healInfo(caster, caster, uint32(aurEff->GetAmount()), GetSpellInfo(), GetSpellInfo()->GetSchoolMask());
        caster->HealBySpell(healInfo);
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_hyjal_assimilation::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
    }
};

// Time-Lost Battalion (encounter 3339): Vaelorian 250081, Basaltus 250080 and Astraea 261790 (live ids and displays,
// Wowhead's WoW Forever NPC pages). Health handover, per the method.gg and mobalytics guides and the world first video
// (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=1190): one fights at a time, Vaelorian first. At 50% the next one joins; at 40%
// the current one gets ready to leave and is gone 6 s later (video: Vaelorian left with 32.7%, Basaltus with 34.4%, Astraea,
// under her shield, with 39.9%). Order Vaelorian -> Basaltus -> Astraea -> Vaelorian. On the second lap each one fights to the
// death, and the next one joins when it dies (video). All three must die. A wipe resets all three (and brings back any that died).
// About 40 s after joining each one calls its allies (video): Basaltus a Druid of the Claw and two Treant Saplings, Astraea a Dryad,
// a Treant Sapling and an Archer, Vaelorian a Huntress. The lines they yell are read off the video too.
// Spells (client 71346; first casts per the video, repeats INFERRED unless the video shows two):
//   Vaelorian: Chaos Brand 1290793 on the tank every 12-16 s; Fel Kindling 1290729 (magic debuff on players near him) every
//              20-25 s; Metamorphosis 1291019 every 40-45 s, 10 s in demon form with Chaotic Attack 1291026 at random players
//              every 2 s, then a threat wipe.
//   Basaltus:  Curse of the Mountain 1313152 (root) on a random player every 25-30 s; Avalanche Wave 1291107 every 20-25 s.
//              Boulder Toss 20 s after he joins and every 18-20 s.
//   Astraea:   Phasic Rend 1291146 on the tank every 12-16 s; Prismatic Aegis 1291148 (shield and arcane pulses) every 50 s.
//              Arcane Bloom 1313330 (DBM-Vanilla 4e8e90068) on a random player every 25-30 s, first 15-20 s (INFERRED): when it
//              runs out or is dispelled it bursts (1291143: launches the player, Arcane damage around) and leaves an Arcane Bloom
//              patch, area trigger 48181917 with 1291383 (5 yd, 30 s, INFERRED). See classic_aura_hyjal_astraea_arcane_bloom.
//   Chaos Brand leaves Fel Fire 1313148 where the tank walks (method.gg; its trigger 1290792 is not in the client): area
//              trigger 48181916, 3 yd, 20 s (INFERRED). See classic_aura_hyjal_vaelorian_chaos_brand.
namespace ClassicHyjalBattalion
{
enum : uint32
{
    NPC_VAELORIAN = 250081,
    NPC_BASALTUS  = 250080,
    NPC_ASTRAEA   = 261790,

    // the allies they call: names, levels and health from the video, own entries because the live ids are not known
    NPC_DRUID_OF_THE_CLAW = 8387221,
    NPC_TREANT_SAPLING    = 8387222,
    NPC_DRYAD             = 8387223,
    NPC_ARCHER            = 8387224,
    NPC_HUNTRESS          = 8387225
};

enum Says : uint8
{
    SAY_JOIN       = 0,
    SAY_JOIN_AGAIN = 1,
    SAY_ALLIES     = 2,
    SAY_SPELL      = 3,
    SAY_DEATH      = 4
};

uint32 NextOf(uint32 entry)
{
    switch (entry)
    {
        case NPC_VAELORIAN: return NPC_BASALTUS;
        case NPC_BASALTUS:  return NPC_ASTRAEA;
        default:            return NPC_VAELORIAN;
    }
}
}

// Basaltus's boulder (263934, live id and display 143912 x3, EG Link 71427). Boulder Toss: "he drops his target and throws at a
// spot on the ground; the boulder rolls through 1-2 players 3.1-3.6 s after the start" (DBM). It rolls from him through the
// spot and on for 25 yd (INFERRED), and every player it passes within 3.5 yd (INFERRED) takes Boulder Toss 1291088 (damage
// and knock back) once.
struct classic_npc_hyjal_basaltus_boulder : public ScriptedAI
{
    static constexpr uint32 SPELL_BOULDER_HIT = 1291088;

    explicit classic_npc_hyjal_basaltus_boulder(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetCanMelee(false);
        me->SetReactState(REACT_PASSIVE);
        me->SetUninteractible(true);
        me->SetSpeedRate(MOVE_RUN, 2.0f);
        ScriptedAI::InitializeAI();
    }

    void Roll(Position const& end)
    {
        _rolling = true;
        me->GetMotionMaster()->MovePoint(POINT_END, end, true);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type == POINT_MOTION_TYPE && id == POINT_END)
        {
            _rolling = false;
            me->DespawnOrUnsummon(500ms);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_rolling)
            return;

        _checkTimer += diff;
        if (_checkTimer < 200)
            return;
        _checkTimer = 0;

        std::list<Player*> players;
        me->GetPlayerListInGrid(players, 3.5f);
        for (Player* player : players)
        {
            if (!player->IsAlive() || player->IsGameMaster() || !_hit.insert(player->GetGUID()).second)
                continue;
            me->CastSpell(player, SPELL_BOULDER_HIT, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        }
    }

private:
    static constexpr uint32 POINT_END = 1;

    GuidSet _hit;
    uint32 _checkTimer = 0;
    bool _rolling = false;
};

struct classic_boss_hyjal_time_lost_battalion : public ScriptedAI
{
    enum
    {
        SPELL_CHAOS_BRAND           = 1290793,
        SPELL_FEL_KINDLING          = 1290729,
        SPELL_METAMORPHOSIS         = 1291019,
        SPELL_CHAOTIC_ATTACK        = 1291026,
        SPELL_CURSE_OF_THE_MOUNTAIN = 1313152,
        SPELL_AVALANCHE_WAVE        = 1291107,
        SPELL_PHASIC_REND           = 1291146,
        SPELL_PRISMATIC_AEGIS       = 1291148,
        SPELL_BOULDER_TOSS          = 1291080,
        SPELL_ARCANE_BLOOM          = 1313330,

        NPC_BOULDER = 263934,

        EVENT_CHAOS_BRAND = 1,
        EVENT_FEL_KINDLING,
        EVENT_METAMORPHOSIS,
        EVENT_CHAOTIC_ATTACK,
        EVENT_META_END,
        EVENT_CURSE,
        EVENT_AVALANCHE,
        EVENT_PHASIC_REND,
        EVENT_PRISMATIC_AEGIS,
        EVENT_BOULDER_TOSS,
        EVENT_ALLIES,
        EVENT_ARCANE_BLOOM,

        ACTION_ACTIVATE        = 1,
        ACTION_GROUP_RESET     = 2,
        ACTION_BOULDER_RELEASE = 3
    };

    explicit classic_boss_hyjal_time_lost_battalion(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _events.Reset();
        me->SetRegenerateHealth(false);
        me->SetFullHealth();
        _summons.DespawnAll();
        _calledNext = false;
        _leaveTimer = 0;
        _callWaiting = false;
        if (me->GetEntry() == ClassicHyjalBattalion::NPC_VAELORIAN)
        {
            _lap = 1;
            SetInactive(false);
        }
        else
        {
            _lap = 0;
            SetInactive(true);
        }
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        ScheduleSpells();
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        if (_inactive)
            return;
        ScriptedAI::EnterEvadeMode(why);
        ResetGroup();
    }

    void DoAction(int32 action) override
    {
        if (action == ACTION_ACTIVATE)
        {
            if (!me->IsAlive())
                return;
            if (!_inactive)
            {
                // called for its second turn while still on its first (the raid held it above 40%): its turn follows as it leaves,
                // or the call would be lost and nobody would be left to fight
                _callWaiting = _lap == 1;
                return;
            }
            _callWaiting = false;
            _lap = _lap == 0 ? 1 : 2;
            _calledNext = false;
            _leaveTimer = 0;
            SetInactive(false);
            Yell(_lap == 1 ? ClassicHyjalBattalion::SAY_JOIN : ClassicHyjalBattalion::SAY_JOIN_AGAIN);
            DoZoneInCombat();
            ScheduleSpells();
        }
        else if (action == ACTION_GROUP_RESET && me->IsAlive())
        {
            // the base evade (not ours, which ignores evades while out of the fight): leaves combat, ends the engagement,
            // walks home and calls Reset()
            _inactive = false;
            ScriptedAI::EnterEvadeMode(EvadeReason::Other);
            if (!me->IsInEvadeMode())
                Reset();
        }
        else if (action == ACTION_BOULDER_RELEASE && me->IsAlive())
            ReleaseBoulder();
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (_inactive)
        {
            damage = 0;
            return;
        }

        uint64 const health = me->GetHealth();
        uint64 const maxHealth = std::max<uint64>(me->GetMaxHealth(), 1);
        if (_lap == 1)
        {
            // it leaves 6 s after it reaches 40%; nobody dies on the first lap
            uint64 const floor = me->CountPctFromMaxHealth(10);
            if (health <= floor)
                damage = 0;
            else if (health - damage < floor)
                damage = uint32(health - floor);
        }

        uint64 const after = health > damage ? health - damage : 0;
        float const pctAfter = float(after) * 100.0f / float(maxHealth);
        if (!_calledNext && _lap == 1 && pctAfter <= 50.0f)
            CallNext();

        if (_lap == 1 && !_leaveTimer && after <= me->CountPctFromMaxHealth(40))
            _leaveTimer = 6000;
    }

    void JustDied(Unit* /*killer*/) override
    {
        Yell(ClassicHyjalBattalion::SAY_DEATH);
        _events.Reset();
        if (!_calledNext)
            CallNext();
    }

    void JustSummoned(Creature* summon) override
    {
        if (summon->GetEntry() != NPC_BOULDER)
            _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_inactive || !UpdateVictim())
            return;

        if (_leaveTimer)
        {
            if (_leaveTimer <= diff)
            {
                _leaveTimer = 0;
                Leave();
                return;
            }
            _leaveTimer -= diff;
        }

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_ALLIES:
                    CallAllies();
                    break;
                case EVENT_CHAOS_BRAND:
                    DoCastVictim(SPELL_CHAOS_BRAND);
                    _events.Repeat(12s, 16s);
                    break;
                case EVENT_FEL_KINDLING:
                    DoCastSelf(SPELL_FEL_KINDLING);
                    _events.Repeat(20s, 25s);
                    break;
                case EVENT_METAMORPHOSIS:
                    DoCastSelf(SPELL_METAMORPHOSIS);
                    Yell(ClassicHyjalBattalion::SAY_SPELL);
                    for (uint32 i = 0; i < 5; ++i)
                        _events.ScheduleEvent(EVENT_CHAOTIC_ATTACK, Milliseconds(2000 * (i + 1)));
                    _events.ScheduleEvent(EVENT_META_END, 11s);
                    _events.Repeat(40s, 45s);
                    break;
                case EVENT_CHAOTIC_ATTACK:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 30.0f, true))
                        DoCast(target, SPELL_CHAOTIC_ATTACK, true);
                    break;
                case EVENT_META_END:
                    ResetThreatList();
                    break;
                case EVENT_CURSE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 60.0f, true))
                        DoCast(target, SPELL_CURSE_OF_THE_MOUNTAIN);
                    _events.Repeat(25s, 30s);
                    break;
                case EVENT_AVALANCHE:
                    DoCastSelf(SPELL_AVALANCHE_WAVE);
                    _events.Repeat(20s, 25s);
                    break;
                case EVENT_PHASIC_REND:
                    DoCastVictim(SPELL_PHASIC_REND);
                    _events.Repeat(12s, 16s);
                    break;
                case EVENT_PRISMATIC_AEGIS:
                    DoCastSelf(SPELL_PRISMATIC_AEGIS);
                    _events.Repeat(50s);
                    break;
                case EVENT_ARCANE_BLOOM:
                {
                    Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 60.0f, true);
                    if (!target)
                        target = SelectTarget(SelectTargetMethod::Random, 0, 60.0f, true);
                    if (target)
                        me->AddAura(SPELL_ARCANE_BLOOM, target);
                    _events.Repeat(25s, 30s);
                    break;
                }
                case EVENT_BOULDER_TOSS:
                {
                    // not at the tank when anyone else is near (DBM: he drops his target and throws at a spot)
                    Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 40.0f, true);
                    if (!target)
                        target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true);
                    if (target)
                    {
                        _boulderSpot = target->GetPosition();
                        DoCastSelf(SPELL_BOULDER_TOSS);
                        Yell(ClassicHyjalBattalion::SAY_SPELL);
                    }
                    _events.Repeat(18s, 20s);
                    break;
                }
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void ScheduleSpells()
    {
        _events.Reset();
        switch (me->GetEntry())
        {
            case ClassicHyjalBattalion::NPC_VAELORIAN:
                _events.ScheduleEvent(EVENT_CHAOS_BRAND, 5s, 8s);
                _events.ScheduleEvent(EVENT_FEL_KINDLING, 12s, 17s);
                _events.ScheduleEvent(EVENT_METAMORPHOSIS, 34s);
                _events.ScheduleEvent(EVENT_ALLIES, 44s);
                break;
            case ClassicHyjalBattalion::NPC_BASALTUS:
                _events.ScheduleEvent(EVENT_AVALANCHE, 25s);
                _events.ScheduleEvent(EVENT_CURSE, 10s, 15s);
                _events.ScheduleEvent(EVENT_BOULDER_TOSS, 20s);
                _events.ScheduleEvent(EVENT_ALLIES, _lap == 2 ? 33s : 40s);
                break;
            case ClassicHyjalBattalion::NPC_ASTRAEA:
                _events.ScheduleEvent(EVENT_PHASIC_REND, 3s, 7s);
                _events.ScheduleEvent(EVENT_PRISMATIC_AEGIS, _lap == 2 ? 30s : 40s);
                _events.ScheduleEvent(EVENT_ALLIES, _lap == 2 ? 46s : 42s);
                _events.ScheduleEvent(EVENT_ARCANE_BLOOM, 15s, 20s);
                break;
            default:
                break;
        }
    }

    void SetInactive(bool inactive)
    {
        _inactive = inactive;
        me->SetReactState(inactive ? REACT_PASSIVE : REACT_AGGRESSIVE);
        me->SetImmuneToPC(inactive, false);
    }

    // not every line is known (see world 2027_01_08_16)
    void Yell(uint8 group)
    {
        if (sCreatureTextMgr->TextExist(me->GetEntry(), group))
            Talk(group);
    }

    void CallNext()
    {
        _calledNext = true;
        if (Creature* next = me->FindNearestCreature(ClassicHyjalBattalion::NextOf(me->GetEntry()), 150.0f, true))
            next->AI()->DoAction(ACTION_ACTIVATE);
    }

    // INFERRED: they come from about 25 yd away, out of the ghostly army around the boss.
    void CallAllies()
    {
        using namespace ClassicHyjalBattalion;
        Yell(SAY_ALLIES);
        std::vector<uint32> allies;
        switch (me->GetEntry())
        {
            case NPC_VAELORIAN: allies = { NPC_HUNTRESS }; break;
            case NPC_BASALTUS:  allies = { NPC_DRUID_OF_THE_CLAW, NPC_TREANT_SAPLING, NPC_TREANT_SAPLING }; break;
            case NPC_ASTRAEA:   allies = { NPC_DRYAD, NPC_TREANT_SAPLING, NPC_ARCHER }; break;
            default: break;
        }

        float const base = frand(0.0f, 2.0f * float(M_PI));
        for (std::size_t i = 0; i < allies.size(); ++i)
        {
            Position const spot = me->GetFirstCollisionPosition(25.0f, base + 0.15f * float(i));
            if (Creature* ally = me->SummonCreature(allies[i], spot, TEMPSUMMON_CORPSE_TIMED_DESPAWN, 10s))
                if (ally->IsAIEnabled())
                    ally->AI()->DoZoneInCombat();
        }
    }

    // 6 s after 40% on the first lap: out of the fight until its second turn.
    void Leave()
    {
        _events.Reset();
        me->InterruptNonMeleeSpells(false);
        me->AttackStop();
        SetInactive(true);
        me->GetMotionMaster()->Clear();
        if (_callWaiting)
            DoAction(ACTION_ACTIVATE);
        else
            me->GetMotionMaster()->MovePoint(0, me->GetHomePosition());
    }

    // Boulder Toss 1291080 has finished its cast (its summon effect is replaced, see classic_spell_hyjal_basaltus_boulder_toss).
    void ReleaseBoulder()
    {
        float const angle = me->GetAbsoluteAngle(_boulderSpot);
        float const length = std::max(me->GetExactDist2d(_boulderSpot), 5.0f) + 25.0f;
        Position start = me->GetPosition();
        me->MovePosition(start, 3.0f, angle - me->GetOrientation());
        start.SetOrientation(angle);
        Position end(me->GetPositionX() + length * std::cos(angle), me->GetPositionY() + length * std::sin(angle), _boulderSpot.GetPositionZ());
        me->UpdateGroundPositionZ(end.m_positionX, end.m_positionY, end.m_positionZ);
        if (TempSummon* boulder = me->SummonCreature(NPC_BOULDER, start, TEMPSUMMON_TIMED_DESPAWN, 8s))
            if (classic_npc_hyjal_basaltus_boulder* script = CAST_AI(classic_npc_hyjal_basaltus_boulder, boulder->AI()))
                script->Roll(end);
    }

    void ResetGroup()
    {
        for (uint32 entry : { ClassicHyjalBattalion::NPC_VAELORIAN, ClassicHyjalBattalion::NPC_BASALTUS, ClassicHyjalBattalion::NPC_ASTRAEA })
        {
            if (entry == me->GetEntry())
                continue;
            for (Creature* other : ClassicHyjalBestGuess::FindFightUnits(me, { entry }, 200.0f))
            {
                if (!other->IsAlive())
                    other->Respawn(true);
                else
                    other->AI()->DoAction(ACTION_GROUP_RESET);
            }
        }
    }

    EventMap _events;
    SummonList _summons{ me };
    Position _boulderSpot;
    uint32 _leaveTimer = 0;
    uint8 _lap = 0;
    bool _inactive = false;
    bool _calledNext = false;
    bool _callWaiting = false;
};

// Time-Lost Battalion ground effects (see the Battalion header): a patch the script places as a server-side area trigger whose
// classic_at_hyjal_fight_ground script deals the aura to players inside and removes the patch when its caster leaves the fight.
namespace ClassicHyjalBattalionGround
{
void Place(Unit* caster, uint32 areaTriggerId, uint32 auraId, Position const& pos, int32 durationMs, float minSpacing)
{
    if (!caster || !caster->IsInWorld())
        return;
    if (minSpacing > 0.0f)
        for (AreaTrigger const* other : caster->GetAreaTriggers(auraId))
            if (other->GetEntry() == areaTriggerId && other->GetExactDist2d(pos) < minSpacing)
                return;
    SpellInfo const* info = sSpellMgr->GetSpellInfo(auraId, caster->GetMap()->GetDifficultyID());
    SpellCastVisual visual = { info ? info->GetSpellXSpellVisualId(caster) : 0, 0 };
    AreaTrigger::CreateAreaTrigger({ areaTriggerId, true }, pos, durationMs, caster, nullptr, visual, info);
}
}

// Chaos Brand 1290793 (Vaelorian, on the tank): each tick leaves Fel Fire under the tank, at most one patch per 3 yd.
class classic_aura_hyjal_vaelorian_chaos_brand : public AuraScript
{
    void HandleTick(AuraEffect const* /*aurEff*/)
    {
        PreventDefaultAction();   // its trigger 1290792 is server-side only
        if (Unit* target = GetTarget())
            ClassicHyjalBattalionGround::Place(GetCaster(), 48181916, 1313148, target->GetPosition(), 20000, 3.0f);
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_hyjal_vaelorian_chaos_brand::HandleTick, EFFECT_1, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// Arcane Bloom 1313330 (Astraea, on a player): when it runs out or is dispelled, Arcane Bloom 1291143 bursts on the player
// (launch + Arcane damage around) and an Arcane Bloom patch stays on the spot.
class classic_aura_hyjal_astraea_arcane_bloom : public AuraScript
{
    void HandleTick(AuraEffect const* /*aurEff*/)
    {
        PreventDefaultAction();   // no trigger spell in the client
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        AuraRemoveMode const mode = GetTargetApplication()->GetRemoveMode();
        if (mode != AURA_REMOVE_BY_EXPIRE && mode != AURA_REMOVE_BY_ENEMY_SPELL)
            return;
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster || !caster->IsAlive() || !target)
            return;
        caster->CastSpell(target, 1291143, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        ClassicHyjalBattalionGround::Place(caster, 48181917, 1291383, target->GetPosition(), 30000, 0.0f);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Arcane Bloom on {} burst ({})", target->GetName(),
            mode == AURA_REMOVE_BY_EXPIRE ? "ran out" : "dispelled");
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_hyjal_astraea_arcane_bloom::HandleTick, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_astraea_arcane_bloom::HandleRemove, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL, AURA_EFFECT_HANDLE_REAL);
    }
};

// Boulder Toss 1291080: Basaltus rolls the boulder himself once the cast completes, so the summon effect must not bring a second one.
// The core summons in the launch phase: a hook on the hit comes too late to prevent it.
class classic_spell_hyjal_basaltus_boulder_toss : public SpellScript
{
    void HandleSummon(SpellEffIndex effIndex)
    {
        PreventHitDefaultEffect(effIndex);
        if (Creature* caster = GetCaster()->ToCreature())
            if (caster->IsAIEnabled())
                caster->AI()->DoAction(3 /*ACTION_BOULDER_RELEASE*/);
    }

    void Register() override
    {
        OnEffectLaunch += SpellEffectFn(classic_spell_hyjal_basaltus_boulder_toss::HandleSummon, EFFECT_0, SPELL_EFFECT_SUMMON);
    }
};

// Gharalis the Abyssal (encounter 3345) and Kathris's spirit 254472 (live id, display 136184), per the method.gg guide of the
// live fight: when Gharalis falls, Kathris's spirit rises and fights for 30 s. If the raid takes her to 40% in that time the
// fight is won (Gharalis dies for good). If not, she goes back into him and Gharalis gets up at full health with Unstable
// Possession 1287664 (+5% damage done, +20% damage taken) and the fight goes on; her health stays where the raid left it.
// Gharalis's spells and timers are the ones from world 2026_12_12_81 (DBM first casts): Rotting Spit 1263726, Boiling
// Scream 1263086, Reeking Miasma 1298627 (at his target, world 2026_12_12_86), Vicious Bite 1263129. The spirit casts Piercing
// Wail 1287735 (the whole raid stunned for 8 s) once, when she comes out: in the world first video her health stands still for 8 s
// and then falls evenly until she is at 40% (0:57:57 to 0:58:27).
// Left out (no data): the opening with four Pearls of Elune collected under water past Underdusk Frenzy packs.
struct classic_boss_hyjal_gharalis : public ScriptedAI
{
    enum
    {
        SPELL_ROTTING_SPIT       = 1263726,
        SPELL_BOILING_SCREAM     = 1263086,
        SPELL_REEKING_MIASMA     = 1298627,
        SPELL_VICIOUS_BITE       = 1263129,
        SPELL_UNSTABLE_POSSESSION = 1287664,

        NPC_KATHRIS_SPIRIT = 254472,

        EVENT_ROTTING_SPIT = 1,
        EVENT_BOILING_SCREAM,
        EVENT_REEKING_MIASMA,
        EVENT_VICIOUS_BITE,
        EVENT_SPIRIT_RETURNS,

        ACTION_WIPE = 1
    };

    explicit classic_boss_hyjal_gharalis(Creature* creature) : ScriptedAI(creature), _summons(creature) { }

    void Reset() override
    {
        _events.Reset();
        _summons.DespawnAll();
        EndSpiritLook();
        _spiritPhase = false;
        _spiritHealthPct = 100.0f;
        me->RemoveAurasDueToSpell(SPELL_UNSTABLE_POSSESSION);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        ScheduleSpells();
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        if (_spiritPhase)
            return;
        ScriptedAI::EnterEvadeMode(why);
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    void JustDied(Unit* /*killer*/) override
    {
        _summons.DespawnAll();
    }

    void DoAction(int32 action) override
    {
        if (action == ACTION_WIPE && _spiritPhase)
        {
            _spiritPhase = false;
            EndSpiritLook();
            ScriptedAI::EnterEvadeMode(EvadeReason::Other);
        }
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (_spiritPhase)
        {
            damage = 0;
            return;
        }
        if (damage >= me->GetHealth())
        {
            damage = uint32(me->GetHealth() - 1);
            StartSpiritPhase();
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (_spiritPhase)
        {
            _events.Update(diff);
            if (_events.ExecuteEvent() == EVENT_SPIRIT_RETURNS)
                Revive();
            return;
        }

        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_ROTTING_SPIT:
                    DoCastSelf(SPELL_ROTTING_SPIT);
                    _events.Repeat(15800ms, 19400ms);
                    break;
                case EVENT_BOILING_SCREAM:
                    DoCastSelf(SPELL_BOILING_SCREAM);
                    _events.Repeat(20s, 30s);
                    break;
                case EVENT_REEKING_MIASMA:
                    DoCastVictim(SPELL_REEKING_MIASMA);
                    _events.Repeat(16900ms, 22800ms);
                    break;
                case EVENT_VICIOUS_BITE:
                    DoCastVictim(SPELL_VICIOUS_BITE);
                    _events.Repeat(10s, 14s);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void ScheduleSpells()
    {
        _events.Reset();
        _events.ScheduleEvent(EVENT_ROTTING_SPIT, 8100ms, 8400ms);
        _events.ScheduleEvent(EVENT_BOILING_SCREAM, 11800ms, 12100ms);
        _events.ScheduleEvent(EVENT_REEKING_MIASMA, 14000ms, 15700ms);
        _events.ScheduleEvent(EVENT_VICIOUS_BITE, 6s, 9s);
    }

    void StartSpiritPhase()
    {
        _spiritPhase = true;
        _events.Reset();
        me->InterruptNonMeleeSpells(false);
        me->AttackStop();
        me->SetReactState(REACT_PASSIVE);
        me->SetImmuneToPC(true, true);
        me->SetStandState(UNIT_STAND_STATE_DEAD);
        if (Creature* spirit = me->SummonCreature(NPC_KATHRIS_SPIRIT, me->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN))
        {
            spirit->SetHealth(std::max<uint64>(spirit->CountPctFromMaxHealth(int32(_spiritHealthPct)), 1));
            spirit->AI()->DoZoneInCombat();
        }
        _events.ScheduleEvent(EVENT_SPIRIT_RETURNS, 30s);
    }

    void EndSpiritLook()
    {
        me->SetStandState(UNIT_STAND_STATE_STAND);
        me->SetImmuneToPC(false, true);
        me->SetReactState(REACT_AGGRESSIVE);
    }

    void Revive()
    {
        for (ObjectGuid const& guid : _summons)
            if (Creature* spirit = ObjectAccessor::GetCreature(*me, guid))
                if (spirit->GetEntry() == NPC_KATHRIS_SPIRIT && spirit->IsAlive())
                    _spiritHealthPct = std::max(spirit->GetHealthPct(), 41.0f);
        _summons.DespawnEntry(NPC_KATHRIS_SPIRIT);
        _spiritPhase = false;
        EndSpiritLook();
        me->SetFullHealth();
        DoCastSelf(SPELL_UNSTABLE_POSSESSION, true);
        DoZoneInCombat();
        ScheduleSpells();
    }

    EventMap _events;
    SummonList _summons;
    bool _spiritPhase = false;
    float _spiritHealthPct = 100.0f;
};

struct classic_npc_hyjal_kathris_spirit : public ScriptedAI
{
    enum
    {
        SPELL_PIERCING_WAIL = 1287735,
        NPC_GHARALIS        = 250075,
        ACTION_WIPE         = 1,
        EVENT_PIERCING_WAIL = 1
    };

    explicit classic_npc_hyjal_kathris_spirit(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_PIERCING_WAIL, 500ms);
    }

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        // a wipe while she is up: Gharalis resets the fight
        if (Creature* gharalis = Gharalis())
            gharalis->AI()->DoAction(ACTION_WIPE);
        me->DespawnOrUnsummon();
    }

    void DamageTaken(Unit* attacker, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (_done)
        {
            damage = 0;
            return;
        }
        uint64 const floor = me->CountPctFromMaxHealth(40);
        if (me->GetHealth() <= floor || me->GetHealth() - damage <= floor)
        {
            damage = me->GetHealth() > floor ? uint32(me->GetHealth() - floor) : 0;
            _done = true;
            if (Creature* gharalis = Gharalis())
                Unit::Kill(attacker ? attacker : me, gharalis);
            me->DespawnOrUnsummon(1s);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (_done || !UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        if (_events.ExecuteEvent() == EVENT_PIERCING_WAIL)
            DoCastSelf(SPELL_PIERCING_WAIL);
    }

private:
    Creature* Gharalis() const
    {
        if (TempSummon const* summon = me->ToTempSummon())
            if (Unit* summoner = summon->GetSummonerUnit())
                return summoner->ToCreature();
        return me->FindNearestCreature(NPC_GHARALIS, 100.0f, true);
    }

    EventMap _events;
    bool _done = false;
};

// Bandalar's Thorns Aura 1250462 (client: a dummy aura that procs on melee and melee spells taken): the live hit it deals is
// Thorns Aura 1330887 (Wowhead lists both on Bandalar), so the proc casts that at the attacker.
class classic_aura_hyjal_bandalar_thorns : public AuraScript
{
    static constexpr uint32 SPELL_THORNS_DAMAGE = 1330887;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_THORNS_DAMAGE });
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* attacker = eventInfo.GetActor();
        Unit* owner = GetTarget();
        if (attacker && attacker != owner && attacker->IsAlive())
            owner->CastSpell(attacker, SPELL_THORNS_DAMAGE, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_aura_hyjal_bandalar_thorns::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// Bandalar's Force of Nature 1250316: he channels it for 10 s (world first video: the channel is on his cast bar 20, 80 and 141 s after
// the pull) and the Treants come down one after the other while he does. The client's own summon (1250320 -> 1250350, a random spot within
// 50 yd) uses SummonProperties 64, which our data has no row for, so he summons them here. Seven of them: DBM.
// INFERRED: even spacing over the channel, and 8 to 25 yd from him so that they stay on his platform.
class classic_aura_hyjal_bandalar_force_of_nature : public AuraScript
{
    static constexpr uint32 NPC_TREANT = 249823;
    static constexpr uint32 TREANTS = 7;

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* owner = GetTarget();
        for (uint32 i = 0; i < TREANTS; ++i)
            owner->m_Events.AddEventAtOffset([owner, id = GetId()]()
            {
                if (!owner->IsAlive() || !owner->IsInCombat() || !owner->HasAura(id))
                    return;
                Position const spot = owner->GetFirstCollisionPosition(frand(8.0f, 25.0f), frand(0.0f, 2.0f * float(M_PI)));
                if (Creature* treant = owner->SummonCreature(NPC_TREANT, spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 5s))
                    if (treant->IsAIEnabled())
                        treant->AI()->DoZoneInCombat();
            }, Milliseconds(700 + i * 1400));
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_aura_hyjal_bandalar_force_of_nature::HandleApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Elder Minderel, the Restoration of Ala'ro (encounter 3342), per the mobalytics guide of the live fight; ids, displays and
// spell lists from Wowhead's WoW Forever NPC pages.
// Phase 1: Minderel holds Ala'ro 250073 down. He is rooted, passive and takes 99% less damage (Debilitate 1288447). The raid
//   heals Ala'ro (starts at 30%, no regeneration) to full while two Huntresses (Aelandra 254160, Sylandris 254161) fight them
//   and waves of adds come: Blackthorne Sentinels 270731, Druids of the Talon 270764 (channel Debilitate 1307882 on Ala'ro)
//   and Druids of the Claw 270765 (Berserk 1331089: kite them). If Ala'ro dies the event fails and resets.
// Phase 2 (Ala'ro at full health): Minderel fights. Faerie Fire 1288561 on the tank, Moonfire 1331079, Enfeeble 1288558 and
//   Cyclonic Winds 1289941 (the live Cyclone's hit) on a random player; Ala'ro stuns him and the adds with Crystallize
//   1315286 (+25% fire damage taken).
// Huntresses: Glaive 1288471, Lucent Beam 1300821, Lunar Rage 1306794 once at 50%; Strength of the Moon 1307848 (+15% damage)
//   while the two stand within 30 yd of each other (live: keep them 30 yd apart).
// From DBM 12-18: 30% at the pull, two Talons every 29.9 s from 35.8 s, a Claw every 60.7 s from 63.4 s.
// INFERRED: two Sentinels with each pair of Talons, the Huntresses' timers and their spots (25 yd to his sides).
namespace ClassicHyjalMinderel
{
enum : uint32
{
    NPC_MINDEREL  = 253861,
    NPC_ALARO     = 250073,
    NPC_AELANDRA  = 254160,
    NPC_SYLANDRIS = 254161,
    NPC_SENTINEL  = 270731,
    NPC_TALON     = 270764,
    NPC_CLAW      = 270765,

    ACTION_ALARO_DIED  = 1,
    ACTION_ALARO_RESET = 2,
    ACTION_ALARO_FREED = 3
};
}

struct classic_boss_hyjal_elder_minderel : public ScriptedAI
{
    enum
    {
        SPELL_DEBILITATE     = 1288447,
        SPELL_FAERIE_FIRE    = 1288561,
        SPELL_MOONFIRE       = 1331079,
        SPELL_ENFEEBLE       = 1288558,
        SPELL_CYCLONIC_WINDS = 1289941,

        EVENT_WAVE = 1,
        EVENT_CHECK_ALARO,
        EVENT_FAERIE_FIRE,
        EVENT_MOONFIRE,
        EVENT_ENFEEBLE,
        EVENT_CYCLONIC_WINDS,
        EVENT_CLAW
    };

    explicit classic_boss_hyjal_elder_minderel(Creature* creature) : ScriptedAI(creature), _summons(creature) { }

    void Reset() override
    {
        _events.Reset();
        _summons.DespawnAll();
        _phase = 0;
        _wave = 0;
        me->SetReactState(REACT_PASSIVE);
        me->RemoveAurasDueToSpell(SPELL_DEBILITATE);
        if (Creature* alaro = Alaro())
        {
            if (!alaro->IsAlive())
                alaro->DespawnOrUnsummon(2s, 5s);   // this also runs from inside his own death: the corpse goes and he comes back a moment later
            else
                alaro->AI()->DoAction(ClassicHyjalMinderel::ACTION_ALARO_RESET);
        }
    }

    void MoveInLineOfSight(Unit* who) override
    {
        if (_phase != 0 || !who->IsPlayer() || who->ToPlayer()->IsGameMaster() || !who->IsAlive())
            return;
        if (me->IsWithinDistInMap(who, 30.0f) && me->IsValidAttackTarget(who))
            StartEvent();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        if (_phase == 0)
            StartEvent();
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
        summon->AI()->DoZoneInCombat();
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    void JustDied(Unit* /*killer*/) override
    {
        _summons.DespawnAll();
    }

    void DoAction(int32 action) override
    {
        if (action == ClassicHyjalMinderel::ACTION_ALARO_DIED && _phase != 0)
            EnterEvadeMode(EvadeReason::Other);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_CHECK_ALARO:
                {
                    Creature* alaro = Alaro();
                    if (alaro && alaro->IsAlive() && alaro->IsFullHealth())
                        StartPhaseTwo();
                    else
                        _events.Repeat(1s);
                    break;
                }
                case EVENT_CLAW:
                    me->SummonCreature(ClassicHyjalMinderel::NPC_CLAW, me->GetFirstCollisionPosition(30.0f, frand(0.0f, 2.0f * float(M_PI))),
                        TEMPSUMMON_CORPSE_TIMED_DESPAWN, 15s);
                    _events.Repeat(60700ms);            // DBM 12-18: bears every 60.7 s
                    break;
                case EVENT_WAVE:
                    SpawnWave();
                    _events.Repeat(29900ms);            // DBM 12-18: Debilitate every 29.9 s, by two druids
                    break;
                case EVENT_FAERIE_FIRE:
                    DoCastVictim(SPELL_FAERIE_FIRE);
                    _events.Repeat(25s, 30s);
                    break;
                case EVENT_MOONFIRE:
                    DoCastSelf(SPELL_MOONFIRE);
                    _events.Repeat(18s, 22s);
                    break;
                case EVENT_ENFEEBLE:
                    DoCastSelf(SPELL_ENFEEBLE);
                    _events.Repeat(30s, 35s);
                    break;
                case EVENT_CYCLONIC_WINDS:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        DoCast(target, SPELL_CYCLONIC_WINDS);
                    _events.Repeat(22200ms, 25500ms);   // DBM 12-18 Cyclone
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    Creature* Alaro() const
    {
        // the last argument asks for the living OR the dead one, never both: with false alone he never saw her healed and stayed out of the fight
        if (Creature* alaro = me->FindNearestCreature(ClassicHyjalMinderel::NPC_ALARO, 60.0f, true))
            return alaro;
        return me->FindNearestCreature(ClassicHyjalMinderel::NPC_ALARO, 60.0f, false);
    }

    void StartEvent()
    {
        _phase = 1;
        me->AddAura(SPELL_DEBILITATE, me);
        DoZoneInCombat();
        me->SummonCreature(ClassicHyjalMinderel::NPC_AELANDRA, me->GetFirstCollisionPosition(25.0f, float(M_PI) / 2.0f),
            TEMPSUMMON_CORPSE_TIMED_DESPAWN, 15s);
        me->SummonCreature(ClassicHyjalMinderel::NPC_SYLANDRIS, me->GetFirstCollisionPosition(25.0f, -float(M_PI) / 2.0f),
            TEMPSUMMON_CORPSE_TIMED_DESPAWN, 15s);
        _events.ScheduleEvent(EVENT_WAVE, 33800ms);     // DBM 12-18: the druids' first Debilitate at 35.8 s, they cast it 2 s after they come
        _events.ScheduleEvent(EVENT_CLAW, 63400ms);     // DBM 12-18: first bear at 63.4 s
        _events.ScheduleEvent(EVENT_CHECK_ALARO, 1s);
    }

    void StartPhaseTwo()
    {
        _phase = 2;
        me->RemoveAurasDueToSpell(SPELL_DEBILITATE);
        me->SetReactState(REACT_AGGRESSIVE);
        if (Creature* alaro = Alaro())
            alaro->AI()->DoAction(ClassicHyjalMinderel::ACTION_ALARO_FREED);
        _events.ScheduleEvent(EVENT_FAERIE_FIRE, 5s, 8s);
        _events.ScheduleEvent(EVENT_MOONFIRE, 10s, 14s);
        _events.ScheduleEvent(EVENT_ENFEEBLE, 20s, 25s);
        _events.ScheduleEvent(EVENT_CYCLONIC_WINDS, 15s, 18s);
        if (Unit* target = SelectTarget(SelectTargetMethod::MaxThreat, 0, 0.0f, true))
            AttackStart(target);
    }

    void SpawnWave()
    {
        ++_wave;
        float const angle = frand(0.0f, 2.0f * float(M_PI));
        std::vector<uint32> wave = { ClassicHyjalMinderel::NPC_SENTINEL, ClassicHyjalMinderel::NPC_SENTINEL, ClassicHyjalMinderel::NPC_TALON,
            ClassicHyjalMinderel::NPC_TALON };
        for (size_t i = 0; i < wave.size(); ++i)
            me->SummonCreature(wave[i], me->GetFirstCollisionPosition(30.0f, angle + 0.25f * float(i)), TEMPSUMMON_CORPSE_TIMED_DESPAWN, 15s);
    }

    EventMap _events;
    SummonList _summons;
    uint8 _phase = 0;
    uint32 _wave = 0;
};

// Ala'ro 250073: friendly to players (escortee faction, so the adds can hurt her), passive, no regeneration.
struct classic_npc_hyjal_alaro : public ScriptedAI
{
    enum
    {
        SPELL_CRYSTALLIZE = 1315286,
        EVENT_CRYSTALLIZE = 1
    };

    explicit classic_npc_hyjal_alaro(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _events.Reset();
        me->SetReactState(REACT_PASSIVE);
        me->SetRegenerateHealth(false);
        me->SetHealth(me->CountPctFromMaxHealth(30));       // DBM 12-18: 30% at the pull
    }

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        // stays where she is and keeps her health; Minderel resets her when his fight resets
    }

    void DoAction(int32 action) override
    {
        if (action == ClassicHyjalMinderel::ACTION_ALARO_RESET)
            Reset();
        else if (action == ClassicHyjalMinderel::ACTION_ALARO_FREED)
            _events.ScheduleEvent(EVENT_CRYSTALLIZE, 5s);
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (Creature* minderel = me->FindNearestCreature(ClassicHyjalMinderel::NPC_MINDEREL, 60.0f, true))
            minderel->AI()->DoAction(ClassicHyjalMinderel::ACTION_ALARO_DIED);
    }

    void UpdateAI(uint32 diff) override
    {
        _events.Update(diff);
        if (_events.ExecuteEvent() != EVENT_CRYSTALLIZE)
            return;

        Creature* minderel = me->FindNearestCreature(ClassicHyjalMinderel::NPC_MINDEREL, 60.0f, true);
        if (!minderel || !minderel->IsEngaged())
            return;
        // The spell's own target is its caster: cast at Minderel it stunned Ala'ro herself. So the aura (5 s stun, +25% fire damage taken) is
        // put on each of them.
        me->AddAura(SPELL_CRYSTALLIZE, minderel);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Ala'ro Crystallize: Elder Minderel stunned {}", minderel->HasAura(SPELL_CRYSTALLIZE));
        for (Creature* add : ClassicHyjalBestGuess::FindFightUnits(me, { ClassicHyjalMinderel::NPC_SENTINEL, ClassicHyjalMinderel::NPC_TALON,
            ClassicHyjalMinderel::NPC_CLAW }, 60.0f))
            if (add->IsAlive())
                me->AddAura(SPELL_CRYSTALLIZE, add);
        _events.Repeat(25s, 30s);
    }

private:
    EventMap _events;
};

// The two Huntresses of Minderel's event.
struct classic_npc_hyjal_minderel_huntress : public ScriptedAI
{
    enum
    {
        SPELL_GLAIVE              = 1288471,
        SPELL_LUCENT_BEAM         = 1300821,
        SPELL_LUNAR_RAGE          = 1306794,
        SPELL_STRENGTH_OF_THE_MOON = 1307848,

        EVENT_GLAIVE = 1,
        EVENT_LUCENT_BEAM,
        EVENT_STRENGTH
    };

    explicit classic_npc_hyjal_minderel_huntress(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_GLAIVE, 4s, 6s);
        _events.ScheduleEvent(EVENT_LUCENT_BEAM, 8s, 10s);
        _events.ScheduleEvent(EVENT_STRENGTH, 1s);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (!_lunarRage && me->HealthBelowPctDamaged(50, damage))
        {
            _lunarRage = true;
            DoCastSelf(SPELL_LUNAR_RAGE);
            // She stands still for its 15 s, the raid walks out of the 12 yd round her (video 7396-7411: the light stays in one place).
            // The client data allows her to move, so she ran after her tank with it.
            me->SetControlled(true, UNIT_STATE_ROOT);
            _rooted = true;
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);

        // The aura comes a moment after the cast, so she is let go only once it was there and has run out. Asked for too early she was
        // free again at once and ran after her tank with it. The 25 s are for a cast that never came to its aura.
        if (_rooted)
        {
            _rootedMs += diff;
            bool const raging = me->HasAura(SPELL_LUNAR_RAGE);
            _rageSeen = _rageSeen || raging;
            if ((_rageSeen && !raging) || _rootedMs > 25000)
            {
                _rooted = false;
                me->SetControlled(false, UNIT_STATE_ROOT);
            }
            // The end of a player's root (Frost Nova, Entangling Roots) clears the state too
            else if (!me->HasUnitState(UNIT_STATE_ROOT))
                me->SetControlled(true, UNIT_STATE_ROOT);
        }

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_GLAIVE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        DoCast(target, SPELL_GLAIVE);
                    _events.Repeat(8s, 10s);
                    break;
                case EVENT_LUCENT_BEAM:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        DoCast(target, SPELL_LUCENT_BEAM);
                    _events.Repeat(15s, 18s);
                    break;
                case EVENT_STRENGTH:
                {
                    uint32 const other = me->GetEntry() == ClassicHyjalMinderel::NPC_AELANDRA ? ClassicHyjalMinderel::NPC_SYLANDRIS
                        : ClassicHyjalMinderel::NPC_AELANDRA;
                    if (me->FindNearestCreature(other, 30.0f, true))
                        ClassicHyjalBestGuess::RefreshProximityAura(me, me, SPELL_STRENGTH_OF_THE_MOON);
                    _events.Repeat(1s);
                    break;
                }
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    EventMap _events;
    bool _lunarRage = false;
    bool _rooted = false;
    bool _rageSeen = false;
    uint32 _rootedMs = 0;
};

// Druid of the Talon of Minderel's event: drains Ala'ro (Debilitate 1307882, channelled), Faerie Fire 1289452 on players.
struct classic_npc_hyjal_minderel_talon : public ScriptedAI
{
    enum
    {
        SPELL_DEBILITATE  = 1307882,
        SPELL_FAERIE_FIRE = 1289452,
        EVENT_DEBILITATE  = 1,
        EVENT_FAERIE_FIRE
    };

    explicit classic_npc_hyjal_minderel_talon(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_DEBILITATE, 2s);
        _events.ScheduleEvent(EVENT_FAERIE_FIRE, 6s, 9s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_DEBILITATE:
                    if (Creature* alaro = me->FindNearestCreature(ClassicHyjalMinderel::NPC_ALARO, 60.0f, true))
                        DoCast(alaro, SPELL_DEBILITATE);
                    _events.Repeat(29900ms);            // DBM 12-18
                    break;
                case EVENT_FAERIE_FIRE:
                    DoCastVictim(SPELL_FAERIE_FIRE);
                    _events.Repeat(15s, 20s);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    EventMap _events;
};

// Debilitate 1307882 of the Druids of the Talon on Ala'ro. The core reads its 1500 base points as percent of a spell hit, 48 thousand every
// 3 s: two druids killed her in 6 s, and the cast cannot be kicked. DBM 12-18 saw all druids together take 44% of her health in long pulls
// (about 22 druids, 7 thousand each), which fits 1500 a tick. INFERRED from that.
class classic_spell_hyjal_debilitate_alaro : public AuraScript
{
    void CalcAmount(AuraEffect const* aurEff, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        amount = aurEff->GetSpellEffectInfo().BasePoints;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_hyjal_debilitate_alaro::CalcAmount, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
    }
};

// Anara Chillwind's Starfall (1286114, 5.5 s cast, a dummy in the client; DBM 12-18: every 18.2-19.5 s in her lunar half).
// Live: stars fall on players, lethal within 3 yd, so the raid moves out. BEST GUESS (RAID-GUESSES-1216.md): at the end of
// the cast three random players are picked and a star (1294728) lands where each one stood 1.5 s later; it hits players
// within 3 yd of that spot (the client spell has no radius).
class classic_spell_hyjal_anara_starfall : public SpellScript
{
    static constexpr uint32 SPELL_STARFALL_STAR = 1294728;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STARFALL_STAR });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        std::list<Player*> players;
        caster->GetPlayerListInGrid(players, 60.0f);
        players.remove_if([](Player const* player) { return !player->IsAlive() || player->IsGameMaster(); });
        Trinity::Containers::RandomResize(players, 3);
        for (Player const* player : players)
        {
            Position const spot = player->GetPosition();
            caster->m_Events.AddEventAtOffset([caster, spot]()
            {
                caster->CastSpell(spot, SPELL_STARFALL_STAR, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
            }, 1500ms);
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_hyjal_anara_starfall::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class classic_spell_hyjal_anara_starfall_star : public SpellScript
{
    void SelectTargets(std::list<WorldObject*>& targets)
    {
        targets.clear();
        WorldLocation const* dest = GetExplTargetDest();
        if (!dest)
            return;
        std::list<Player*> players;
        GetCaster()->GetPlayerListInGrid(players, 100.0f);
        for (Player* player : players)
            if (player->IsAlive() && player->GetExactDist(dest) <= 3.0f)
                targets.push_back(player);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_anara_starfall_star::SelectTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENEMY);
    }
};

// Kathris: Soul Rip 1269555 / 1286298 / 1286299 (5 s). Client text: "After 5 sec you are stunned for 2 sec and create a
// Fragmented Soul". When it runs out the player casts Fractured Soul 1269557 (stun on them, 15% health damage to players
// within 8 yd). The Fragmented Soul add is left out: its creature has no data yet. Each expiry still gives Kathris a stack of
// Soul Vigor 1270187 (+2% Shadow damage per ghost spawned, method.gg), since every expiry would have spawned one.
class classic_aura_hyjal_kathris_soul_rip : public AuraScript
{
    static constexpr uint32 SPELL_FRACTURED_SOUL = 1269557;
    static constexpr uint32 SPELL_SOUL_VIGOR = 1270187;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_FRACTURED_SOUL, SPELL_SOUL_VIGOR });
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;
        Unit* target = GetTarget();
        if (target->IsAlive())
            target->CastSpell(target, SPELL_FRACTURED_SOUL, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetOriginalCaster(GetCasterGUID()));
        if (Unit* kathris = GetCaster())
        {
            if (!kathris->IsAlive())
                return;
            if (Aura* vigor = kathris->GetAura(SPELL_SOUL_VIGOR))
                vigor->ModStackAmount(1);
            else
                kathris->AddAura(SPELL_SOUL_VIGOR, kathris);
        }
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_kathris_soul_rip::AfterRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Kathris: Tortured Mind 1289435 (curse on 7 players, 12 s; method.gg). Not decursed in time, the player is mind controlled:
// Cause Insanity 1289434 (client: charm, faster attacks and movement; endless in the client). Here it lasts 15 s (INFERRED) and
// ends at once if Kathris dies.
class classic_aura_hyjal_kathris_tortured_mind : public AuraScript
{
    static constexpr uint32 SPELL_CAUSE_INSANITY = 1289434;

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;
        Unit* kathris = GetCaster();
        Unit* target = GetTarget();
        if (!kathris || !kathris->IsAlive() || !kathris->IsInCombat() || !target->IsAlive())
            return;
        if (Aura* insanity = kathris->AddAura(SPELL_CAUSE_INSANITY, target))
        {
            insanity->SetMaxDuration(15000);
            insanity->SetDuration(15000);
        }
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tortured Mind ran out on {}: {}", target->GetName(),
            target->HasAura(SPELL_CAUSE_INSANITY) ? "mind controlled" : "NOT mind controlled");
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_kathris_tortured_mind::AfterRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Ancient of Decay's Mycosis 1258971 (method.gg): each dispel leaves a mushroom patch where the player stands, and walking into one
// adds a stack of Spore-Scarred 1258753 (+20% Nature damage taken, cannot be removed). Patch: area trigger 48181918, 4 yd, 60 s
// (INFERRED), cast by the Ancient so it goes with him (classic_at_hyjal_fight_ground).
class classic_aura_hyjal_decay_mycosis : public AuraScript
{
    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_ENEMY_SPELL)
            return;
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat() || !target)
            return;
        SpellInfo const* info = sSpellMgr->GetSpellInfo(1258772, caster->GetMap()->GetDifficultyID());   // the client's patch spell, for its look
        SpellCastVisual visual = { info ? info->GetSpellXSpellVisualId(caster) : 0, 0 };
        AreaTrigger::CreateAreaTrigger({ 48181918, true }, target->GetPosition(), 60000, caster, nullptr, visual, info);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Mycosis dispelled from {}: mushroom patch", target->GetName());
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_decay_mycosis::HandleRemove, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE, AURA_EFFECT_HANDLE_REAL);
    }
};

// Nythus the Dreambound 250078 (encounter 3348), per the method.gg guide:
// Emerald Lightning 1296416 (2 s cast) strikes the player furthest from him with the chain bolt 1270262
// (20 targets in the client). The rest of his fight is smart rows (world 2026_12_20_88).
class classic_spell_hyjal_nythus_emerald_lightning : public SpellScript
{
    void FilterTargets(std::list<WorldObject*>& targets)
    {
        Unit* caster = GetCaster();
        targets.remove_if([](WorldObject const* target) { return !target->IsPlayer(); });
        if (targets.size() > 1)
        {
            targets.sort(Trinity::ObjectDistanceOrderPred(caster, false));
            targets.resize(1);
        }
    }

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        if (Unit* target = GetHitUnit())
            GetCaster()->CastSpell(target, 1270262, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_nythus_emerald_lightning::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_hyjal_nythus_emerald_lightning::HandleHit, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Tracker Stillwind 250074 (encounter 3343). Sources: method.gg and warcrafttavern Forever guides (facts only), DBM-Vanilla
// 4e8e90068 timers, client 71427 spell data. Every guess is marked INFERRED here and in RAID-GUESSES-1216.md.
// - Weapon imbues alternate: Fiery Armaments 1294270 (procs Burning Blade 1294269) then Frosted Armaments 1294274 (procs Chilling
//   Blade 1294273). Each phase 46.15 s: half of DBM's 92.3 s Multi-Shot cycle (the guides say about 45 s). Fiery comes first,
//   because DBM's first Multi-Shot (a Fiery ability) comes 7.2-11.0 s after the pull.
// - Fiery: Multi-Shot 1288961 at a random player's spot, 7.2-11.0 s into the phase and 20.65 s after that (DBM).
// - Frosted: Pierce Armor 1288908 on the tank 13.85 s and 43.85 s into the phase (method.gg "1 minute, then 30 seconds" from the
//   pull); Freezing Arrow 1288850 at +5 s and +27 s (INFERRED) drops traps under 2 random players (method.gg; warcrafttavern says
//   3); Howling Wind 1285990 5 s after each Freezing Arrow (method.gg: "shortly after"; INFERRED).
// - Both: Serrated Barb 1287976 (hits up to 6 players by itself), 8-15 s first (method.gg), then every 15-20 s (INFERRED);
//   Biting Chill 1289375 on the whole raid for the fight (endless client aura, so the script takes it off at the end);
//   Enrage 1288972 at 15% health (warcrafttavern).
// - Howling Wind: when the cast ends, everyone is pushed one way for 5 s, then a few seconds later pushed hard from another way
//   for 2 s (method.gg). Players standing in an ice patch are not pushed (both guides). The live push is a movement force with
//   unknown strength; here it is a knockback pulse each second (soft 4 yd/s, hard 10 yd/s, INFERRED, lighter than "deadly").
// - Freezing Arrow trap: Freezing Trap 8387110 (our entry, invisible, visual aura 1288849) arms after 3 s (client text). The first
//   player who steps on an armed trap triggers Freezing Trap 1294353 (6 s stun + Frost damage) and an ice patch: area trigger
//   48181915 with Freezing Trap 1294444 (Frost damage every 2 s, 35% slow), 6 yd and 30 s (both INFERRED). An untouched trap goes
//   after 60 s (the client's area trigger time of 1288852).
struct classic_boss_hyjal_tracker_stillwind : public ScriptedAI
{
    enum
    {
        SPELL_MULTI_SHOT        = 1288961,
        SPELL_SERRATED_BARB     = 1287976,
        SPELL_PIERCE_ARMOR      = 1288908,
        SPELL_FREEZING_ARROW    = 1288850,
        SPELL_HOWLING_WIND      = 1285990,
        SPELL_FIERY_ARMAMENTS   = 1294270,
        SPELL_FROSTED_ARMAMENTS = 1294274,
        SPELL_BITING_CHILL      = 1289375,
        SPELL_ENRAGE            = 1288972,
        SPELL_ICE_PATCH         = 1294444,

        NPC_FREEZING_TRAP       = 8387110,

        EVENT_ARMAMENTS = 1,
        EVENT_MULTI_SHOT,
        EVENT_SERRATED_BARB,
        EVENT_PIERCE_ARMOR,
        EVENT_FREEZING_ARROW,
        EVENT_HOWLING_WIND,
        EVENT_WIND_SOFT,
        EVENT_WIND_HARD,
        EVENT_BITING_CHILL,

        TRAPS_PER_ARROW = 2
    };

    static constexpr Milliseconds PhaseLength = 46150ms;

    explicit classic_boss_hyjal_tracker_stillwind(Creature* creature) : ScriptedAI(creature), _summons(creature) { }

    void Reset() override
    {
        _events.Reset();
        CleanUp();
        _enraged = false;
        _frost = false;
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        _frost = true;          // the first swap below makes it Fiery
        SwapArmaments();
        _events.ScheduleEvent(EVENT_SERRATED_BARB, 8s, 15s);
        _events.ScheduleEvent(EVENT_BITING_CHILL, 1s);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        CleanUp();
        ScriptedAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* /*killer*/) override
    {
        _events.Reset();
        CleanUp();
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (!_enraged && me->HealthBelowPctDamaged(15, damage))
        {
            _enraged = true;
            DoCastSelf(SPELL_ENRAGE, true);
            TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind enrages at 15%");
        }
    }

    void OnSpellCast(SpellInfo const* spell) override
    {
        switch (spell->Id)
        {
            case SPELL_FREEZING_ARROW:
                PlaceTraps();
                break;
            case SPELL_HOWLING_WIND:
                _windAngle = frand(0.0f, 2.0f * float(M_PI));
                _windPulses = 5;
                _events.ScheduleEvent(EVENT_WIND_SOFT, 0ms);
                if (sCreatureTextMgr->TextExist(me->GetEntry(), 0))
                    Talk(0);   // "The winds call to me!" (world first video)
                TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind Howling Wind: soft push towards {:.2f}", _windAngle);
                break;
            default:
                break;
        }
    }

    // called by a Freezing Trap that a player set off
    void IcePatchAt(Position const& pos)
    {
        SpellInfo const* info = sSpellMgr->GetSpellInfo(SPELL_ICE_PATCH, me->GetMap()->GetDifficultyID());
        SpellCastVisual visual = { info ? info->GetSpellXSpellVisualId(me) : 0, 0 };
        AreaTrigger* patch = AreaTrigger::CreateAreaTrigger({ 48181915, true }, pos, 30000, me, nullptr, visual, info);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind ice patch at {:.1f} {:.1f} {:.1f}: {}", pos.GetPositionX(),
            pos.GetPositionY(), pos.GetPositionZ(), patch ? "created" : "NOT created");
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);

        // the wind keeps blowing while he casts
        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_WIND_SOFT:
                    Push(4.0f, 1.0f);
                    if (--_windPulses > 0)
                        _events.ScheduleEvent(EVENT_WIND_SOFT, 1s);
                    else
                    {
                        _windAngle = Position::NormalizeOrientation(_windAngle + frand(0.5f * float(M_PI), 1.5f * float(M_PI)));
                        _windPulses = 2;
                        _events.ScheduleEvent(EVENT_WIND_HARD, 2500ms);
                    }
                    break;
                case EVENT_WIND_HARD:
                    if (_windPulses == 2)
                        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind Howling Wind: hard push towards {:.2f}", _windAngle);
                    Push(10.0f, 3.0f);
                    if (--_windPulses > 0)
                        _events.ScheduleEvent(EVENT_WIND_HARD, 1s);
                    break;
                case EVENT_BITING_CHILL:
                    ForEachRaidPlayer([this](Player* player)
                    {
                        if (!player->HasAura(SPELL_BITING_CHILL, me->GetGUID()))
                            me->AddAura(SPELL_BITING_CHILL, player);
                    });
                    _events.Repeat(3s);
                    break;
                default:
                    _queued.push_back(eventId);
                    break;
            }
        }

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (!_queued.empty())
        {
            uint32 const eventId = _queued.front();
            _queued.erase(_queued.begin());
            switch (eventId)
            {
                case EVENT_ARMAMENTS:
                    SwapArmaments();
                    break;
                case EVENT_MULTI_SHOT:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 60.0f, true))
                    {
                        me->SetFacingToObject(target);
                        DoCast(target, SPELL_MULTI_SHOT);
                    }
                    break;
                case EVENT_SERRATED_BARB:
                    DoCastSelf(SPELL_SERRATED_BARB);
                    _events.ScheduleEvent(EVENT_SERRATED_BARB, 15s, 20s);
                    break;
                case EVENT_PIERCE_ARMOR:
                    DoCastVictim(SPELL_PIERCE_ARMOR);
                    break;
                case EVENT_FREEZING_ARROW:
                    DoCastSelf(SPELL_FREEZING_ARROW);
                    break;
                case EVENT_HOWLING_WIND:
                    DoCastSelf(SPELL_HOWLING_WIND);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    template <typename F>
    void ForEachRaidPlayer(F&& fn)
    {
        for (MapReference const& ref : me->GetMap()->GetPlayers())
            if (Player* player = ref.GetSource())
                if (player->IsAlive() && !player->IsGameMaster() && player->IsWithinDist(me, 120.0f))
                    fn(player);
    }

    void SwapArmaments()
    {
        _frost = !_frost;
        me->RemoveAurasDueToSpell(_frost ? SPELL_FIERY_ARMAMENTS : SPELL_FROSTED_ARMAMENTS);
        DoCastSelf(_frost ? SPELL_FROSTED_ARMAMENTS : SPELL_FIERY_ARMAMENTS, true);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind: {} Armaments", _frost ? "Frosted" : "Fiery");

        if (_frost)
        {
            _events.ScheduleEvent(EVENT_FREEZING_ARROW, 5s);
            _events.ScheduleEvent(EVENT_HOWLING_WIND, 10s);
            _events.ScheduleEvent(EVENT_PIERCE_ARMOR, 13850ms);
            _events.ScheduleEvent(EVENT_FREEZING_ARROW, 27s);
            _events.ScheduleEvent(EVENT_HOWLING_WIND, 32s);
            _events.ScheduleEvent(EVENT_PIERCE_ARMOR, 43850ms);
        }
        else
        {
            Milliseconds const first = randtime(7200ms, 11000ms);
            _events.ScheduleEvent(EVENT_MULTI_SHOT, first);
            _events.ScheduleEvent(EVENT_MULTI_SHOT, first + 20650ms);
        }
        _events.ScheduleEvent(EVENT_ARMAMENTS, PhaseLength);
    }

    void PlaceTraps()
    {
        std::list<Unit*> targets;
        SelectTargetList(targets, TRAPS_PER_ARROW, SelectTargetMethod::Random, 1, 60.0f, true);   // not the tank if others are near
        if (targets.size() < TRAPS_PER_ARROW)
            SelectTargetList(targets, TRAPS_PER_ARROW, SelectTargetMethod::Random, 0, 60.0f, true);
        for (Unit* target : targets)
            me->SummonCreature(NPC_FREEZING_TRAP, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, 60s);
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Tracker Stillwind Freezing Arrow: {} traps", uint32(targets.size()));
    }

    void Push(float speedXY, float speedZ)
    {
        float const dx = std::cos(_windAngle);
        float const dy = std::sin(_windAngle);
        ForEachRaidPlayer([&](Player* player)
        {
            if (player->HasAura(SPELL_ICE_PATCH))
                return;   // the ice holds them
            Position const from(player->GetPositionX() - dx, player->GetPositionY() - dy, player->GetPositionZ());
            player->KnockbackFrom(from, speedXY, speedZ);
        });
    }

    void CleanUp()
    {
        _summons.DespawnAll();
        _queued.clear();
        _windPulses = 0;
        me->RemoveAurasDueToSpell(SPELL_FIERY_ARMAMENTS);
        me->RemoveAurasDueToSpell(SPELL_FROSTED_ARMAMENTS);
        me->RemoveAllAreaTriggers();
        if (InstanceScript* instance = me->GetInstanceScript())
        {
            instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_BITING_CHILL);
            instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_ICE_PATCH);
        }
    }

    EventMap _events;
    SummonList _summons;
    std::vector<uint32> _queued;
    float _windAngle = 0.0f;
    uint32 _windPulses = 0;
    bool _enraged = false;
    bool _frost = false;
};

// Freezing Trap 8387110, left by Tracker Stillwind's Freezing Arrow: arms after 3 s, then the first player on it is frozen and
// an ice patch forms there (see classic_boss_hyjal_tracker_stillwind).
struct classic_npc_hyjal_freezing_trap : public ScriptedAI
{
    enum
    {
        SPELL_TRAP_VISUAL = 1288849,
        SPELL_FROZEN      = 1294353
    };

    // The client's 2000 is the damage itself, not a percentage: read as 2000% of the expected creature spell damage it hit for
    // 65000 to 70000. The fight's real percentages are far lower (Serrated Barb 1287976: 56.25, Burning Blade 1294269: 105.16).
    static constexpr int32 FrozenDamage = 2000;

    explicit classic_npc_hyjal_freezing_trap(Creature* creature) : ScriptedAI(creature)
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void IsSummonedBy(WorldObject* /*summoner*/) override
    {
        DoCastSelf(SPELL_TRAP_VISUAL, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_sprung)
            return;

        _armTimer += diff;
        _checkTimer += diff;
        if (_armTimer < 3000 || _checkTimer < 250)
            return;
        _checkTimer = 0;

        for (MapReference const& ref : me->GetMap()->GetPlayers())
        {
            Player* player = ref.GetSource();
            if (!player || !player->IsAlive() || player->IsGameMaster() || !player->IsWithinDist(me, 2.5f))
                continue;

            _sprung = true;
            CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
            args.AddSpellBP0(FrozenDamage);
            DoCastSelf(SPELL_FROZEN, args);   // once: it hits everyone around the trap, a second cast would hit them all again
            TC_LOG_INFO("server.raids", "[raids] Hyjal Summit Freezing Trap set off by {}: {}", player->GetName(),
                player->HasAura(SPELL_FROZEN) ? "frozen" : "NOT frozen");
            if (TempSummon* summon = me->ToTempSummon())
                if (Creature* boss = Object::ToCreature(summon->GetSummonerUnit()))
                    if (classic_boss_hyjal_tracker_stillwind* ai = CAST_AI(classic_boss_hyjal_tracker_stillwind, boss->AI()))
                        ai->IcePatchAt(me->GetPosition());
            me->DespawnOrUnsummon(1s);
            return;
        }
    }

private:
    uint32 _armTimer = 0;
    uint32 _checkTimer = 0;
    bool _sprung = false;
};

// Ground effects of Hyjal Summit fights (server-side area triggers): Rain of Arrows 1323240 (template 48181913, aura 1323243)
// and Shadow Vent 1289431 (template 48181914, aura 1289433, client duration endless). The script puts the aura on players who
// walk in and takes it off when they are in no other trigger of the same kind from the same caster (overlapping vents share
// one aura), and removes the trigger when its caster dies or leaves the fight. Server.log "[raids]" lines trace each step.
struct classic_at_hyjal_fight_ground : AreaTriggerAI
{
    using AreaTriggerAI::AreaTriggerAI;

    void OnCreate(Spell const* /*creatingSpell*/) override
    {
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit ground effect {} created by {} at {:.1f} {:.1f} {:.1f}", at->GetEntry(),
            at->GetCasterGuid().ToString(), at->GetPositionX(), at->GetPositionY(), at->GetPositionZ());
    }

    void OnUnitEnter(Unit* unit) override
    {
        uint32 const auraId = AuraId();
        Unit* caster = at->GetCaster();
        if (!auraId || !caster || !caster->IsAlive() || !unit->IsPlayer() || !unit->IsAlive())
            return;

        // Mycosis spreads from player to player, so the patches of one fight belong to several casters, and the stacks of the first one count on.
        // Asked for with the patch's own caster they were not found, and the cast below then put one more stack on somebody else, mostly the
        // tank: 20 stacks, and a Rotting Breath of 14380 instead of 2876.
        if (StacksAndStays())
        {
            if (Aura* aura = unit->GetAura(auraId))
                aura->ModStackAmount(1);
            else
                caster->AddAura(auraId, unit);
            TC_LOG_INFO("server.raids", "[raids] Hyjal Summit ground effect {}: {} entered, aura {} at {} stacks", at->GetEntry(), unit->GetName(),
                auraId, unit->GetAuraCount(auraId));
            return;
        }

        if (!unit->HasAura(auraId, caster->GetGUID()))
            caster->AddAura(auraId, unit);
        if (!unit->HasAura(auraId, caster->GetGUID()))
            caster->CastSpell(unit, auraId, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit ground effect {}: {} entered, aura {} {}", at->GetEntry(), unit->GetName(),
            auraId, unit->HasAura(auraId, caster->GetGUID()) ? "applied" : "NOT applied");
    }

    void OnUnitExit(Unit* unit, AreaTriggerExitReason /*reason*/) override
    {
        uint32 const auraId = AuraId();
        if (!auraId || StacksAndStays())
            return;

        // this trigger is already off the unit's list here
        for (AreaTrigger const* other : unit->GetInsideAreaTriggers())
            if (other != at && other->GetEntry() == at->GetEntry() && other->GetCasterGuid() == at->GetCasterGuid() && other->IsInWorld())
                return;

        unit->RemoveAurasDueToSpell(auraId, at->GetCasterGuid());
    }

    void OnUpdate(uint32 diff) override
    {
        _checkTimer += diff;
        if (_checkTimer < 250)
            return;
        _checkTimer = 0;

        Unit* caster = at->GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat())
        {
            TC_LOG_INFO("server.raids", "[raids] Hyjal Summit ground effect {} removed: caster {}", at->GetEntry(),
                !caster ? "gone" : !caster->IsAlive() ? "dead" : "out of the fight");
            at->Remove();
        }
    }

private:
    // a debuff each walk-in adds a stack of, kept after walking out (Spore-Scarred cannot be removed)
    bool StacksAndStays() const { return at->GetEntry() == 48181918; }

    uint32 AuraId() const
    {
        switch (at->GetEntry())
        {
            case 48181913: return 1323243; // Rain of Arrows
            case 48181914: return 1289433; // Shadow Vent
            case 48181915: return 1294444; // Freezing Trap ice patch (Tracker Stillwind)
            case 48181916: return 1313148; // Fel Fire (Vaelorian's Chaos Brand)
            case 48181917: return 1291383; // Arcane Bloom patch (Astraea)
            case 48181918: return 1258753; // Spore-Scarred mushroom patch (Ancient of Decay): stacks, stays on
            case 48181919: return 1270810; // Unstable Dream (strengthens the raid)
            default:       return 0;
        }
    }

    uint32 _checkTimer = 0;
};

// Anara Chillwind: Singularity 1293989, a black hole in the middle of her platform for 15 s (client duration). World first video
// (https://www.youtube.com/watch?v=x1_Rr0X6v10&t=5941): the raid runs off the platform while everybody on it carries the damage aura
// 1293991 (every 0.5 s). It is two area triggers, 42815 (the damage) and 42814 (the pull). INFERRED: 25 yd, the size of the stone
// platform, and the strength of the pull. A hidden marker stands in the middle so that the raid bots know where not to be.
struct classic_at_hyjal_anara_singularity : AreaTriggerAI
{
    static constexpr uint32 AREATRIGGER_DAMAGE = 48181921;
    static constexpr uint32 SPELL_SINGULARITY_DAMAGE = 1293991;
    static constexpr uint32 NPC_SINGULARITY_MARKER = 8387226;

    using AreaTriggerAI::AreaTriggerAI;

    bool IsDamage() const { return at->GetEntry() == AREATRIGGER_DAMAGE; }

    void OnCreate(Spell const* /*creatingSpell*/) override
    {
        if (IsDamage())
            if (Unit* caster = at->GetCaster())
                caster->SummonCreature(NPC_SINGULARITY_MARKER, at->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, 15s);
    }

    void OnUnitEnter(Unit* unit) override
    {
        Unit* caster = at->GetCaster();
        if (!caster || !caster->IsAlive() || !unit->IsPlayer() || !unit->IsAlive())
            return;
        if (IsDamage())
            caster->CastSpell(unit, SPELL_SINGULARITY_DAMAGE, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        else
            unit->ApplyMovementForce(at->GetGUID(), at->GetPosition(), 2.5f, MovementForceType::Gravity);
    }

    void OnUnitExit(Unit* unit, AreaTriggerExitReason /*reason*/) override
    {
        if (IsDamage())
            unit->RemoveAurasDueToSpell(SPELL_SINGULARITY_DAMAGE, at->GetCasterGuid());
        else
            unit->RemoveMovementForce(at->GetGUID());
    }

    void OnUpdate(uint32 /*diff*/) override
    {
        Unit* caster = at->GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat())
            at->Remove();
    }
};

// Old Gloomlurker: Beseech the Mists. He casts 1315307, which sends 1271853 to a random spot; that one summons a Mist-Forgotten Horror.
// The script brings it instead of the core, so that it joins the fight at once and goes when the fight ends. The core summons in the launch
// phase: with a hook on the hit there were two Horrors.
class classic_spell_hyjal_gloomlurker_beseech_the_mists : public SpellScript
{
    static constexpr uint32 NPC_MIST_FORGOTTEN_HORROR = 257495;

    void HandleSummon(SpellEffIndex effIndex)
    {
        PreventHitDefaultEffect(effIndex);
        Unit* caster = GetCaster();
        WorldLocation const* dest = GetHitDest();
        if (!caster || !caster->IsInCombat())
            return;
        if (Creature* horror = caster->SummonCreature(NPC_MIST_FORGOTTEN_HORROR, dest ? dest->GetPosition() : caster->GetPosition(), TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 5s))
            if (horror->IsAIEnabled())
                horror->AI()->DoZoneInCombat();
    }

    void Register() override
    {
        OnEffectLaunch += SpellEffectFn(classic_spell_hyjal_gloomlurker_beseech_the_mists::HandleSummon, EFFECT_0, SPELL_EFFECT_SUMMON);
    }
};

// Nythus the Dreambound (250078). Order and times are measured in the world first kill (before the 10 Dec health cut,
// https://www.youtube.com/watch?v=x1_Rr0X6v10&t=12977, pull to kill 278 s): Emerald Lightning 9 s after the pull and then about
// every 15 s, Breath of Decay at 13 s and then about every 17.5 s, Crushing Brambles on the raid at 31 s and then every 52 s,
// Unstable Dream at 51.6 s (once), and Dreamless Waking when Unstable Dream runs out.
//
// Crushing Brambles (1270998) picks up to five players (client data); each gets the brambles 1271000 (root, nature damage).
class classic_spell_hyjal_nythus_brambles : public SpellScript
{
    static constexpr uint32 SPELL_CRUSHING_BRAMBLES = 1271000;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_CRUSHING_BRAMBLES });
    }

    // INFERRED: the player he is on is left out. In the five casts of the kill (25 players) it was never the tank holding him, while the
    // second tank was held three times.
    void SelectTargets(std::list<WorldObject*>& targets)
    {
        if (targets.size() > 1)
            targets.remove(GetCaster()->GetVictim());
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        GetCaster()->CastSpell(GetHitUnit(), SPELL_CRUSHING_BRAMBLES, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_nythus_brambles::SelectTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_hyjal_nythus_brambles::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Crushing Bramble (257210): holds one player. 3.5 s after it grows it casts Crushing Embrace (1331365, 20 s), which kills that
// player (video: 18.8 s left on the cast 4.5 s after the brambles). Killing it frees them. It goes away with the brambles, and
// when Nythus is dead or out of the fight.
struct classic_npc_hyjal_crushing_bramble : public ScriptedAI
{
    enum
    {
        SPELL_CRUSHING_BRAMBLES = 1271000,
        SPELL_CRUSHING_EMBRACE  = 1331365
    };

    explicit classic_npc_hyjal_crushing_bramble(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetCanMelee(false);
        me->SetControlled(true, UNIT_STATE_ROOT);
        ScriptedAI::InitializeAI();
    }

    void SetGUID(ObjectGuid const& guid, int32 /*id*/) override
    {
        _prisoner = guid;
        // in combat from the start, so the raid (and bots) see it as an enemy to kill
        if (Unit* prisoner = ObjectAccessor::GetUnit(*me, guid))
        {
            me->EngageWithTarget(prisoner);
            me->Attack(prisoner, false);   // no melee; only so it has a target: raid bots leave out an enemy without one
            TC_LOG_INFO("server.raids", "[raids] Hyjal Summit: a Crushing Bramble holds {}", prisoner->GetName());
        }
    }

    ObjectGuid GetGUID(int32 /*id*/) const override
    {
        return _prisoner;
    }

    void JustDied(Unit* /*killer*/) override
    {
        TC_LOG_INFO("server.raids", "[raids] Hyjal Summit: a Crushing Bramble was killed");
        FreePrisoner();
    }

    void UpdateAI(uint32 diff) override
    {
        Unit const* summoner = me->ToTempSummon() ? me->ToTempSummon()->GetSummonerUnit() : nullptr;
        if (!summoner || !summoner->IsAlive() || !summoner->IsInCombat())
        {
            FreePrisoner();
            me->DespawnOrUnsummon();
            return;
        }

        if (_embraceTimer == 0)
            return;
        if (_embraceTimer > diff)
        {
            _embraceTimer -= diff;
            return;
        }
        _embraceTimer = 0;
        me->CastSpell(me, SPELL_CRUSHING_EMBRACE);
    }

private:
    void FreePrisoner()
    {
        if (Unit* prisoner = ObjectAccessor::GetUnit(*me, _prisoner))
            prisoner->RemoveAurasDueToSpell(SPELL_CRUSHING_BRAMBLES);
    }

    ObjectGuid _prisoner;
    uint32 _embraceTimer = 3500;
};

// Crushing Brambles (1271000) on a player. As with the Silken Tomb above, the linked summon uses SummonProperties 64, which our
// client data has no row for, so Nythus summons the bramble.
class classic_aura_hyjal_nythus_brambles : public AuraScript
{
    static constexpr uint32 NPC_CRUSHING_BRAMBLE = 257210;

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster)
            return;

        if (TempSummon* bramble = caster->SummonCreature(NPC_CRUSHING_BRAMBLE, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, Milliseconds(std::max(GetDuration(), 1000))))
        {
            _bramble = bramble->GetGUID();
            if (bramble->AI())
                bramble->AI()->SetGUID(target->GetGUID(), 0);
        }
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        if (Creature* bramble = ObjectAccessor::GetCreature(*GetTarget(), _bramble))
            if (bramble->IsAlive())
                bramble->DespawnOrUnsummon();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_aura_hyjal_nythus_brambles::HandleApply, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_nythus_brambles::HandleRemove, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
    }

    ObjectGuid _bramble;
};

// Crushing Embrace (1331365): the client data names every enemy in range as a target. Only the held player may die.
class classic_spell_hyjal_nythus_embrace : public SpellScript
{
    void SelectTargets(std::list<WorldObject*>& targets)
    {
        Creature* bramble = GetCaster()->ToCreature();
        ObjectGuid const prisoner = bramble && bramble->AI() ? bramble->AI()->GetGUID(0) : ObjectGuid::Empty;
        targets.remove_if([prisoner](WorldObject const* target) { return target->GetGUID() != prisoner; });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_nythus_embrace::SelectTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
    }
};

// Unstable Dream (1270643): for 30 s Nythus takes his dragon form (client: 270696) and stands in a field that strengthens the raid
// (area trigger 40741 -> aura 1270810). When it runs out he falls into Dreamless Waking (1270648: 10 s stunned, double damage
// taken); in the video his cast breaks off at that moment.
class classic_aura_hyjal_nythus_unstable_dream : public AuraScript
{
    static constexpr uint32 SPELL_DREAMLESS_WAKING = 1270648;
    static constexpr uint8 SAY_UNBOUND = 0;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_DREAMLESS_WAKING });
    }

    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Creature* nythus = GetTarget()->ToCreature())
            if (nythus->AI())
                nythus->AI()->Talk(SAY_UNBOUND);
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* nythus = GetTarget();
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE || !nythus->IsAlive())
            return;
        nythus->InterruptNonMeleeSpells(false);
        nythus->CastSpell(nythus, SPELL_DREAMLESS_WAKING, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_aura_hyjal_nythus_unstable_dream::AfterApply, EFFECT_4, SPELL_AURA_TRANSFORM, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_nythus_unstable_dream::AfterRemove, EFFECT_4, SPELL_AURA_TRANSFORM, AURA_EFFECT_HANDLE_REAL);
    }
};

// Astraea's Prismatic Aegis (Time-Lost Battalion): 1291148 is a one hour channel that puts up the shield 1291149 and sends out
// 1291150 every 2 s. The raid has to break the shield, and the channel ends with it (video of the live fight: broken after 7 s
// and 13 s). The shield's client amount is the plain number (aura text in the video "Absorbs 87963 damage" with 100000 in the data
// of that build, 60000 since the live hotfix of 17 Dec): the creature scaling turned it into a shield nobody could break.
class classic_aura_hyjal_astraea_prismatic_aegis : public AuraScript
{
    static constexpr uint32 SPELL_AEGIS_CHANNEL = 1291148;
    static constexpr uint32 SPELL_AEGIS_INTERRUPT_IMMUNITY = 1294942;

    void CalcAmount(AuraEffect const* aurEff, SpellEffectValue& amount, bool& canBeRecalculated)
    {
        amount = aurEff->GetSpellEffectInfo().BasePoints;
        canBeRecalculated = false;
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* astraea = GetTarget();
        astraea->RemoveAurasDueToSpell(SPELL_AEGIS_INTERRUPT_IMMUNITY);
        astraea->InterruptNonMeleeSpells(true, SPELL_AEGIS_CHANNEL);
        astraea->RemoveAurasDueToSpell(SPELL_AEGIS_CHANNEL);
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_aura_hyjal_astraea_prismatic_aegis::CalcAmount, EFFECT_0, SPELL_AURA_SCHOOL_ABSORB);
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_hyjal_astraea_prismatic_aegis::AfterRemove, EFFECT_0, SPELL_AURA_SCHOOL_ABSORB, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1291150, the pulse of the Aegis, is a dummy on the raid in the client; the missile's explosion is 1291152 (arcane, 6 yd).
// INFERRED: one missile per pulse, at a random player (in the video some of the raid lose 10 to 30 percent over 13 s).
class classic_spell_hyjal_astraea_prismatic_missile : public SpellScript
{
    static constexpr uint32 SPELL_MISSILE_EXPLOSION = 1291152;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_MISSILE_EXPLOSION });
    }

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        targets.remove_if([](WorldObject const* target) { return !target->IsPlayer(); });
        Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        GetCaster()->CastSpell(GetHitUnit()->GetPosition(), SPELL_MISSILE_EXPLOSION, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_astraea_prismatic_missile::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_hyjal_astraea_prismatic_missile::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Tracker Stillwind (250074): Howling Wind (1285990, 3 s cast) is a dummy in the client. In the world first kill about four
// whirlwinds stand on the ground at its end and the raid walks around them; 1286358 is their 10 s area trigger (41972). INFERRED:
// where they appear (5 to 12 yd from random players, never on top of one), their 4 yd radius, and what they do: no source names
// the damage, so the client's Howling Gust 1310514 (frost damage, 80% slow for 6 s) hits a player who touches one.
class classic_spell_hyjal_stillwind_howling_wind : public SpellScript
{
    static constexpr uint32 SPELL_WHIRLWIND = 1286358;
    static constexpr uint32 AREATRIGGER_WHIRLWIND = 41972;
    static constexpr std::size_t WHIRLWINDS = 4;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_WHIRLWIND });
    }

    void HandleAfterCast()
    {
        Unit* caster = GetCaster();
        SpellInfo const* whirlwind = sSpellMgr->GetSpellInfo(SPELL_WHIRLWIND, GetCastDifficulty());
        if (!whirlwind)
            return;

        std::list<Player*> players;
        caster->GetPlayerListInGrid(players, 60.0f);
        players.remove_if([](Player const* player) { return !player->IsAlive() || player->IsGameMaster(); });
        Trinity::Containers::RandomResize(players, WHIRLWINDS);
        for (Player* player : players)
        {
            Position const spot = player->GetNearPosition(frand(5.0f, 12.0f), frand(0.0f, float(2 * M_PI)));
            AreaTrigger::CreateAreaTrigger({ .Id = AREATRIGGER_WHIRLWIND, .IsCustom = false }, spot, whirlwind->GetMaxDuration(), caster, nullptr,
                { whirlwind->GetSpellXSpellVisualId(caster), 0 }, whirlwind);
        }
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_hyjal_stillwind_howling_wind::HandleAfterCast);
    }
};

struct classic_at_hyjal_howling_wind : AreaTriggerAI
{
    using AreaTriggerAI::AreaTriggerAI;

    void OnUnitEnter(Unit* unit) override
    {
        Unit* caster = at->GetCaster();
        if (caster && caster->IsAlive() && unit->IsPlayer() && unit->IsAlive())
            caster->CastSpell(unit, SPELL_HOWLING_GUST, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
    }

    void OnUpdate(uint32 /*diff*/) override
    {
        Unit const* caster = at->GetCaster();
        if (!caster || !caster->IsAlive() || !caster->IsInCombat())
            at->Remove();
    }

private:
    static constexpr uint32 SPELL_HOWLING_GUST = 1310514;
};

// Howling Gust splashes 8 yd. From Stillwind's whirlwinds it hits only the player who touched one, not those next to them.
class classic_spell_hyjal_stillwind_gust : public SpellScript
{
    static constexpr uint32 NPC_TRACKER_STILLWIND = 250074;

    void SelectTargets(std::list<WorldObject*>& targets)
    {
        if (GetCaster()->GetEntry() != NPC_TRACKER_STILLWIND)
            return;
        Unit const* touched = GetExplTargetUnit();
        targets.remove_if([touched](WorldObject const* target) { return target != touched; });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_hyjal_stillwind_gust::SelectTargets, EFFECT_ALL, TARGET_UNIT_DEST_AREA_ENEMY);
    }
};

// Raid ways in (server-side triggers 48181900, 48181904, 48181905): the trigger's own teleport action does the move. This only writes
// one Server.log line per player entering, with the result of the same map entry check the teleport runs, so a realm whose players
// "walk into the portal and nothing happens" shows whether the trigger fired and why the transfer was refused.
struct classic_at_raid_way_in : AreaTriggerAI
{
    using AreaTriggerAI::AreaTriggerAI;

    void OnUnitEnter(Unit* unit) override
    {
        Player* player = unit->ToPlayer();
        if (!player)
            return;

        uint32 targetMap = at->GetEntry() == 48181904 ? 2981 : 3052;
        TransferAbortParams denied = Map::PlayerCannotEnter(targetMap, player);
        Group const* group = player->GetGroup();
        TC_LOG_INFO("server.raids", "[raids] way in {} (map {}): {} level {} entered at {:.1f} {:.1f} {:.1f}, gm {}, group {} raid {} members {}, entry check {} (arg {}, condition {})",
            at->GetEntry(), targetMap, player->GetName(), player->GetLevel(), player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(),
            player->IsGameMaster() ? 1 : 0, group ? 1 : 0, group && group->isRaidGroup() ? 1 : 0, group ? group->GetMembersCount() : 0,
            uint32(denied.Reason), uint32(denied.Arg), denied.MapDifficultyXConditionId);
    }
};

// The way back from the Wild King's room, see 2027_02_08_11_world_forever_hyjal_summit_wild_king_way_back.sql. INFERRED, no source shows one.
struct classic_go_hyjal_wild_king_way_back : public GameObjectAI
{
    classic_go_hyjal_wild_king_way_back(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override
    {
        if (!player->IsInCombat())
            player->NearTeleportTo(-5053.0f, 4883.0f, 1087.0f, 3.9f);   // at the lower Jereman, who takes the quest
        return true;
    }
};

void AddSC_classic_instance_forever_raids()
{
    RegisterGameObjectAI(classic_go_hyjal_wild_king_way_back);
    new classic_instance_hyjal_summit();
    new classic_instance_barrow_deeps();
    RegisterSpellScript(classic_spell_ancient_of_decay_putrefaction);
    RegisterSpellScript(classic_aura_ancient_of_decay_putrefaction_channel);
    RegisterSpellScript(classic_spell_chillhowl_stalagmite_upheaval);
    RegisterSpellScript(classic_aura_chillhowl_stalagmite_upheaval_mark);
    RegisterSpellScript(classic_spell_barrow_umbrinoth_infernal_slash);
    RegisterSpellScript(classic_aura_barrow_umbrinoth_mark_of_doom);
    RegisterSpellScript(classic_aura_barrow_sayaad_out_with_a_bang);
    RegisterCreatureAI(classic_boss_khalith_dreadspinner);
    RegisterSpellScript(classic_aura_khalith_coiled_gallows_web);
    RegisterCreatureAI(classic_boss_hyjal_council_of_thorns);
    RegisterCreatureAI(classic_boss_hyjal_sylvestris_stormwraith);
    RegisterCreatureAI(classic_boss_hyjal_wild_king);
    RegisterCreatureAI(classic_npc_hyjal_wild_spirit);
    RegisterCreatureAI(classic_npc_hyjal_silken_tomb_web);
    RegisterSpellScript(classic_aura_hyjal_silken_tomb);
    RegisterSpellScript(classic_aura_hyjal_assimilation);
    RegisterCreatureAI(classic_boss_hyjal_time_lost_battalion);
    RegisterCreatureAI(classic_boss_hyjal_gharalis);
    RegisterCreatureAI(classic_npc_hyjal_kathris_spirit);
    RegisterSpellScript(classic_aura_hyjal_bandalar_thorns);
    RegisterSpellScript(classic_aura_hyjal_bandalar_force_of_nature);
    RegisterCreatureAI(classic_boss_hyjal_elder_minderel);
    RegisterCreatureAI(classic_npc_hyjal_alaro);
    RegisterCreatureAI(classic_npc_hyjal_minderel_huntress);
    RegisterCreatureAI(classic_npc_hyjal_minderel_talon);
    RegisterSpellScript(classic_spell_hyjal_debilitate_alaro);
    RegisterSpellScript(classic_spell_hyjal_anara_starfall);
    RegisterSpellScript(classic_spell_hyjal_anara_starfall_star);
    RegisterCreatureAI(classic_npc_hyjal_basaltus_boulder);
    RegisterSpellScript(classic_spell_hyjal_basaltus_boulder_toss);
    RegisterSpellScript(classic_aura_hyjal_vaelorian_chaos_brand);
    RegisterSpellScript(classic_aura_hyjal_astraea_arcane_bloom);
    RegisterSpellScript(classic_aura_hyjal_kathris_soul_rip);
    RegisterCreatureAI(classic_boss_hyjal_tracker_stillwind);
    RegisterSpellScript(classic_aura_hyjal_decay_mycosis);
    RegisterSpellScript(classic_aura_hyjal_kathris_tortured_mind);
    RegisterSpellScript(classic_spell_hyjal_nythus_emerald_lightning);
    RegisterCreatureAI(classic_npc_hyjal_freezing_trap);
    RegisterAreaTriggerAI(classic_at_hyjal_fight_ground);
    RegisterAreaTriggerAI(classic_at_hyjal_anara_singularity);
    RegisterSpellScript(classic_spell_hyjal_gloomlurker_beseech_the_mists);
    RegisterSpellScript(classic_spell_hyjal_wild_king_chain_lightning);
    RegisterSpellScript(classic_spell_hyjal_nythus_brambles);
    RegisterCreatureAI(classic_npc_hyjal_crushing_bramble);
    RegisterSpellScript(classic_aura_hyjal_nythus_brambles);
    RegisterSpellScript(classic_spell_hyjal_nythus_embrace);
    RegisterSpellScript(classic_aura_hyjal_nythus_unstable_dream);
    RegisterSpellScript(classic_aura_hyjal_astraea_prismatic_aegis);
    RegisterSpellScript(classic_spell_hyjal_astraea_prismatic_missile);
    RegisterSpellScript(classic_spell_hyjal_stillwind_howling_wind);
    RegisterAreaTriggerAI(classic_at_hyjal_howling_wind);
    RegisterSpellScript(classic_spell_hyjal_stillwind_gust);
    RegisterAreaTriggerAI(classic_at_raid_way_in);
}
