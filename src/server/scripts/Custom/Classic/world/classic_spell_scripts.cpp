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

// Classic 1.60 class spell scripts.

#include "ScriptMgr.h"
#include "AreaTrigger.h"
#include "CellImpl.h"
#include "ClassicEngineering.h"
#include "ClassicLegacyPerks.h"
#include "ClassicVanillaAoe.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "ConditionMgr.h"
#include "Containers.h"
#include "DatabaseEnv.h"
#include "DB2Stores.h"
#include "Formulas.h"
#include "GameEventMgr.h"
#include "GameObject.h"
#include "GameTime.h"
#include "GridNotifiersImpl.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include <unordered_set>
#include "Map.h"
#include "MapManager.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "QuestDef.h"
#include "RestMgr.h"
#include "Random.h"
#include "ScriptedCreature.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include "ThreatManager.h"
#include "Unit.h"
#include "World.h"
#include "WorldSession.h"
#include <any>
#include <mutex>
#include <unordered_map>

/*######
## classic_spell_ground_area_damage
######*/

// Classic 1.60 ground spells (official client data): the spell creates an area trigger (effect 1) and puts a periodic dummy aura
// on the caster (effect 2); on every tick the live server casts the rank's own tick spell at the area. The ticks are hits of their own:
// each target rolls hit, critical strike and resist, and the tick spells carry the class flags the talents name, the spell power share
// and the damage per level (wowsims/forever, MIT, sim/mage/blizzard.go, flamestrike.go, sim/warlock/rain_of_fire.go, sim/druid/hurricane.go,
// sim/hunter/volley.go; docs/evidence EV-0028, EV-0029: 6.6% of Blizzard ticks crit; EV-0197: Flamestrike's tick crits count for
// Combustion). Before, the server dealt a fixed vanilla damage here that never missed, never crit and gave no proc. Flamestrike's tick
// spells may start procs (SPELL_ATTR3_NOT_A_PROC); the others may not, and the client data says so itself.
class classic_spell_ground_area_damage : public AuraScript
{
    static uint32 GetTickSpell(uint32 spellId)
    {
        switch (spellId)
        {
            // Blizzard
            case 10:    return 1279976;
            case 6141:  return 1279977;
            case 8427:  return 1279978;
            case 10185: return 1279979;
            case 10186: return 1279980;
            case 10187: return 1279949;
            // Flamestrike's burning ground
            case 2120:  return 1279983;
            case 2121:  return 1279985;
            case 8422:  return 1279987;
            case 8423:  return 1279988;
            case 10215: return 1279989;
            case 10216: return 1279990;
            // Rain of Fire
            case 5740:  return 1282380;
            case 6219:  return 1282383;
            case 11677: return 1282384;
            case 11678: return 1282385;
            case 19474: return 1282381; // the Doomguard's
            // Volley
            case 1510:  return 1279721;
            case 14294: return 1279719;
            case 14295: return 1279715;
            // Hurricane
            case 16914: return 1278965;
            case 17401: return 1278968;
            case 17402: return 1278759;
            default:    return 0;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ GetTickSpell(spellInfo->Id) });
    }

    void HandleTick(AuraEffect const* aurEff)
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        // the last tick may come in the same update that ends the area, so its place is kept; a new cast moves the ticks to the new area
        AreaTrigger const* area = nullptr;
        for (AreaTrigger const* areaTrigger : caster->GetAreaTriggers(GetId()))
            if (!area || areaTrigger->GetTimeSinceCreated() < area->GetTimeSinceCreated())
                area = areaTrigger;
        if (area)
            _center = GroundArea{ .Center = area->GetPosition(), .MapId = area->GetMapId(), .InstanceId = area->GetInstanceId() };
        // Flamestrike's aura stays on a mage who leaves the map, the burning ground does not come along
        if (!_center || _center->MapId != caster->GetMapId() || _center->InstanceId != caster->GetInstanceId())
            return;

        caster->CastSpell(_center->Center, GetTickSpell(GetId()), CastSpellExtraArgs(aurEff));
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        // channels (Blizzard, Rain of Fire, Volley, Hurricane): the ground effect ends with the channel
        if (GetSpellInfo()->IsChanneled())
            if (Unit* caster = GetCaster())
                caster->RemoveAreaTrigger(GetSpellInfo()->Id);
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_ground_area_damage::HandleTick, EFFECT_2, SPELL_AURA_PERIODIC_DUMMY);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_ground_area_damage::HandleRemove, EFFECT_2, SPELL_AURA_PERIODIC_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }

    struct GroundArea
    {
        Position Center;
        uint32 MapId;
        uint32 InstanceId;
    };

    Optional<GroundArea> _center;
};

// 1279983, 1279985, 1279987-1279990 - Flamestrike (burning ground tick)
// Flamestrike is no channel: the mage can walk behind a wall while the ground still burns. SpellMgr lets these spells ignore line of sight, or
// the cast would fail there; that also skips the check per target, so it is made here, from the middle of the area as for any ground spell.
class classic_spell_mage_flamestrike_ground : public SpellScript
{
    void FilterTargets(std::list<WorldObject*>& targets) const
    {
        WorldLocation const* center = GetExplTargetDest();
        if (!center)
            return;

        targets.remove_if([center](WorldObject const* target)
        {
            return !target->IsWithinLOS(center->GetPositionX(), center->GetPositionY(), center->GetPositionZ(), LINEOFSIGHT_ALL_CHECKS, VMAP::ModelIgnoreFlags::M2);
        });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_mage_flamestrike_ground::FilterTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENEMY);
    }
};

// 1279721, 1279719, 1279715 - Volley (one wave): the wave adds 3% of the hunter's ranged attack power, the share the cast's own first
// effect states (client data of 1510, 14294, 14295, EffectBonusCoefficient 0.03); the tick spell has no share of its own. Hunter's Mark on
// the target counts (wowsims/forever, MIT, sim/hunter/volley.go).
class classic_spell_hun_volley_wave : public SpellScript
{
    static constexpr float ATTACK_POWER_SHARE = 0.03f;

    void HandleCalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* victim, int32& /*damage*/, int32& flatMod, float& /*pctMod*/)
    {
        float const attackPower = GetCaster()->GetTotalAttackPowerValue(RANGED_ATTACK)
            + float(victim->GetTotalAuraModifier(SPELL_AURA_RANGED_ATTACK_POWER_ATTACKER_BONUS));
        flatMod += int32(attackPower * ATTACK_POWER_SHARE);
    }

    void Register() override
    {
        CalcDamage += SpellCalcDamageFn(classic_spell_hun_volley_wave::HandleCalcDamage);
    }
};

// 6785, 6787, 9866, 9867 - Ravage; 9005, 9823, 9827 - Pounce
// Blizzard hotfix 6 November 2026: "Night Elf: Shadowmelded Druids no longer have access to Ravage and Pounce." Shadowmeld (20580)
// is a stealth aura, so a druid in Cat Form could open with them from it instead of from Prowl. Live now lists Shadowmeld as an
// aura the caster must not have (SpellAuraRestrictions.ExcludeCasterAuraSpell 20580, seen in the live spell data of wowsims/forever,
// MIT); our client data does not have that yet, so the server checks it.
class classic_spell_dru_not_from_shadowmeld : public SpellScript
{
    static constexpr uint32 SPELL_SHADOWMELD = 20580;

    SpellCastResult CheckCast()
    {
        if (GetCaster()->HasAura(SPELL_SHADOWMELD))
            return SPELL_FAILED_CASTER_AURASTATE;
        return SPELL_CAST_OK;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_dru_not_from_shadowmeld::CheckCast);
    }
};

// Classic 1.60 (WoW Forever), Shen'dar Highlands cave, quest 94489 (official beta sniff 70205): clicking an injured druid makes the
// player cast 1276047 (dummy) on it. Credit "Injured Druids healed" (257964) and the druid's own hidden objective (its entry).
enum ClassicHealInjuredDruid
{
    NPC_INJURED_DRUIDS_HEALED_CREDIT = 257964
};

class classic_spell_heal_injured_druid : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Creature* druid = GetHitCreature();
        if (!player || !druid)
            return;

        player->KilledMonsterCredit(NPC_INJURED_DRUIDS_HEALED_CREDIT);
        player->KilledMonsterCredit(druid->GetEntry());
        druid->SetStandState(UNIT_STAND_STATE_STAND);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_heal_injured_druid::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Classic 1.60 (WoW Forever) profession books: Mining for Dummies (247840, 1245608), Wild Harvest (247841, 1245609), Pelt Collecting for
// Beginners (247846, 1245610). "Increases your <profession> skill by $m1. Cannot raise <profession> skill over $m2. You will learn
// <profession> if it is not already trained and you do not already know two other professions." Both effects are dummies.
class classic_spell_profession_book : public SpellScript
{
    struct BookProfession
    {
        uint32 SpellId;
        uint32 SkillId;
        uint32 ApprenticeSpell;
    };

    static BookProfession const* GetProfession(uint32 spellId)
    {
        static BookProfession const books[] =
        {
            { 1245608, SKILL_MINING,    2575 },     // Mining (Apprentice)
            { 1245609, SKILL_HERBALISM, 2366 },     // Herb Gathering (Apprentice)
            { 1245610, SKILL_SKINNING,  8613 },     // Skinning (Apprentice)
        };
        for (BookProfession const& book : books)
            if (book.SpellId == spellId)
                return &book;
        return nullptr;
    }

    uint32 GetCap() const
    {
        return uint32(std::max<int32>(GetSpellInfo()->GetEffect(EFFECT_1).CalcValue(), 1));
    }

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        BookProfession const* book = GetProfession(GetSpellInfo()->Id);
        if (!player || !book)
            return SPELL_FAILED_DONT_REPORT;

        if (player->HasSkill(book->SkillId))
            return player->GetPureSkillValue(book->SkillId) < GetCap() ? SPELL_CAST_OK : SPELL_FAILED_CANT_DO_THAT_RIGHT_NOW;

        return player->GetFreePrimaryProfessionPoints() > 0 ? SPELL_CAST_OK : SPELL_FAILED_CANT_DO_THAT_RIGHT_NOW;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        BookProfession const* book = GetProfession(GetSpellInfo()->Id);
        if (!player || !book)
            return;

        if (!player->HasSkill(book->SkillId))
            player->LearnSpell(book->ApprenticeSpell, false);
        if (!player->HasSkill(book->SkillId))
            return;

        uint16 const current = player->GetPureSkillValue(book->SkillId);
        uint16 const target = uint16(std::min<uint32>(current + uint32(GetEffectValue()), GetCap()));
        if (target > current)
            player->SetSkill(book->SkillId, player->GetSkillStep(book->SkillId), target, player->GetPureMaxSkillValue(book->SkillId));
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_profession_book::CheckCast);
        OnEffectHitTarget += SpellEffectFn(classic_spell_profession_book::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 20154, 21084, 20287-20293 - Seal of Righteousness: each melee swing that lands adds the rank's Holy damage spell, from the seal's points
// (which grow per level) and the weapon: slower weapons hit harder, two-handers more (official beta data: 20154 -> 25742,
// 21084 -> 25741). A hit shows the whole number on either side of its value, the nearer one more often
class classic_spell_pal_seal_of_righteousness : public AuraScript
{
    static uint32 GetDamageSpell(uint32 sealId)
    {
        switch (sealId)
        {
            case 20154: return 25742;
            case 21084: return 25741;
            case 20287: return 25740;
            case 20288: return 25739;
            case 20289: return 25738;
            case 20290: return 25737;
            case 20291: return 25736;
            case 20292: return 25735;
            case 20293: return 25713;
            default:    return 0;
        }
    }

public:
    // One Seal of Righteousness hit from seal `sealId` with effect points `points` (also replayed by Unsealed Wrath)
    static void Hit(Player* player, Unit* target, uint32 sealId, float points, CastSpellExtraArgs args)
    {
        uint32 const damageSpell = GetDamageSpell(sealId);
        if (!player || !target || !damageSpell)
            return;

        Item* weapon = player->GetWeaponForAttack(BASE_ATTACK, true);
        float const speed = (weapon ? weapon->GetTemplate()->GetDelay() : BASE_ATTACK_TIME) / 1000.0f;

        bool const twoHanded = weapon && weapon->GetTemplate()->GetInventoryType() == INVTYPE_2HWEAPON;

        // WoW Forever: points / 100 x weapon speed x 1.2 with a two-hander, 0.85 with a one-hander, 0.017 less for each tenth of a second
        // under 2.0 speed (wowsims/forever, MIT, docs/evidence EV-0059: 65,000 hits). The vanilla formula used before hit about a quarter
        // harder and added 3% of the weapon's damage.
        float const hand = twoHanded ? 1.2f : 0.85f - 0.17f * std::max(0.0f, 2.0f - speed);
        float damage = points / 100.0f * speed * hand;

        // WoW Forever: a hit takes 0.1 of the paladin's Holy spell power with a one-hander and 0.12 with a two-hander, the tooltip's
        // coefficients, though the damage rows state 0 (their classic_spell_value coefficient is 0, sql 2026_11_19_54); Judgement of the
        // Crusader at the same coefficient (wowsims/forever, MIT, docs/rulings R-0009, docs/evidence EV-0060 and EV-0143). The top rank
        // had no spell power at all.
        float const coefficient = twoHanded ? 0.12f : 0.1f;
        damage += coefficient * float(std::max(0, player->SpellBaseDamageBonusDone(SPELL_SCHOOL_MASK_HOLY))
            + target->GetTotalAuraModifierByMiscMask(SPELL_AURA_MOD_DAMAGE_TAKEN, SPELL_SCHOOL_MASK_HOLY));

        player->CastSpell(target, damageSpell, args.AddSpellMod(SPELLVALUE_BASE_POINT0, std::max(int32(damage + rand_norm()), 1)));
    }

private:
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ GetDamageSpell(spellInfo->Id) });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return GetTarget()->IsPlayer() && eventInfo.GetActionTarget() && eventInfo.GetDamageInfo()
            && eventInfo.GetDamageInfo()->GetAttackType() == BASE_ATTACK;
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Hit(GetTarget()->ToPlayer(), eventInfo.GetActionTarget(), GetId(), float(aurEff->GetAmount()), CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_pal_seal_of_righteousness::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_pal_seal_of_righteousness::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 20271 - Judgement: unleashes the active seal's judgement on the target; the seal stays (sniff of the official beta 2026-10-06: Seal of
// Righteousness -> 20187, Seal of the Crusader -> 21183, Seal of Righteousness keeps adding Holy damage to the swings after Judgement)
// The paladin's landed melee swings refresh the judgement debuffs through the client's proc spells: Judgement of the Crusader 25942
// (-> 25943), Light 25752 (-> 25753), Wisdom 25757 (-> 25758), Justice 25945 (-> 25944). All four proc on a melee swing (ProcTypeMask
// 0x4, PROC_FLAG_DEAL_MELEE_SWING), so Holy Strike and other melee abilities do not refresh them.
// Thanks to shenkai4257 (shenkai4257/TC-Forever 7bc68c8).
enum ClassicPaladinJudgementRefresh
{
    SPELL_JUDGEMENT_REFRESH_CRUSADER_PROC = 25942,
    SPELL_JUDGEMENT_REFRESH_LIGHT_PROC    = 25752,
    SPELL_JUDGEMENT_REFRESH_WISDOM_PROC   = 25757,
    SPELL_JUDGEMENT_REFRESH_JUSTICE_PROC  = 25945
};

static uint32 GetJudgementRefreshProc(uint32 judgementId)
{
    switch (judgementId)
    {
        case 21183: case 20188: case 20300: case 20301: case 20302: case 20303:
            return SPELL_JUDGEMENT_REFRESH_CRUSADER_PROC;
        case 20185: case 20344: case 20345: case 20346:
            return SPELL_JUDGEMENT_REFRESH_LIGHT_PROC;
        case 20186: case 20354: case 20355:
            return SPELL_JUDGEMENT_REFRESH_WISDOM_PROC;
        case 20184:
            return SPELL_JUDGEMENT_REFRESH_JUSTICE_PROC;
        default:
            return 0;
    }
}

class classic_spell_pal_judgement : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;

        for (auto const& [auraId, aurApp] : caster->GetAppliedAuras())
        {
            uint32 judgement = GetClassicSealJudgement(auraId);
            if (!judgement || aurApp->GetBase()->GetCasterGUID() != caster->GetGUID())
                continue;

            caster->CastSpell(target, judgement, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
            // the paladin's melee swings keep the judgement debuff on the target (refresh proc aura -> dummy spell -> casts the debuff again)
            if (uint32 refreshProc = GetJudgementRefreshProc(judgement))
                caster->CastSpell(caster, refreshProc, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
            break;
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_judgement::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 20425, 20961, 20962, 20967, 20968 - Judgement of Command: the client spell is a dummy effect whose base points name the Holy damage spell
// (20467 / 20964 / 20963 / 20965 / 20966 for the Seal of Command ranks 1 to 5); nothing cast it, so the judgement did no damage.
class classic_spell_pal_judgement_of_command : public SpellScript
{
    static uint32 GetDamageSpell(uint32 judgementId)
    {
        switch (judgementId)
        {
            case 20425: return 20467;
            case 20962: return 20963;
            case 20961: return 20964;
            case 20967: return 20965;
            case 20968: return 20966;
            default:    return 0;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ GetDamageSpell(spellInfo->Id) });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target)
            return;

        GetCaster()->CastSpell(target, GetDamageSpell(GetSpellInfo()->Id), CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_judgement_of_command::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 5373, 1826 - Judgement of Light / Judgement of Wisdom "Intermediate": the judgement debuff (20185, 20186 and their ranks) procs this dummy
// from the judged enemy at whoever hits it, and nothing turned it into the heal or the mana (the client spell does neither itself). The rank's
// own spell (20267 / 20341-20343 heal, 20268 / 20352-20353 mana) targets its own caster (ImplicitTarget 1), so the attacker casts it on
// itself, with the paladin that judged as the original caster for credit. The client gives those spells no class mask and no bonus
// coefficient, so no talent or healing modifier of the paladin's could change them; the vanilla amounts are in those spells. A proc
// cast never sets the original caster, so GetOriginalCaster() here is the judged enemy itself: the old code had it cast the
// self-targeted heal / mana, which went to the enemy (Discord, dumpins 2026-11-17).
class classic_spell_pal_judgement_intermediate : public SpellScript
{
    // Redemption Armor 2-piece 28775: "Increases the amount healed by your Judgement of Light by $s1." A dummy whose class mask names no spell
    // the heal is filed under (the heals have no class mask), so it never applied; the heal is cast with the bonus added.
    static constexpr uint32 SPELL_REDEMPTION_JUDGEMENT_OF_LIGHT = 28775;

    static uint32 GetRankSpell(bool light, uint32 debuffId)
    {
        if (light)
        {
            switch (debuffId)
            {
                case 20185: return 20267;
                case 20344: return 20341;
                case 20345: return 20342;
                case 20346: return 20343;
                default:    return 0;
            }
        }
        switch (debuffId)
        {
            case 20186: return 20268;
            case 20354: return 20352;
            case 20355: return 20353;
            default:    return 0;
        }
    }

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 20267, 20341, 20342, 20343, 20268, 20352, 20353 });
    }

    void HandleCast()
    {
        Unit* judged = GetCaster();
        Unit* attacker = GetExplTargetUnit();
        if (!judged || !attacker)
            return;

        bool const light = GetSpellInfo()->Id == 5373;
        for (auto const& [auraId, aurApp] : judged->GetAppliedAuras())
        {
            uint32 const rankSpell = GetRankSpell(light, auraId);
            if (!rankSpell)
                continue;

            CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
            args.SetOriginalCaster(aurApp->GetBase()->GetCasterGUID()).SetTriggeringSpell(GetSpell());
            if (light)
                if (Unit* paladin = aurApp->GetBase()->GetCaster())
                    if (AuraEffect const* redemption = paladin->GetAuraEffect(SPELL_REDEMPTION_JUDGEMENT_OF_LIGHT, EFFECT_0))
                        args.AddSpellBP0(sSpellMgr->AssertSpellInfo(rankSpell, DIFFICULTY_NONE)->GetEffect(EFFECT_0).CalcValue(attacker)
                            + redemption->GetAmount());

            attacker->CastSpell(attacker, rankSpell, args);
            break;
        }
    }

    void Register() override
    {
        OnCast += SpellCastFn(classic_spell_pal_judgement_intermediate::HandleCast);
    }
};

// 25943, 25753, 25758, 25944 - Judgement refresh (from the 25942 / 25752 / 25757 / 25945 swing procs): casts the paladin's judgement
// debuff on the target again while it is on it (live 2026-10-06: every swing after the judgement shows 25942, 21183, 25943)
static bool IsJudgementDebuffForRefresh(uint32 refreshSpellId, uint32 auraId)
{
    switch (refreshSpellId)
    {
        case 25943:
            switch (auraId)
            {
                case 21183: case 20188: case 20300: case 20301: case 20302: case 20303: return true;
                default: return false;
            }
        case 25753:
            switch (auraId)
            {
                case 20185: case 20344: case 20345: case 20346: return true;
                default: return false;
            }
        case 25758:
            switch (auraId)
            {
                case 20186: case 20354: case 20355: return true;
                default: return false;
            }
        case 25944:
            return auraId == 20184;
        default:
            return false;
    }
}

class classic_spell_pal_judgement_refresh : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;

        for (auto const& [auraId, aurApp] : target->GetAppliedAuras())
        {
            if (!IsJudgementDebuffForRefresh(GetSpellInfo()->Id, auraId) || aurApp->GetBase()->GetCasterGUID() != caster->GetGUID())
                continue;

            caster->CastSpell(target, auraId, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
            break;
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_judgement_refresh::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 20473, 20929, 20930 - Holy Shock (trainer, levels 40/48/56): heals a friendly target or damages an enemy with the rank's spell
// (the retail script only knows rank 1)
class classic_spell_pal_holy_shock : public SpellScript
{
    static std::pair<uint32, uint32> GetRankSpells(uint32 spellId) // damage, heal
    {
        switch (spellId)
        {
            case 20473: return { 25912, 25914 };
            case 20929: return { 25911, 25913 };
            case 20930: return { 25902, 25903 };
            default:    return { 0, 0 };
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        auto [damage, heal] = GetRankSpells(spellInfo->Id);
        return ValidateSpellInfo({ damage, heal });
    }

    SpellCastResult CheckCast()
    {
        Unit* caster = GetCaster();
        Unit* target = GetExplTargetUnit();
        if (!target)
            return SPELL_FAILED_BAD_TARGETS;

        if (!caster->IsFriendlyTo(target))
        {
            if (!caster->IsValidAttackTarget(target))
                return SPELL_FAILED_BAD_TARGETS;
            if (!caster->isInFront(target))
                return SPELL_FAILED_UNIT_NOT_INFRONT;
        }
        return SPELL_CAST_OK;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;

        auto [damage, heal] = GetRankSpells(GetSpellInfo()->Id);
        caster->CastSpell(target, caster->IsFriendlyTo(target) ? heal : damage, GetSpell());
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_pal_holy_shock::CheckCast);
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_holy_shock::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1515 - Tame Beast: a 20 second channel in Classic (periodic aura on the beast); when it runs out the beast is tamed with 13481
// (SPELL_EFFECT_TAME_CREATURE). The retail script on 1515 (spell_hun_tame_beast) keeps its cast checks; it tames instantly in
// retail, so the Classic channel ended without a pet.
class classic_spell_hun_tame_beast_channel : public AuraScript
{
    static constexpr uint32 SPELL_TAME_BEAST_TAME = 13481;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TAME_BEAST_TAME });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        if (Unit* caster = GetCaster())
            caster->CastSpell(GetTarget(), SPELL_TAME_BEAST_TAME, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetOriginalCaster(caster->GetGUID()));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_hun_tame_beast_channel::HandleRemove, EFFECT_1, SPELL_AURA_PERIODIC_TRIGGER_SPELL, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1280003, 1280046, 1271103 - Taming Rod (Skyborne hunter quests Taming the Beast 94978, 94979, 94013), and 1277794, 1278028,
// 1278029 (human hunter quests 94792, 94863, 94864, not sniffed yet): a 20 second channel with a
// dummy aura on the beast; when it runs out the rod's tame spell charms the beast for 12 sec and completes the quest (sniff of the
// official beta: channel 20000 ms, then 1280004 / 1280044 / 1271102)
class classic_spell_hun_taming_rod : public AuraScript
{
    static uint32 GetTameSpell(uint32 channelSpellId)
    {
        switch (channelSpellId)
        {
            case 1280003: return 1280004;   // Windsong Crawler (94978)
            case 1280046: return 1280044;   // Ornery Galestrider (94979)
            case 1271103: return 1271102;   // Vuldren Alpha (94013)
            case 1277794: return 1277851;   // Rockhide Boar (94792, human)
            case 1278028: return 1278060;   // Gray Forest Wolf (94863, human)
            case 1278029: return 1278061;   // Young Forest Bear (94864, human)
            default:      return 0;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ GetTameSpell(spellInfo->Id) });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        if (Unit* caster = GetCaster())
            caster->CastSpell(GetTarget(), GetTameSpell(GetId()), CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetOriginalCaster(caster->GetGUID()));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_hun_taming_rod::HandleRemove, EFFECT_1, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 348, 707, 1094, 2941, 11665, 11667, 11668, 25309 - Immolate: Classic 1.60 added a script effect (EFFECT_2) that puts the hidden
// Immolate aura 1282590 on the target (sniff: both auras on the target, same caster). Every Conflagrate rank needs it
// (SpellAuraRestrictions TargetAuraSpell 1282590), so without it Conflagrate could never be cast.
class classic_spell_warl_immolate : public SpellScript
{
    static constexpr uint32 SPELL_IMMOLATE_CONFLAGRATE_MARKER = 1282590;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ SPELL_IMMOLATE_CONFLAGRATE_MARKER }) && ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        // the marker targets its caster, so the target casts it on itself for the warlock
        Unit* target = GetHitUnit();
        target->CastSpell(target, SPELL_IMMOLATE_CONFLAGRATE_MARKER, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetOriginalCaster(GetCaster()->GetGUID()));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_warl_immolate::HandleScript, EFFECT_2, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 1259705 - Read Ley Line, 1259686 - Skysight (Skyborne racials), as the WoW Forever beta development notes of 2026-10-26 describe them:
// the spell triggers a 15 sec buff (Energized 1270842: +50% Health and Mana regeneration / Elemental Blessing 1259688: +15% movement
// speed). Next to its spell focus object (Ley Line 602735 / 613248, focus 2246 / Elemental Convergence 616992, focus 2271) it also
// grants a 1 hour marker that stays through death (Attuned / Charged, the former 15 min buffs 1259691 / 1270893 renamed by the hotfixes
// of 2026_10_27_05); while the caster has it, the buff is doubled (100% regeneration / 30% speed). Read Ley Line cannot be used while
// Innervate is active (classic_spell_innervate_replaces_energized removes Energized when Innervate lands).
// "Reading the Ley Lines" (92597) counts a Read Ley Line cast made while the caster has Leyline Convergence 1271952 (criteria 109629,
// modifier tree 426346: has aura). Nothing in the client data or the sniffs applies that 10 sec aura, so a cast next to a ley line
// applies it before the cast is counted (Spell::_cast updates CriteriaType::CastSpell after OnCast).
enum SkyborneRacials
{
    SPELL_INNERVATE                 = 29166,
    SPELL_INNERVATE_2               = 456195,
    SPELL_ENERGIZED_READ_LEY_LINE   = 1270842
};

class classic_spell_skyborne_racial_focus : public SpellScript
{
public:
    explicit classic_spell_skyborne_racial_focus(uint32 spellFocus, uint32 markerSpell, uint32 convergenceSpell, int32 markedAmount, bool blockedByInnervate)
        : _spellFocus(spellFocus), _markerSpell(markerSpell), _convergenceSpell(convergenceSpell), _markedAmount(markedAmount),
        _blockedByInnervate(blockedByInnervate) { }

private:
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ _markerSpell }) && (!_convergenceSpell || ValidateSpellInfo({ _convergenceSpell }))
            && ValidateSpellEffect({ { spellInfo->Id, EFFECT_0 } });
    }

    bool IsNearFocus() const
    {
        Unit* caster = GetCaster();
        GameObject* focus = nullptr;
        Trinity::GameObjectFocusCheck check(caster, _spellFocus);
        Trinity::GameObjectSearcher searcher(caster, focus, check);
        Cell::VisitGridObjects(caster, searcher, 50.0f); // focus radius of both objects is 25
        return focus != nullptr;
    }

    SpellCastResult CheckInnervate()
    {
        if (_blockedByInnervate && (GetCaster()->HasAura(SPELL_INNERVATE) || GetCaster()->HasAura(SPELL_INNERVATE_2)))
            return SPELL_FAILED_AURA_BOUNCED;
        return SPELL_CAST_OK;
    }

    void HandleCast()
    {
        if (_convergenceSpell && GetCaster()->IsPlayer() && IsNearFocus())
            GetCaster()->CastSpell(GetCaster(), _convergenceSpell, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
    }

    void HandleTrigger(SpellEffIndex effIndex)
    {
        Unit* caster = GetCaster();
        if (IsNearFocus())
            caster->CastSpell(caster, _markerSpell, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));

        if (!caster->HasAura(_markerSpell))
            return;

        PreventHitDefaultEffect(effIndex);
        caster->CastSpell(caster, GetEffectInfo().TriggerSpell, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell())
            .AddSpellMod(SPELLVALUE_BASE_POINT0, _markedAmount).AddSpellMod(SPELLVALUE_BASE_POINT1, _markedAmount));
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_skyborne_racial_focus::CheckInnervate);
        OnCast += SpellCastFn(classic_spell_skyborne_racial_focus::HandleCast);
        // Launch, not launch target: the self-cast buff is triggered in the launch phase (NeedsToBeTriggeredByCaster is false) and
        // lands a tick later, so preventing it at launch target let it refresh the doubled buff back to the base amount.
        OnEffectLaunch += SpellEffectFn(classic_spell_skyborne_racial_focus::HandleTrigger, EFFECT_0, SPELL_EFFECT_TRIGGER_SPELL);
    }

    uint32 _spellFocus;
    uint32 _markerSpell;
    uint32 _convergenceSpell;
    int32 _markedAmount;
    bool _blockedByInnervate;
};

// 29166, 456195 - Innervate: replaces Read Ley Line's Energized 1270842 as the more powerful effect (WoW Forever beta notes 2026-10-26).
class classic_spell_innervate_replaces_energized : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(SPELL_ENERGIZED_READ_LEY_LINE);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_innervate_replaces_energized::AfterApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1301404 - Al'Aketh Spiritcaller nature damage (Zephras Isle, Shrine of Akir): the client data gives the aura no duration (index 21,
// infinite) and nothing on our server takes it off, so players kept it through teleports and logouts. It now ends when the
// Spiritcaller is gone, dead or no longer fighting the player.
class classic_spell_alaketh_spiritcaller_dot : public AuraScript
{
    void HandleTick(AuraEffect const* /*aurEff*/)
    {
        Unit* caster = GetCaster();
        if (caster && caster->IsAlive() && caster->IsInCombatWith(GetTarget()))
            return;

        PreventDefaultAction();
        Remove();
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_alaketh_spiritcaller_dot::HandleTick, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
    }
};

// 1296017 - Decipher (mage, trainer level 6): Classic 1.60 gives the mage the deciphering skill (SkillLine 3012) with it, and the
// skill teaches the four Decipher spells of the untranslated scrolls (1309973, 1309965, 1310029, 1310030, SkillLineAbility
// AcquireMethod AutomaticSkillRank, ItemSalvage 255, 261, 262, 263). The spell's effect 359 is unknown to the server and trainers only
// learn it, so the skill is started on cast and, for mages who already know Decipher, at login.
namespace ClassicScrollDeciphering
{
    static constexpr uint32 SPELL_DECIPHER = 1296017;
    static constexpr uint16 SKILL_SCROLL_DECIPHERING = 3012;

    static void LearnSkill(Player* player)
    {
        if (player->HasSkill(SKILL_SCROLL_DECIPHERING) || !player->HasSpell(SPELL_DECIPHER))
            return;

        if (SkillRaceClassInfoEntry const* rcInfo = sDB2Manager.GetSkillRaceClassInfo(SKILL_SCROLL_DECIPHERING, player->GetRace(), player->GetClass()))
            player->LearnDefaultSkill(rcInfo);
    }

    // The four Decipher spells (SALVAGE_ITEM on ItemSalvage 255/261/262/263) are hidden: the spellbook only shows Comprehend Scroll
    // (1296017), and pressing it did nothing (tested in game 11-02). So pressing it now deciphers the first untranslated scroll in the
    // bags that the mage's Comprehension skill and level allow, with that scroll's own Decipher spell. Skill ranks from ItemSalvage.
    struct ScrollBand
    {
        uint32 SpellId;
        uint16 MinSkill;
        uint32 Items[5];
    };

    static constexpr ScrollBand Bands[] =
    {
        { 1309973,   1, { 211780, 211785, 211786, 211787, 0 } },
        { 1309965,  15, { 211784, 211853, 211854, 211855, 0 } },
        { 1310029,  50, { 213543, 213544, 213545, 213546, 213547 } },
        { 1310030, 175, { 281015, 281016, 281017, 281018, 0 } },
    };

    static bool DecipherFirstScroll(Player* player)
    {
        uint16 skill = player->GetSkillValue(SKILL_SCROLL_DECIPHERING);
        for (ScrollBand const& band : Bands)
        {
            if (skill < band.MinSkill)
                continue;

            for (uint32 itemId : band.Items)
            {
                if (!itemId)
                    continue;

                Item* scroll = player->GetItemByEntry(itemId);
                if (!scroll || player->CanUseItem(scroll) != EQUIP_ERR_OK)
                    continue;

                player->CastSpell(scroll, band.SpellId, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
                return true;
            }
        }
        return false;
    }
}

class classic_spell_mage_decipher : public SpellScript
{
    void HandleLearnSkill(SpellEffIndex /*effIndex*/)
    {
        if (Player* player = GetCaster()->ToPlayer())
        {
            ClassicScrollDeciphering::LearnSkill(player);
            if (player->HasSkill(ClassicScrollDeciphering::SKILL_SCROLL_DECIPHERING))
                ClassicScrollDeciphering::DecipherFirstScroll(player);
        }
    }

    void Register() override
    {
        OnEffectHit += SpellEffectFn(classic_spell_mage_decipher::HandleLearnSkill, EFFECT_0, SPELL_EFFECT_359);
    }
};

class classic_player_scroll_deciphering : public PlayerScript
{
public:
    classic_player_scroll_deciphering() : PlayerScript("classic_player_scroll_deciphering") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        ClassicScrollDeciphering::LearnSkill(player);
    }
};

// 1319421 - Motivated (Executor's Motivator, undead quest Discipline 99134): a dummy aura on a Tirisfal Deathguard. The official
// server credits the objective (Deathguard Cyrus 1746, 5 needed) for any of them, with an empty victim GUID (sniff of 2026-10-06:
// QUEST_UPDATE_ADD_CREDIT 99134 / 1746, 1..5 of 5; Motivated was seen on 1496, 1652, 1735, 1738, 1742-1746, 2210, 5725, 272101).
class classic_spell_executors_motivator : public AuraScript
{
    static constexpr uint32 QUEST_DISCIPLINE = 99134;
    static constexpr uint32 NPC_DEATHGUARD_CYRUS = 1746;

    static bool IsTirisfalDeathguard(uint32 entry)
    {
        switch (entry)
        {
            case 1495: case 1496: case 1519: case 1652: case 1735: case 1736: case 1737: case 1738: case 1739: case 1740:
            case 1741: case 1742: case 1743: case 1744: case 1745: case 1746: case 2209: case 2210: case 5725:
            case 251001: case 257655: case 272101: case 275103:
                return true;
            default:
                return false;
        }
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Player* player = Object::ToPlayer(GetCaster());
        if (!player || !IsTirisfalDeathguard(GetTarget()->GetEntry()) || player->GetQuestStatus(QUEST_DISCIPLINE) != QUEST_STATUS_INCOMPLETE)
            return;

        std::function<bool(QuestObjective const*)> const isDiscipline = [](QuestObjective const* objective) { return objective->QuestID == QUEST_DISCIPLINE; };
        player->UpdateQuestObjectiveProgress(QUEST_OBJECTIVE_MONSTER, NPC_DEATHGUARD_CYRUS, 1, ObjectGuid::Empty, nullptr, &isDiscipline);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_executors_motivator::HandleApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1289195-1289200 - Alchemy / Blacksmithing / Enchanting / Engineering / Leatherworking / Tailoring Certification (items 271621-271627,
// 1000 Merchant Favor at the trade company vendors): "unlocks the <profession> title for all characters on your account; to display
// it they must have 300 skill". The spell completes a hidden quest (95944-95949, not in our data); the account unlock is kept in
// account_classic_certification and Player::UpdateClassicProfessionTitles gives the title to characters with 300 skill.
class classic_spell_profession_certification : public SpellScript
{
    static uint32 SkillOf(uint32 spellId)
    {
        switch (spellId)
        {
            case 1289195: return SKILL_ALCHEMY;
            case 1289196: return SKILL_BLACKSMITHING;
            case 1289197: return SKILL_ENCHANTING;
            case 1289198: return SKILL_ENGINEERING;
            case 1289199: return SKILL_LEATHERWORKING;
            case 1289200: return SKILL_TAILORING;
            default: return 0;
        }
    }

    void HandleAfterCast()
    {
        Player* player = GetCaster()->ToPlayer();
        uint32 skillId = SkillOf(GetSpellInfo()->Id);
        if (!player || !skillId)
            return;

        // written directly: UpdateClassicProfessionTitles reads it right away
        CharacterDatabase.DirectPExecute("REPLACE INTO account_classic_certification (account, skill) VALUES ({}, {})",
            player->GetSession()->GetAccountId(), skillId);
        player->UpdateClassicProfessionTitles();
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_profession_certification::HandleAfterCast);
    }
};

// 1225472 - Thrill of Adventure (Legacy, Adventure tree 1188): after a kill that gives experience the official server casts 1261483
// on the killer, 10 sec of health (aura 8) and mana (aura 24) every 2 sec. Sniff of a level 1-10 dwarf shaman (5/5, aura amount 5):
// applied after 72 of 73 kills (the other one was before the talent), ticks of 1% of max health / mana (0.84 health, 0.96 mana per
// tick at 84 / 96), so the talent amount is the total percent restored over the 5 ticks.
class classic_player_thrill_of_adventure : public PlayerScript
{
public:
    classic_player_thrill_of_adventure() : PlayerScript("classic_player_thrill_of_adventure") { }

    static constexpr uint32 SPELL_THRILL_OF_ADVENTURE = 1225472;
    static constexpr uint32 SPELL_THRILL_OF_ADVENTURE_REGEN = 1261483;

    void OnCreatureKill(Player* killer, Creature* killed) override
    {
        AuraEffect const* talent = killer->GetAuraEffect(SPELL_THRILL_OF_ADVENTURE, EFFECT_0);
        // tooltip: "each time you deliver the killing blow to a non-trivial enemy. Ineffective in dungeons, raids, and battlegrounds."
        if (!talent || !talent->GetAmount() || !Trinity::XP::Gain(killer, killed) || killer->GetMap()->Instanceable())
            return;

        SpellInfo const* regen = sSpellMgr->GetSpellInfo(SPELL_THRILL_OF_ADVENTURE_REGEN, DIFFICULTY_NONE);
        if (!regen || regen->GetEffects().size() < 2 || !regen->GetEffect(EFFECT_0).ApplyAuraPeriod)
            return;

        int32 ticks = std::max(1, regen->GetMaxDuration() / int32(regen->GetEffect(EFFECT_0).ApplyAuraPeriod));
        float pctPerTick = float(talent->GetAmount()) / ticks;
        int32 health = std::max(1, int32(CalculatePct(float(killer->GetMaxHealth()), pctPerTick) + 0.5f));
        int32 mana = killer->GetMaxPower(POWER_MANA) ? std::max(1, int32(CalculatePct(float(killer->GetMaxPower(POWER_MANA)), pctPerTick) + 0.5f)) : 0;

        CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
        args.AddSpellMod(SPELLVALUE_BASE_POINT0, health);
        args.AddSpellMod(SPELLVALUE_BASE_POINT1, mana);
        killer->CastSpell(killer, SPELL_THRILL_OF_ADVENTURE_REGEN, args);
    }
};

// 1225503 - Reagent Economy (Legacy, Adventure tree 1188): its effect is aura 215, which this core handles as arena preparation
// (unit flag PREPARATION + aura state). The perk must not put the player in that state; the reagent effect itself is not known yet.
class classic_spell_legacy_reagent_economy : public AuraScript
{
    void PreventArenaPreparation(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_spell_legacy_reagent_economy::PreventArenaPreparation, EFFECT_0, SPELL_AURA_ARENA_PREPARATION, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_spell_legacy_reagent_economy::PreventArenaPreparation, EFFECT_0, SPELL_AURA_ARENA_PREPARATION, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1225505 - Fast Recovery (Legacy): "You recover an additional ${$m1/10}.1% of your Health and Mana every 5 sec while not in combat." Effect 0
// is a periodic dummy (5 sec) without a trigger spell, so nothing was recovered. The amount is in tenths of a percent.
class classic_spell_legacy_fast_recovery : public AuraScript
{
    void HandlePeriodic(AuraEffect const* aurEff)
    {
        PreventDefaultAction();

        Unit* target = GetTarget();
        if (target->IsInCombat() || !target->IsAlive() || aurEff->GetAmount() <= 0)
            return;

        float const pct = float(aurEff->GetAmount()) / 10.0f;
        if (!target->IsFullHealth())
            target->ModifyHealth(int32(CalculatePct(float(target->GetMaxHealth()), pct) + 0.5f));

        if (target->GetMaxPower(POWER_MANA) && target->GetPower(POWER_MANA) < target->GetMaxPower(POWER_MANA))
            target->ModifyPower(POWER_MANA, int32(CalculatePct(float(target->GetMaxPower(POWER_MANA)), pct) + 0.5f));
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_legacy_fast_recovery::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
    }
};

// 1225494 - Second Home (Legacy): "Returns you to the rest area where you most recently set your Second Home. When used in a rest area,
// makes that location your Second Home. This ability shares a cooldown with Hearthstones." The client spell is a dummy. The location is kept
// in the client's Second Home aura 1262044 (infinite, death persistent, four dummy effects): map, then x, y and z in tenths of a yard, so it
// is saved with the character. Setting the location does not start the shared cooldown; the return does (Hearthstone category).
class classic_spell_legacy_second_home : public SpellScript
{
    static constexpr uint32 SPELL_SECOND_HOME_LOCATION = 1262044;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_SECOND_HOME_LOCATION, EFFECT_3 } });
    }

    static bool IsInRestArea(Player const* player)
    {
        return player->GetRestMgr().HasRestFlag(REST_FLAG_IN_TAVERN) || player->GetRestMgr().HasRestFlag(REST_FLAG_IN_CITY);
    }

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_BAD_TARGETS;

        if (!IsInRestArea(player) && !player->HasAura(SPELL_SECOND_HOME_LOCATION))
            return SPELL_FAILED_NOT_HERE;

        return SPELL_CAST_OK;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;

        if (IsInRestArea(player))
        {
            player->RemoveAurasDueToSpell(SPELL_SECOND_HOME_LOCATION);
            CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
            args.AddSpellMod(SPELLVALUE_BASE_POINT0, player->GetMapId());
            args.AddSpellMod(SPELLVALUE_BASE_POINT1, std::round(player->GetPositionX() * 10.0f));
            args.AddSpellMod(SPELLVALUE_BASE_POINT2, std::round(player->GetPositionY() * 10.0f));
            args.AddSpellMod(SPELLVALUE_BASE_POINT3, std::round(player->GetPositionZ() * 10.0f));
            player->CastSpell(player, SPELL_SECOND_HOME_LOCATION, args);
            _locationSet = true;
            return;
        }

        Aura const* home = player->GetAura(SPELL_SECOND_HOME_LOCATION);
        if (!home)
            return;

        auto coordinate = [home](SpellEffIndex effIndex) { return float(home->GetEffect(effIndex)->GetAmount()) / 10.0f; };
        player->TeleportTo(uint32(home->GetEffect(EFFECT_0)->GetAmount()), coordinate(EFFECT_1), coordinate(EFFECT_2), coordinate(EFFECT_3),
            player->GetOrientation(), TELE_TO_SPELL, {}, GetSpellInfo()->Id);
    }

    void HandleAfterCast()
    {
        if (_locationSet)
            GetCaster()->GetSpellHistory()->ResetCooldown(GetSpellInfo()->Id, true);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_legacy_second_home::CheckCast);
        OnEffectHitTarget += SpellEffectFn(classic_spell_legacy_second_home::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
        AfterCast += SpellCastFn(classic_spell_legacy_second_home::HandleAfterCast);
    }

    bool _locationSet = false;
};

// 1262044 - Second Home (location): the amounts are the saved location and must never be recalculated.
class classic_spell_legacy_second_home_location : public AuraScript
{
    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& /*amount*/, bool& canBeRecalculated)
    {
        canBeRecalculated = false;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_legacy_second_home_location::CalcAmount, EFFECT_ALL, SPELL_AURA_DUMMY);
    }
};

// Boss celebration buffs (ClassicLegacyPerks::IsBossCelebrationBuff) with 1225508 Second Chance: Unit::RemoveAllAurasOnDeath keeps them through
// the first death and marks it with 1262777; when the last of them is gone the mark goes too, so the next ones get their own second chance.
class classic_spell_legacy_boss_celebration_buff : public AuraScript
{
    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (!target->HasAura(ClassicLegacyPerks::SECOND_CHANCE_USED))
            return;

        for (auto const& [spellId, aura] : target->GetOwnedAuras())
            if (aura != GetAura() && ClassicLegacyPerks::IsBossCelebrationBuff(spellId))
                return;

        target->RemoveAurasDueToSpell(ClassicLegacyPerks::SECOND_CHANCE_USED);
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_legacy_boss_celebration_buff::AfterRemove, EFFECT_FIRST_FOUND, SPELL_AURA_ANY,
            AURA_EFFECT_HANDLE_REAL);
    }
};

// 16609 Warchief's Blessing, 460939 Might of Stormwind, 22888 Rallying Cry of the Dragonslayer. WoW Forever hotfix of 9 December 2026:
// "now affect players in all capital cities (Orgrimmar, Undercity, Thunder Bluff, Stormwind, Ironforge, and Darnassus)" and "Warchief's
// Blessing and Might of Stormwind no longer affect players in Durotar, The Barrens, Elwynn Forest, Westfall, or Redridge Mountains".
// The client spells hit every ally of the caster within 50000 yards (the whole continent). Now a cast from inside a capital buffs the
// caster's allies in the capitals of its own continent and, through the other continent's map thread, those in the capitals there; a
// cast from anywhere else (the heralds at the Crossroads and Razor Hill, the Stormwind Criers in Goldshire, Lakeshire, Sentinel Hill)
// buffs nobody.
class classic_spell_capital_world_buff : public SpellScript
{
    static bool IsCapitalZone(uint32 zoneId)
    {
        switch (zoneId)
        {
            case 1637:  // Orgrimmar
            case 1497:  // Undercity
            case 1638:  // Thunder Bluff
            case 1519:  // Stormwind City
            case 1537:  // Ironforge
            case 1657:  // Darnassus
                return true;
            default:
                return false;
        }
    }

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        if (!IsCapitalZone(GetCaster()->GetZoneId()))
        {
            targets.clear();
            return;
        }

        targets.remove_if([](WorldObject const* target) { return !target->IsPlayer() || !IsCapitalZone(target->GetZoneId()); });
    }

    void BuffOtherContinent()
    {
        // only the announcer's cast (Thrall, Mattingly, Saurfang, Afrasiabi...), not the Rallying Call traps (179557, 179560) that
        // recast it on everyone walking by while they stand
        WorldObject const* caster = GetCaster();
        if (!caster->IsCreature() || !IsCapitalZone(caster->GetZoneId()))
            return;

        uint32 otherMapId;
        switch (caster->GetMapId())
        {
            case 0: otherMapId = 1; break;
            case 1: otherMapId = 0; break;
            default: return;
        }

        Map* otherMap = sMapMgr->FindMap(otherMapId, 0);
        FactionTemplateEntry const* casterFaction = caster->GetFactionTemplateEntry();
        if (!otherMap || !casterFaction)
            return;

        // runs on the other map's own thread (Map::DelayedUpdate)
        otherMap->AddFarSpellCallback([spellId = GetSpellInfo()->Id, casterFaction](Map* map)
        {
            map->DoOnPlayers([&](Player* player)
            {
                if (!player->IsAlive() || !IsCapitalZone(player->GetZoneId()))
                    return;
                FactionTemplateEntry const* playerFaction = player->GetFactionTemplateEntry();
                if (!playerFaction || !casterFaction->IsFriendlyTo(playerFaction))
                    return;
                player->AddAura(spellId, player);
            });
        });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_capital_world_buff::FilterTargets, EFFECT_ALL, TARGET_UNIT_SRC_AREA_ALLY);
        AfterCast += SpellCastFn(classic_spell_capital_world_buff::BuffOtherContinent);
    }
};

// 1225469 - Dedicated Study (Legacy, Professions tree 1187), a castable spell: "Increases your skill by 1 in your lowest tradeskill among
// your Primary and Secondary tradeskills. If you have already reached 300 skill in your two current Primary Tradeskills and all three
// Secondary Tradeskills, you will gain $s1 of a random Elemental Essence."
class classic_spell_legacy_dedicated_study : public SpellScript
{
    static constexpr uint16 MaxTradeskill = 300;
    static constexpr uint32 ElementalEssences[] = { 7076, 7078, 7080, 7082 };   // Earth, Fire, Water, Air

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;

        uint32 lowestSkill = 0;
        uint16 lowestValue = std::numeric_limits<uint16>::max();
        uint32 primaries = 0;
        bool allMaxed = true;
        for (SkillLineEntry const* skillLine : sSkillLineStore)
        {
            if (skillLine->ParentSkillLineID || (skillLine->CategoryID != SKILL_CATEGORY_PROFESSION && skillLine->CategoryID != SKILL_CATEGORY_SECONDARY))
                continue;
            if (!player->HasSkill(skillLine->ID))
                continue;

            uint16 value = player->GetPureSkillValue(skillLine->ID);
            if (skillLine->CategoryID == SKILL_CATEGORY_PROFESSION)
                ++primaries;
            if (value < MaxTradeskill)
                allMaxed = false;
            if (value < player->GetPureMaxSkillValue(skillLine->ID) && value < lowestValue)
            {
                lowestValue = value;
                lowestSkill = skillLine->ID;
            }
        }

        bool secondariesMaxed = player->GetPureSkillValue(SKILL_COOKING) >= MaxTradeskill && player->GetPureSkillValue(129 /* First Aid */) >= MaxTradeskill
            && player->GetPureSkillValue(SKILL_FISHING) >= MaxTradeskill;
        if (allMaxed && primaries >= 2 && secondariesMaxed)
        {
            player->AddItem(Trinity::Containers::SelectRandomContainerElement(ElementalEssences), std::max(1, GetEffectValueAsInt()));
            return;
        }

        if (lowestSkill)
            player->SetSkill(lowestSkill, player->GetSkillStep(lowestSkill), lowestValue + 1, player->GetPureMaxSkillValue(lowestSkill));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_legacy_dedicated_study::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 11196 - Recently Bandaged: Legacy perk Field Medicine 1225475 (Adventure tree) shortens it by its amount in ms (negative) when the
// bandage user has the perk. "Ineffective in dungeons, raids, and battlegrounds."
class classic_spell_recently_bandaged_field_medicine : public AuraScript
{
    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Player const* bandager = Object::ToPlayer(GetCaster());
        if (!bandager || bandager->GetMap()->Instanceable())
            return;

        int32 reduction = bandager->GetClassicLegacyPerkAmount(1225475, EFFECT_0);
        if (reduction >= 0)
            return;

        Aura* aura = GetAura();
        int32 duration = std::max(1000, aura->GetMaxDuration() + reduction);
        aura->SetMaxDuration(duration);
        aura->SetDuration(duration);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_recently_bandaged_field_medicine::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1225477 - High Alert (Legacy, Adventure tree 1188): stealth detection as if your level were higher. "Ineffective in Battlegrounds."
class classic_spell_legacy_high_alert : public AuraScript
{
    void CalculateAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& canBeRecalculated)
    {
        canBeRecalculated = true;
        if (GetUnitOwner()->GetMap()->IsBattlegroundOrArena())
            amount = 0;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_legacy_high_alert::CalculateAmount, EFFECT_0, SPELL_AURA_MOD_STEALTH_DETECT);
    }
};

// Seal of Fury (Forever, 1311649 1311656 20163 20419 20421 20422 20423): "Fills the Paladin with divine fury for 30 sec, causing melee
// attacks to deal an additional N Holy damage. While a shield is equipped, each attack also grants an absorb shield equal to 50% of the
// Holy damage dealt." Its judgement (Judgement of Fury) is in the seal table of SpellInfo.cpp.
static uint32 ClassicSealOfFuryDamageSpell(uint32 sealId)
{
    switch (sealId)
    {
        case 1311649: return 1311647;
        case 1311656: return 1311654;
        case 20163:   return 20231;
        case 20419:   return 20415;
        case 20421:   return 20416;
        case 20422:   return 20417;
        case 20423:   return 20418;
        default:      return 0;
    }
}

class classic_spell_pal_seal_of_fury : public AuraScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ ClassicSealOfFuryDamageSpell(spellInfo->Id) });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return eventInfo.GetActionTarget() && eventInfo.GetDamageInfo() && eventInfo.GetDamageInfo()->GetAttackType() == BASE_ATTACK
            && !eventInfo.GetSpellInfo();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        GetTarget()->CastSpell(eventInfo.GetActionTarget(), ClassicSealOfFuryDamageSpell(GetId()), CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_pal_seal_of_fury::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_pal_seal_of_fury::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// Seal of Fury Holy damage (1311647 1311654 20231 20415-20418): with a shield equipped the paladin gains Light's Fury (1310927), an
// absorb shield of the seal's effect 1 percent (50) of the damage dealt
class classic_spell_pal_seal_of_fury_damage : public SpellScript
{
    static constexpr uint32 SPELL_LIGHTS_FURY = 1310927;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_LIGHTS_FURY });
    }

    void HandleAfterHit()
    {
        Player* paladin = Object::ToPlayer(GetCaster());
        if (!paladin || GetHitDamage() <= 0)
            return;

        Item const* offhand = paladin->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_OFFHAND);
        if (!offhand || offhand->GetTemplate()->GetClass() != ITEM_CLASS_ARMOR || offhand->GetTemplate()->GetSubClass() != ITEM_SUBCLASS_ARMOR_SHIELD)
            return;

        for (uint32 sealId : { 1311649u, 1311656u, 20163u, 20419u, 20421u, 20422u, 20423u })
        {
            if (Aura const* seal = paladin->GetAura(sealId))
            {
                // effect 1 is a plain value (Effect 0), not an aura effect
                int32 absorb = CalculatePct(GetHitDamage(), seal->GetSpellInfo()->GetEffect(EFFECT_1).CalcValue(paladin));
                if (absorb > 0)
                    paladin->CastSpell(paladin, SPELL_LIGHTS_FURY, CastSpellExtraArgs(TRIGGERED_FULL_MASK).AddSpellBP0(absorb));
                break;
            }
        }
    }

    void Register() override
    {
        AfterHit += SpellHitFn(classic_spell_pal_seal_of_fury_damage::HandleAfterHit);
    }
};

// Well Fed from the Forever foods (1248406 1248420-1248422 1248688 1249519-1249521 1249523 1249907 1249926 1249927 1319310): "Experience
// gained from kills increased by 5%" while the player meets the client's condition for the boost (PlayerCondition 142418: the world
// state of the levelling event and the level range). Nothing applied Well Fed XP Boost (1243969), so the food never gave the extra
// experience. It now comes and goes with the Well Fed aura and lasts as long.
class classic_spell_well_fed_xp_boost : public AuraScript
{
    static constexpr uint32 SPELL_WELL_FED_XP_BOOST = 1243969;
    static constexpr uint32 CONDITION_XP_BOOST = 142418;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_WELL_FED_XP_BOOST });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Player* player = GetTarget()->ToPlayer();
        if (!player || !ConditionMgr::IsPlayerMeetingCondition(player, CONDITION_XP_BOOST))
            return;

        player->CastSpell(player, SPELL_WELL_FED_XP_BOOST, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringAura(GetEffect(EFFECT_0)));
        if (Aura* boost = player->GetAura(SPELL_WELL_FED_XP_BOOST))
        {
            boost->SetMaxDuration(GetMaxDuration());
            boost->SetDuration(GetDuration());
        }
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(SPELL_WELL_FED_XP_BOOST);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_well_fed_xp_boost::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_well_fed_xp_boost::HandleRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Unsealed Wrath (talent 1310735): "Your melee attacks store a copy of your active Seal for 15 sec, stacking up to 3 times. Landing an
// attack with a different Seal consumes all stacks, giving the stored Seal its normal chance to activate once per stack." The stored copy is
// the seal's Echo aura (Echo of Fury / Command / Righteousness / Justice / Light / Wisdom, 3 stacks). A replay does what the seal does on a
// swing: Righteousness and Fury their scripted Holy hit, the others their triggered spell at the seal's own chance (Seal of Command's 7 per
// minute). Seal of the Crusader has no Echo. The rank replayed is the one that was stored; after a relog, the paladin's best known rank.
class classic_spell_pal_unsealed_wrath : public AuraScript
{
    enum SealKind : uint8 { SEAL_RIGHTEOUSNESS, SEAL_COMMAND, SEAL_JUSTICE, SEAL_LIGHT, SEAL_WISDOM, SEAL_FURY, SEAL_KIND_MAX };

    struct SealKindInfo
    {
        uint32 echo;
        std::initializer_list<uint32> ranks;   // lowest first
    };

    static SealKindInfo const& Info(uint8 kind)
    {
        static SealKindInfo const table[SEAL_KIND_MAX] =
        {
            { 1311704, { 20154, 21084, 20287, 20288, 20289, 20290, 20291, 20292, 20293 } },
            { 1311703, { 20375, 20915, 20918, 20919, 20920 } },
            { 1311705, { 20164 } },
            { 1328198, { 20165, 20347, 20348, 20349 } },
            { 1328206, { 20166, 20356, 20357 } },
            { 1311701, { 1311649, 1311656, 20163, 20419, 20421, 20422, 20423 } },
        };
        return table[kind];
    }

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        for (uint8 kind = 0; kind < SEAL_KIND_MAX; ++kind)
            if (!ValidateSpellInfo({ Info(kind).echo }))
                return false;
        return true;
    }

    // The seal aura on the paladin, and its kind
    static Aura const* ActiveSeal(Unit const* paladin, uint8& kindOut)
    {
        for (uint8 kind = 0; kind < SEAL_KIND_MAX; ++kind)
            for (uint32 sealId : Info(kind).ranks)
                if (Aura const* seal = paladin->GetAura(sealId))
                {
                    kindOut = kind;
                    return seal;
                }
        return nullptr;
    }

    uint32 StoredRank(Player const* paladin, uint8 kind) const
    {
        if (_stored[kind] && paladin->HasSpell(_stored[kind]))
            return _stored[kind];
        uint32 best = 0;
        for (uint32 sealId : Info(kind).ranks)
            if (paladin->HasSpell(sealId))
                best = sealId;
        return best;
    }

    static void Replay(Player* paladin, Unit* victim, uint8 kind, uint32 sealId)
    {
        SpellInfo const* seal = sSpellMgr->GetSpellInfo(sealId, DIFFICULTY_NONE);
        if (!seal)
            return;

        CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
        switch (kind)
        {
            case SEAL_RIGHTEOUSNESS:
                classic_spell_pal_seal_of_righteousness::Hit(paladin, victim, sealId, float(seal->GetEffect(EFFECT_0).CalcValue(paladin)), args);
                return;
            case SEAL_FURY:
                if (uint32 damageSpell = ClassicSealOfFuryDamageSpell(sealId))
                    paladin->CastSpell(victim, damageSpell, args);
                return;
            default:
                break;
        }

        SpellEffectInfo const& effect = seal->GetEffect(EFFECT_0);
        if (effect.ApplyAuraName != SPELL_AURA_PROC_TRIGGER_SPELL || !effect.TriggerSpell)
            return;

        float chance = float(seal->ProcChance);
        if (SpellProcEntry const* procEntry = sSpellMgr->GetSpellProcEntry(seal))
        {
            if (procEntry->ProcsPerMinute > 0.0f)
                chance = paladin->GetPPMProcChance(paladin->GetBaseAttackTime(BASE_ATTACK), procEntry->ProcsPerMinute, seal);
            else if (procEntry->Chance > 0.0f)
                chance = procEntry->Chance;
        }
        if (!roll_chance(chance))
            return;

        paladin->CastSpell(victim, effect.TriggerSpell, args);
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return GetTarget()->IsPlayer() && eventInfo.GetActionTarget() && eventInfo.GetActionTarget()->IsAlive() && eventInfo.GetDamageInfo()
            && eventInfo.GetDamageInfo()->GetAttackType() == BASE_ATTACK && !eventInfo.GetSpellInfo();
    }

    void HandleProc(ProcEventInfo& eventInfo)
    {
        Player* paladin = GetTarget()->ToPlayer();
        Unit* victim = eventInfo.GetActionTarget();

        uint8 activeKind = SEAL_KIND_MAX;
        Aura const* active = ActiveSeal(paladin, activeKind);
        if (!active)
            return;
        uint32 const activeSealId = active->GetId();

        // Other seals' stored copies go off, one replay per stack
        bool fullStackConsumed = false;
        for (uint8 kind = 0; kind < SEAL_KIND_MAX; ++kind)
        {
            if (kind == activeKind)
                continue;
            Aura* echo = paladin->GetAura(Info(kind).echo);
            if (!echo)
                continue;
            uint8 const stacks = echo->GetStackAmount();
            uint32 const sealId = StoredRank(paladin, kind);
            paladin->RemoveAura(echo);
            if (stacks >= 3)
                fullStackConsumed = true;
            for (uint8 i = 0; i < stacks && sealId && victim->IsAlive(); ++i)
                Replay(paladin, victim, kind, sealId);
        }

        // A consumed three-stack echo plays the same special action on live, whatever the seal.
        // SpellVisual 196473: cast kit 288274 (AnimKit 37936 = Special1H 57 at 1.25x, SoundKit 377090).
        if (fullStackConsumed)
            paladin->SendPlaySpellVisual(paladin, 196473, 0, 0, 0.0f, false);

        // Store the active seal (stacks to 3 and refreshes on its own)
        _stored[activeKind] = activeSealId;
        uint32 const echoId = Info(activeKind).echo;
        uint8 oldStacks = 0;
        if (Aura const* existing = paladin->GetAura(echoId))
            oldStacks = existing->GetStackAmount();
        paladin->CastSpell(paladin, echoId, CastSpellExtraArgs(TRIGGERED_FULL_MASK));

        // Reaching three stacks plays the shared red burst kit (model sealofblood_impact_base at attachment 19 + sound).
        if (Aura const* echo = paladin->GetAura(echoId))
            if (echo->GetStackAmount() >= 3 && oldStacks < 3)
                paladin->SendPlaySpellVisualKit(288267, 0, 0);
    }

    // The talent needs a weapon, so taking the main hand off (a swap too) drops it for a moment, and every stored copy with it
    // (wowsims/forever, MIT, docs/evidence EV-0065).
    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        for (uint8 kind = 0; kind < SEAL_KIND_MAX; ++kind)
            GetTarget()->RemoveAurasDueToSpell(Info(kind).echo);
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_pal_unsealed_wrath::HandleRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        DoCheckProc += AuraCheckProcFn(classic_spell_pal_unsealed_wrath::CheckProc);
        OnProc += AuraProcFn(classic_spell_pal_unsealed_wrath::HandleProc);
    }

    std::array<uint32, SEAL_KIND_MAX> _stored = { };
};

// Judgement of Fury (20183 20411-20414 1311650 1311655): "Unleashing this Seal's energy causes Holy damage to an enemy and taunts the
// target to attack you for 4 sec." Effect 1 (dummy) is the taunt, effect 2 (dummy) the extra threat.
// The taunt is 9970901 (serverside, SPELL_AURA_MOD_TAUNT for 4 sec): matching the threat alone left a mob on its current target, because
// the victim only changes past the 110%/130% threshold. The taunt aura fixates the mob on the paladin like Taunt and Growl, and the
// matched threat keeps it there afterwards. Taunt immune bosses ignore it.
enum ClassicPaladinJudgementOfFury
{
    SPELL_PAL_JUDGEMENT_OF_FURY_TAUNT = 9970901
};

class classic_spell_pal_judgement_of_fury : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_PAL_JUDGEMENT_OF_FURY_TAUNT });
    }

    void HandleTaunt(SpellEffIndex /*effIndex*/)
    {
        Creature* target = Object::ToCreature(GetHitUnit());
        Unit* paladin = GetCaster()->ToUnit();
        if (!target || !paladin || !target->CanHaveThreatList())
            return;

        target->GetThreatManager().MatchUnitThreatToHighestThreat(paladin);
        paladin->CastSpell(target, SPELL_PAL_JUDGEMENT_OF_FURY_TAUNT, CastSpellExtraArgs(TRIGGERED_FULL_MASK)
            .SetTriggeringSpell(GetSpell())
            .AddSpellMod(SPELLVALUE_DURATION, 4 * IN_MILLISECONDS));
    }

    // effect 2 has no implicit target, so it runs once in hit mode against the judged unit
    void HandleThreat(SpellEffIndex /*effIndex*/)
    {
        Creature* target = Object::ToCreature(GetExplTargetUnit());
        Unit* paladin = GetCaster()->ToUnit();
        if (target && paladin && target->CanHaveThreatList())
            target->GetThreatManager().AddThreat(paladin, float(GetEffectValue()), GetSpellInfo(), true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_judgement_of_fury::HandleTaunt, EFFECT_1, SPELL_EFFECT_DUMMY);
        OnEffectHit += SpellEffectFn(classic_spell_pal_judgement_of_fury::HandleThreat, EFFECT_2, SPELL_EFFECT_DUMMY);
    }
};

// 26573, 20116, 20922, 20923, 20924 - Consecration (Classic 1.60, official dungeon sniff): the cast puts a 1 sec periodic dummy on the
// paladin for 8 sec and creates area trigger 41311-41316 at his feet (no data on our server); each tick the official server casts the
// rank's Consecration damage (1280345-1280349) at the consecrated spot, hitting the enemies standing in it.
// Forever.VanillaAoE = 1: each tick does the vanilla damage instead (ClassicVanillaAoe.h): effect 0 for 0, effect 1 (the one with
// the spell power) for the vanilla tick, on every enemy in it.
class classic_spell_pal_consecration : public AuraScript
{
    static uint32 TickSpell(uint32 spellId)
    {
        return ClassicVanillaAoe::ConsecrationTickSpell(spellId);
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return TickSpell(spellInfo->Id) && ValidateSpellInfo({ TickSpell(spellInfo->Id) });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        _center = GetUnitOwner()->GetPosition();
    }

    void HandleTick(AuraEffect const* aurEff)
    {
        PreventDefaultAction();
        Unit* paladin = GetUnitOwner();
        CastSpellExtraArgs args(aurEff);
        if (sWorld->getBoolConfig(CONFIG_FOREVER_VANILLA_AOE))
        {
            if (ClassicVanillaAoe::ConsecrationRank const* rank = ClassicVanillaAoe::FindConsecrationRank(GetId()))
            {
                args.AddSpellMod(SPELLVALUE_BASE_POINT0, 0);
                args.AddSpellMod(SPELLVALUE_BASE_POINT1, rank->VanillaTick);
            }
        }
        paladin->CastSpell(_center, TickSpell(GetId()), args);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_pal_consecration::HandleApply, EFFECT_2, SPELL_AURA_PERIODIC_DUMMY, AURA_EFFECT_HANDLE_REAL);
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_pal_consecration::HandleTick, EFFECT_2, SPELL_AURA_PERIODIC_DUMMY);
    }

    Position _center;
};

// 1280345-1280349 - Consecration tick (Forever): "the first 4 enemies" take effect 1, the bigger hit with the spell power; every
// enemy in it takes effect 0. The client data has no target cap on effect 1, so every enemy took both hits. Forever.VanillaAoE = 1
// keeps vanilla (effect 1 is the vanilla tick on every enemy, effect 0 is 0).
class classic_spell_pal_consecration_tick : public SpellScript
{
    static constexpr uint32 FULL_HIT_TARGETS = 4;

    void HandleFullHit(SpellEffIndex effIndex)
    {
        if (sWorld->getBoolConfig(CONFIG_FOREVER_VANILLA_AOE))
            return;

        if (_fullHits < FULL_HIT_TARGETS)
            ++_fullHits;
        else
            PreventHitDefaultEffect(effIndex);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pal_consecration_tick::HandleFullHit, EFFECT_1, SPELL_EFFECT_ANY);
    }

    uint32 _fullHits = 0;
};

// 15286 - Vampiric Embrace (vanilla, VMaNGOS UnitAuraProcHandler): a debuff on the enemy. Shadow damage the priest deals to it
// heals the priest's party (15290, the priest included) for effect 0's share of the damage. The retail script treated it as a self buff
// and made the debuffed enemy cast the heal.
// WoW Forever hotfix of 16 Nov 2026 (live push 114093): "causes all party members to be healed for $s1% of any Shadow spell damage you
// deal ... You receive $s2% increased healing on yourself from this effect." Effect 0 went from 20 to 10 and a new effect 1 (record
// 1372611) carries 100: the priest heals for twice the party's share. The priest's raise rides on the heal's cast as its custom value
// (classic_spell_pri_vampiric_embrace_heal). Credit: Everlake (buildthehomelab, GPL-3) ported the hotfix first.
// WoW Forever: Spirit Tap 15270 "Gives you a $m1% chance ... after killing a non-trivial target or when an enemy afflicted by your Vampiric
// Embrace dies": the second part has no proc flag, so when the debuffed enemy dies, a priest with the talent gets 15271 without a roll,
// whoever made the kill (tooltip; wowsims/forever, MIT, sim/priest/talents_shadow.go; no log reading).
class classic_spell_pri_vampiric_embrace : public AuraScript
{
    static constexpr uint32 SPELL_VAMPIRIC_EMBRACE_HEAL = 15290;
    static constexpr uint32 SPELL_SPIRIT_TAP = 15270;
    static constexpr uint32 SPELL_SPIRIT_TAP_BUFF = 15271;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_VAMPIRIC_EMBRACE_HEAL, SPELL_SPIRIT_TAP_BUFF });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_DEATH || GetTarget()->IsCritter())
            return;

        Unit* priest = GetCaster();
        if (priest && priest->IsAlive() && priest->HasAura(SPELL_SPIRIT_TAP))
            priest->CastSpell(priest, SPELL_SPIRIT_TAP_BUFF, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        DamageInfo const* damageInfo = eventInfo.GetDamageInfo();
        return damageInfo && damageInfo->GetDamage() && eventInfo.GetActor() && eventInfo.GetActor()->GetGUID() == GetCasterGUID();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* priest = eventInfo.GetActor();
        int32 heal = std::max<int32>(1, CalculatePct(int32(eventInfo.GetDamageInfo()->GetDamage()), aurEff->GetAmount()));

        CastSpellExtraArgs args(aurEff);
        args.AddSpellMod(SPELLVALUE_BASE_POINT0, heal);
        // the custom value is read back as the same type (SpellEffectValue, a double): it was stored as AuraEffect::GetAmount's double
        // and read as int32, a std::any_cast that never matches, so the priest got the party's share without the raise (trevaine,
        // 12-05: "the 100% increase value that the priest is supposed to receive is missing")
        if (AuraEffect const* selfBonus = GetAura()->GetEffect(EFFECT_1); selfBonus && selfBonus->GetAmount() > 0)
            args.SetCustomArg(SpellEffectValue(selfBonus->GetAmount()));
        priest->CastSpell(priest, SPELL_VAMPIRIC_EMBRACE_HEAL, args);
    }

    // Effect 1 (live push 114093) is a second dummy aura with no spell to fire: it only carries the priest's raise, which HandleProc
    // reads. Left to the default handler it logged "does not have triggered spell" on every Shadow hit (3,397 lines on dev 12-19).
    void HandleSelfBonusProc(AuraEffect const* /*aurEff*/, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_pri_vampiric_embrace::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_pri_vampiric_embrace::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
        OnEffectProc += AuraEffectProcFn(classic_spell_pri_vampiric_embrace::HandleSelfBonusProc, EFFECT_1, SPELL_AURA_DUMMY);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_pri_vampiric_embrace::HandleRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 15290 - Vampiric Embrace (heal): heals the priest's party for the share 15286 puts in its base points. The priest, who casts it, gets
// that share raised by the percent 15286's effect 1 passes along as the cast's custom value (live 100: twice the share).
class classic_spell_pri_vampiric_embrace_heal : public SpellScript
{
    void HandleHeal(SpellEffIndex /*effIndex*/)
    {
        if (GetHitUnit() != GetCaster())
            return;

        if (SpellEffectValue const* selfBonusPct = std::any_cast<SpellEffectValue>(&GetSpell()->m_customArg))
            SetEffectValue(GetEffectValue() + CalculatePct(GetEffectValue(), *selfBonusPct));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_pri_vampiric_embrace_heal::HandleHeal, EFFECT_0, SPELL_EFFECT_HEAL);
    }
};

// WoW Forever: Moonshadow Stave 22458, "Harmful spell casts have a chance to deal 91 Arcane or Shadow damage". The aura 1300435 is a dummy
// with no spell to fire, so it did nothing. It rolls once for each enemy a harmful spell lands on (a damage-free debuff or Hurricane's
// cast included); damage over time ticks, misses, helpful casts, melee and spells fired as a proc (Hurricane's waves) never roll it, and
// its 10 ms cooldown lets one cast proc it once. Aura::CalcProcChance prices the row's 1.5 a minute on the cast time. Each proc fires
// Shadow 1300437 or Arcane 1300438, one in two each, at the target (165 Shadow, 194 Arcane of 359; wowsims/forever, MIT, docs/evidence
// EV-0115).
// WoW Forever dungeon set procs that roll on spell casts (Crusader's Wrath 450625, The Furious Storm 450626, Nature's Bounty 450608,
// Vestments of the Devout 450576): only a cast that costs mana rolls, on the global cooldown or off it (Judgement, Holy Shield, seals,
// Counterspell); a free one rolls nothing (Swift Judgement 0 of 65, Water Shield 0 of 75, Evocation 0 of 91). White swings roll as their
// rows say (wowsims/forever, MIT, docs/evidence EV-0144). PROC_ATTR_REQ_POWER_COST would refuse the swings too.
class classic_spell_item_set_proc_mana_cast : public AuraScript
{
protected:
    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Spell const* procSpell = eventInfo.GetProcSpell();
        if (!procSpell)
            return true;
        return std::ranges::any_of(procSpell->GetPowerCost(), [](SpellPowerCost const& cost) { return cost.Power == POWER_MANA && cost.Amount > 0; });
    }

public:
    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_set_proc_mana_cast::CheckProc);
    }
};

// 450608 - Nature's Bounty (Wildheart Raiment 5-piece, Feralheart Raiment reissue 4-piece): a dummy that fired nothing. A spell cast
// that costs mana restores mana (27782), 1 a minute on the cast time (64 of 2,827 casts, measured); a landed white swing gives 27784
// and a melee hit taken 10 rage (27783), whose rates are unmeasured and take the same row (wowsims/forever, MIT, EV-0144,
// sim/common/forever/items_sets.go).
class classic_spell_item_natures_bounty : public classic_spell_item_set_proc_mana_cast
{
    static constexpr uint32 SPELL_NATURES_BOUNTY_MANA = 27782;
    static constexpr uint32 SPELL_NATURES_BOUNTY_RAGE = 27783;
    static constexpr uint32 SPELL_NATURES_BOUNTY_ENERGY = 27784;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_NATURES_BOUNTY_MANA, SPELL_NATURES_BOUNTY_RAGE, SPELL_NATURES_BOUNTY_ENERGY });
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* druid = GetTarget();
        uint32 spellId = SPELL_NATURES_BOUNTY_MANA;
        if (eventInfo.GetTypeMask() & PROC_FLAG_DEAL_MELEE_SWING)
            spellId = SPELL_NATURES_BOUNTY_ENERGY;
        else if (eventInfo.GetTypeMask() & (PROC_FLAG_TAKE_MELEE_SWING | PROC_FLAG_TAKE_MELEE_ABILITY))
            spellId = SPELL_NATURES_BOUNTY_RAGE;
        druid->CastSpell(druid, spellId, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        classic_spell_item_set_proc_mana_cast::Register();
        OnEffectProc += AuraEffectProcFn(classic_spell_item_natures_bounty::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 24574 - Brittle Armor (Zandalarian Hero Badge 19948 on use): "Increases your armor by 2000 and defense skill by 30 for 20 sec. Every time
// you take melee or ranged damage, this bonus is reduced by 200 armor and 3 defense." The on-use row puts on the hit listener (24590, whose
// script spell_item_brittle_armor takes a stack off) and triggers 29284, which the client does not have, so the 10-stack buff 24575 never
// went on and the badge gave nothing. The cast now applies it at its 10 stacks (wowsims/forever, MIT, tools/database/overrides/
// hand_triggers.go, tooltip).
class classic_spell_item_zandalarian_hero_badge : public SpellScript
{
    static constexpr uint32 SPELL_BRITTLE_ARMOR_BUFF = 24575;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_BRITTLE_ARMOR_BUFF });
    }

    void HandleAfterCast()
    {
        Unit* caster = GetCaster();
        caster->CastSpell(caster, SPELL_BRITTLE_ARMOR_BUFF, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        if (Aura* buff = caster->GetAura(SPELL_BRITTLE_ARMOR_BUFF, caster->GetGUID()))
            buff->SetStackAmount(uint8(buff->GetSpellInfo()->StackAmount ? buff->GetSpellInfo()->StackAmount : 10));
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_item_zandalarian_hero_badge::HandleAfterCast);
    }
};

// 28849 - Totem of Flowing Water 23005: "Regain up to $28850s1 mana each time you cast Lesser Healing Wave." The aura is a dummy that fired
// nothing, and its class mask names bit 5 of the shaman family, under which no spell is filed; Lesser Healing Wave is bit 7 (spell_proc row,
// sql 2026_11_19_57). Each cast restores 28850's mana (wowsims/forever, MIT, tools/database/overrides/spell_overrides.go, tooltip).
class classic_spell_item_totem_of_flowing_water : public AuraScript
{
    static constexpr uint32 SPELL_FLOWING_WATER_MANA = 28850;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_FLOWING_WATER_MANA });
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
        GetTarget()->CastSpell(GetTarget(), SPELL_FLOWING_WATER_MANA, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_spell_item_totem_of_flowing_water::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 17350 - Argent Defender: "Has a chance when struck in combat", about twice as likely when an Undead strikes (its second effect, a dummy
// of 2). The spell_proc row prices 1 a minute on the attacker's swing interval, the Undead rate; any other attacker passes half the time,
// 0.5 a minute, both behind the client's 20 s cooldown (wowsims/forever, MIT, docs/evidence EV-0126).
class classic_spell_item_argent_defender : public AuraScript
{
    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Unit* attacker = eventInfo.GetActor();
        if (attacker && attacker->GetCreatureType() == CREATURE_TYPE_UNDEAD)
            return true;
        return roll_chance(50);
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_argent_defender::CheckProc);
    }
};

// The client's area groups behind the tooltips' "in Strongholds and Cities", "in Wasteland areas" and "in Haunted areas".
enum ItemAreaGroups
{
    AREA_GROUP_WASTELAND            = 9163,
    AREA_GROUP_HAUNTED              = 9202,
    AREA_GROUP_STRONGHOLDS_CITIES   = 9326
};

static bool IsInAreaGroup(WorldObject const* object, uint32 areaGroupId)
{
    std::vector<uint32> const areas = sDB2Manager.GetAreasForGroup(areaGroupId);
    return std::any_of(areas.begin(), areas.end(), [areaId = object->GetAreaId()](uint32 groupArea) { return DB2Manager::IsInArea(areaId, groupArea); });
}

// Procs whose "chance is doubled in" some kinds of area: 20847 The Lion Horn of Stormwind (14557, 5%) and 23689 Heroism (Darkmoon Card:
// Heroism 19287, 2 a minute) in Strongholds and Cities, 8397 Uther's Light (Uther's Strength 11302, 2%) in Wasteland and Haunted areas. The
// client's chance, or the spell_proc row, is the doubled one, so half of the procs are dropped anywhere else (wowsims/forever, MIT,
// docs/rulings R-0057, docs/evidence EV-0291).
template <uint32... AreaGroups>
class classic_spell_item_area_doubled_proc : public AuraScript
{
    bool CheckProc(ProcEventInfo& /*eventInfo*/)
    {
        return (IsInAreaGroup(GetTarget(), AreaGroups) || ...) || roll_chance(50);
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_area_doubled_proc::CheckProc);
    }
};

// 10373, 16549, 18107, 18206, 1300185 - Fatal Wound / Wound (Pendulum of Doom 9425, Blackhand Doomsaw 12583, Gut Ripper 2164, Diabolic Skiver
// 9475, Deathblow 10628): "Deals $s2% increased damage to targets below $s3% health." Both are dummies that nothing read, so the bonus never
// landed. A hit on a target below the third effect's health percent deals the second effect's percent more (wowsims/forever, MIT,
// sim/common/forever/items_weapons.go, EV-0136).
class classic_spell_item_fatal_wound : public SpellScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    void CalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (!victim)
            return;

        int32 const healthPct = GetEffectInfo(EFFECT_2).CalcValueAsInt(GetCaster());
        if (healthPct > 0 && victim->HealthBelowPct(float(healthPct)))
            AddPct(pctMod, GetEffectInfo(EFFECT_1).CalcValueAsInt(GetCaster()));
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_fatal_wound::CalcDamage);
    }
};

// Weapon procs that "deal $s2 times as much damage" to one kind of enemy, the multiplier being a second effect, a dummy, that nothing read:
// Drain Life 16414 and Corpse Eater 1299869 (health leech) and Smite 1299631 against Undead, Lightning Bolt 1292851 against Mechanical,
// Holy Cleaver 1293787 against Undead and boars ("Swine"), Blazewind Blast 1282503 against wolves. Blazewind Blast's tooltip also names
// Worgen, who are humanoids with no family to tell them apart, so only wolves get it (wowsims/forever, MIT, tools/database/overrides/
// spell_overrides.go, VersusBonuses). Raid weapons from the same list: Soulrip 1307288 (Soulrip Staff) against Undead, Light in the Dark
// 1307940 (Abysswalker Greathammer) against Undead and Demons, Skyshatter 1307696 (Secare'alas) against Dragonkin, Rotcleaver 1306622
// against Undead. The "Plants" and "Winged enemies" of the last two are no creature type or family, so they get nothing.
class classic_spell_item_versus_bonus : public SpellScript
{
    static bool IsFamily(Unit const* victim, CreatureFamily family)
    {
        Creature const* creature = victim->ToCreature();
        return creature && creature->GetCreatureTemplate()->family == family;
    }

    static bool HasBonusAgainst(uint32 spellId, Unit const* victim)
    {
        switch (spellId)
        {
            case 16414:   // Drain Life
            case 1299869: // Corpse Eater
            case 1299631: // Smite
            case 1307288: // Soulrip
            case 1306622: // Rotcleaver
                return victim->GetCreatureType() == CREATURE_TYPE_UNDEAD;
            case 1307940: // Light in the Dark
                return victim->GetCreatureType() == CREATURE_TYPE_UNDEAD || victim->GetCreatureType() == CREATURE_TYPE_DEMON;
            case 1307696: // Skyshatter
                return victim->GetCreatureType() == CREATURE_TYPE_DRAGONKIN;
            case 1292851: // Lightning Bolt
                return victim->GetCreatureType() == CREATURE_TYPE_MECHANICAL;
            case 1293787: // Holy Cleaver
                return victim->GetCreatureType() == CREATURE_TYPE_UNDEAD || IsFamily(victim, CREATURE_FAMILY_BOAR);
            case 1282503: // Blazewind Blast
                return IsFamily(victim, CREATURE_FAMILY_WOLF);
            default:
                return false;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_1 } });
    }

    void CalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (!victim || !HasBonusAgainst(GetSpellInfo()->Id, victim))
            return;

        float const multiplier = float(GetEffectInfo(EFFECT_1).CalcValue(GetCaster()));
        if (multiplier > 1.0f)
            pctMod *= multiplier;
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_versus_bonus::CalcDamage);
    }
};

// 1320269 - Toofbreak (Toofbreaker 286430): "Deals $s2 times as much damage if the target is facing you." The multiplier is a dummy nothing
// read (wowsims/forever, MIT, sim/common/shared/shared_utils.go).
class classic_spell_item_toofbreak : public SpellScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_1 } });
    }

    void CalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (!victim || !victim->isInFront(GetCaster()))
            return;

        float const multiplier = float(GetEffectInfo(EFFECT_1).CalcValue(GetCaster()));
        if (multiplier > 1.0f)
            pctMod *= multiplier;
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_toofbreak::CalcDamage);
    }
};

// 14118 - Rend (Dragonkin): "Deals $s2 times as much damage to Dragonkin." 1300787 - Rend (Barman Shanker 12791): "Deals $s2 times as much
// damage if applied while behind the target." Each bleed's second effect is a dummy aura with the multiplier that nothing read. Where the
// rogue stood is taken when the bleed goes on (and again when it is put on afresh), as the tooltip says; the Dragonkin check is per tick
// (wowsims/forever, MIT, sim/common/forever/items_weapons.go, EV-0146). 1308463 - Split (Amalgamation Splitter 280207) is the other way round:
// "if applied while in front of the target".
class classic_spell_item_rend_bonus : public AuraScript
{
    static constexpr uint32 SPELL_REND_DRAGONKIN = 14118;
    static constexpr uint32 SPELL_REND_FROM_BEHIND = 1300787;
    static constexpr uint32 SPELL_SPLIT_FROM_FRONT = 1308463;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_1 } });
    }

    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& /*amount*/, bool& /*canBeRecalculated*/)
    {
        Unit* caster = GetCaster();
        Unit* owner = GetUnitOwner();
        _fromBehind = caster && owner && !owner->isInFront(caster);
    }

    void CalcDamage(AuraEffect const* /*aurEff*/, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (!victim)
            return;

        bool bonus = false;
        switch (GetId())
        {
            case SPELL_REND_DRAGONKIN:
                bonus = victim->GetCreatureType() == CREATURE_TYPE_DRAGONKIN;
                break;
            case SPELL_REND_FROM_BEHIND:
                bonus = _fromBehind;
                break;
            case SPELL_SPLIT_FROM_FRONT:
                bonus = !_fromBehind;
                break;
            default:
                break;
        }
        if (!bonus)
            return;

        float const multiplier = float(GetEffectInfo(EFFECT_1).CalcValue(GetCaster()));
        if (multiplier > 1.0f)
            pctMod *= multiplier;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_rend_bonus::CalcAmount, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
        DoEffectCalcDamageAndHealing += AuraEffectCalcDamageFn(classic_spell_item_rend_bonus::CalcDamage, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
    }

    bool _fromBehind = false;
};

// 1293881 - Pendulum of Doom (Pendulum of Doom 9425, equip): "Each swing alternates your attack speed between $1293885s1% faster and
// $1293886s1% slower." The equip aura is a melee haste aura of 0 that procs on each swing, and the two buffs only show the state (a dummy
// with the percent, and the removal of the other buff); nothing turned a swing into the next state, so the axe swung at its plain speed.
// Each swing now puts on the other buff and sets the haste to it: +100% after a slow swing, -50% after a fast one, which comes out at the
// plain speed over two swings (0.5 and 1.5 of the weapon's time). The 10 s periodic dummy puts the axe back to its plain speed once the
// wearer is out of combat, so a fight never opens on the slow swing.
class classic_spell_item_pendulum_of_doom : public AuraScript
{
    static constexpr uint32 SPELL_PENDULUM_FAST = 1293885;
    static constexpr uint32 SPELL_PENDULUM_SLOW = 1293886;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_PENDULUM_FAST, EFFECT_0 }, { SPELL_PENDULUM_SLOW, EFFECT_0 } });
    }

    static int32 StateHaste(uint32 spellId)
    {
        int32 const pct = sSpellMgr->AssertSpellInfo(spellId, DIFFICULTY_NONE)->GetEffect(EFFECT_0).CalcValueAsInt();
        return spellId == SPELL_PENDULUM_SLOW ? -pct : pct;
    }

    void SetState(uint32 spellId)
    {
        Unit* wielder = GetTarget();
        if (spellId)
            wielder->CastSpell(wielder, spellId, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringAura(GetEffect(EFFECT_0)));
        else
        {
            wielder->RemoveAurasDueToSpell(SPELL_PENDULUM_FAST, wielder->GetGUID());
            wielder->RemoveAurasDueToSpell(SPELL_PENDULUM_SLOW, wielder->GetGUID());
        }

        if (AuraEffect* haste = GetEffect(EFFECT_0))
            haste->ChangeAmount(spellId ? StateHaste(spellId) : 0);
    }

    void HandleProc(AuraEffect const* /*aurEff*/, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
        Unit* wielder = GetTarget();
        SetState(wielder->HasAura(SPELL_PENDULUM_FAST, wielder->GetGUID()) ? SPELL_PENDULUM_SLOW : SPELL_PENDULUM_FAST);
    }

    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        AuraEffect const* haste = GetEffect(EFFECT_0);
        if (haste && haste->GetAmountAsInt() != 0 && !GetTarget()->IsInCombat())
            SetState(0);
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(SPELL_PENDULUM_FAST, GetTarget()->GetGUID());
        GetTarget()->RemoveAurasDueToSpell(SPELL_PENDULUM_SLOW, GetTarget()->GetGUID());
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_spell_item_pendulum_of_doom::HandleProc, EFFECT_0, SPELL_AURA_MOD_MELEE_HASTE_3);
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_item_pendulum_of_doom::HandlePeriodic, EFFECT_1, SPELL_AURA_PERIODIC_DUMMY);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_pendulum_of_doom::HandleRemove, EFFECT_0, SPELL_AURA_MOD_MELEE_HASTE_3,
            AURA_EFFECT_HANDLE_REAL);
    }
};

class classic_spell_item_moonshadow_stave : public AuraScript
{
    static constexpr uint32 SPELL_MOONSHADOW_SHADOW = 1300437;
    static constexpr uint32 SPELL_MOONSHADOW_ARCANE = 1300438;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_MOONSHADOW_SHADOW, SPELL_MOONSHADOW_ARCANE });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Spell const* procSpell = eventInfo.GetProcSpell();
        Unit* target = eventInfo.GetActionTarget();
        return procSpell && !procSpell->IsTriggered() && target && target != eventInfo.GetActor();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        eventInfo.GetActor()->CastSpell(eventInfo.GetActionTarget(), urand(0, 1) ? SPELL_MOONSHADOW_SHADOW : SPELL_MOONSHADOW_ARCANE,
            CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_moonshadow_stave::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_moonshadow_stave::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1308128 - Prism of Duality (trinket 278304): "Chance on harmful spellcast to deal $1308132s1 Nature or Arcane damage." The aura is a
// dummy that fired nothing; this fires Nature 1308131 or Arcane 1308132 at the target, one in two each. The spell_proc row sets 2.8 a
// minute on damaging harmful spells (wowsims/forever, MIT, b493565a7). Its "times as much damage to Elves" is left out: elves are no
// creature type or family the server knows.
class classic_spell_item_prism_of_duality : public AuraScript
{
    static constexpr uint32 SPELL_PRISM_NATURE = 1308131;
    static constexpr uint32 SPELL_PRISM_ARCANE = 1308132;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_PRISM_NATURE, SPELL_PRISM_ARCANE });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Spell const* procSpell = eventInfo.GetProcSpell();
        Unit* target = eventInfo.GetActionTarget();
        return procSpell && !procSpell->IsTriggered() && target && target != eventInfo.GetActor();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        eventInfo.GetActor()->CastSpell(eventInfo.GetActionTarget(), urand(0, 1) ? SPELL_PRISM_NATURE : SPELL_PRISM_ARCANE,
            CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_prism_of_duality::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_prism_of_duality::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// High Alert follows the map: recalculated when entering or leaving a battleground
class classic_player_high_alert_map : public PlayerScript
{
public:
    classic_player_high_alert_map() : PlayerScript("classic_player_high_alert_map") { }

    void OnMapChanged(Player* player) override
    {
        if (AuraEffect* highAlert = player->GetAuraEffect(1225477, EFFECT_0))
            highAlert->RecalculateAmount();
    }
};

// 5217 - Tiger's Fury (Classic 1.60): a dummy aura, effect 0 = 15, "increases physical damage done by 15% for 6 sec". Applied to melee
// swings and physical abilities; the periodic hook carries no school, so bleeds are left alone.
class classic_unit_tigers_fury : public UnitScript
{
public:
    classic_unit_tigers_fury() : UnitScript("classic_unit_tigers_fury") { }

    static constexpr uint32 SPELL_TIGERS_FURY = 5217;

    static void Apply(Unit* attacker, uint32& damage)
    {
        if (!attacker || !damage || attacker->GetClass() != CLASS_DRUID)
            return;

        if (AuraEffect const* fury = attacker->GetAuraEffect(SPELL_TIGERS_FURY, EFFECT_0))
            damage = AddPct(damage, fury->GetAmount());
    }

    void ModifyMeleeDamage(Unit* /*target*/, Unit* attacker, uint32& damage) override
    {
        Apply(attacker, damage);
    }

    void ModifySpellDamageTaken(Unit* /*target*/, Unit* attacker, int32& damage, SpellInfo const* spellInfo) override
    {
        if (!spellInfo || damage <= 0 || !(spellInfo->GetSchoolMask() & SPELL_SCHOOL_MASK_NORMAL))
            return;

        uint32 value = uint32(damage);
        Apply(attacker, value);
        damage = int32(value);
    }
};

// 1216997 - Unflinching Morale (Grand Marshal's and High Warlord's weapons, equip): "Reduces all damage taken from players and their pets by
// $s2%. This effect cannot be combined from multiple sources." The aura is a dummy of 5 (the client has no second effect; the tooltip's
// $s2 reads the first) and nothing read it, so the rank 14 weapons gave no damage cut. Damage from a player, or from a pet, guardian or
// totem a player owns, is cut by the aura's amount before armor and resistances; two of the weapons give one cut.
class classic_unit_unflinching_morale : public UnitScript
{
public:
    classic_unit_unflinching_morale() : UnitScript("classic_unit_unflinching_morale") { }

    static constexpr uint32 SPELL_UNFLINCHING_MORALE = 1216997;

    template <typename T>
    static void Apply(Unit const* target, Unit const* attacker, T& damage)
    {
        if (!target || !attacker || !damage || !attacker->GetCharmerOrOwnerPlayerOrPlayerItself())
            return;

        AuraEffect const* morale = target->GetAuraEffect(SPELL_UNFLINCHING_MORALE, EFFECT_0);
        if (!morale || morale->GetAmountAsInt() <= 0)
            return;

        damage = T(CalculatePct(damage, 100 - std::min(morale->GetAmountAsInt(), 100)));
    }

    void ModifyMeleeDamage(Unit* target, Unit* attacker, uint32& damage) override
    {
        Apply(target, attacker, damage);
    }

    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        Apply(target, attacker, damage);
    }

    void ModifyPeriodicDamageAurasTick(Unit* target, Unit* attacker, uint32& damage) override
    {
        Apply(target, attacker, damage);
    }
};

// Tauren racial Cultivation (1.60): "Cultivate a nearby herb, growing a duplicate you can harvest without requiring Herbalism skill.
// Each herb may only be cultivated once." Official sniffs (2026-09-28, 2026-10-01): the spellbook spell 20552 (instant, dummy on game
// objects within 5 yd) makes the server start 1312643 (3 sec cast) on the herb; when it completes a duplicate herb appears on the same
// spot, created by the player: same model and loot, lock 4522 = key spell 1312650 (open lock without skill, the player does not know
// it; Player allows lock key spells of the target). Live twins are in the world DB (657380 Silverleaf ... 657460 Briarthorn); herbs
// without one get a made-up twin at 7900000 + herb (2026_12_18_41_world_forever_cultivation_live_twins.sql). A twin is found by
// model + loot.
namespace ClassicCultivation
{
    static constexpr uint32 SPELL_CULTIVATE_HERB = 1312643;
    static constexpr uint32 LOCK_CULTIVATED_HERB = 4522;
    static constexpr float SEARCH_RANGE = 5.0f;
    static constexpr Seconds TWIN_DURATION = 5min;
    static constexpr Seconds HERB_COOLDOWN = 15min;    // "each herb may only be cultivated once" (until it has been picked and regrown)

    static bool IsHerbalismLock(uint32 lockId)
    {
        LockEntry const* lock = sLockStore.LookupEntry(lockId);
        if (!lock)
            return false;
        for (uint8 i = 0; i < MAX_LOCK_CASE; ++i)
            if (lock->Type[i] == LOCK_KEY_SKILL && lock->Index[i] == LOCKTYPE_HERBALISM)
                return true;
        return false;
    }

    // herb (model, loot) -> twin entry
    static uint32 GetTwinEntry(GameObjectTemplate const* herb)
    {
        static std::unordered_map<uint64, uint32> const twins = []
        {
            std::unordered_map<uint64, uint32> map;
            for (auto const& [entry, goInfo] : sObjectMgr->GetGameObjectTemplates())
            {
                if (goInfo.type != GAMEOBJECT_TYPE_CHEST || goInfo.chest.open != LOCK_CULTIVATED_HERB)
                    continue;

                // an object GUID holds 23 bits of entry: a twin above that would reach the client as another (unknown) entry
                if (entry > 0x7FFFFF)
                {
                    TC_LOG_ERROR("sql.sql", "Cultivation: gameobject_template {} (lock {}) has an entry above 8388607 and is not used", entry,
                        LOCK_CULTIVATED_HERB);
                    continue;
                }

                // the live twins (657380 and up) and our made-up ones (7900000 + herb) never share model and loot, but if two
                // ever did, the lowest entry wins so the pick does not depend on the map's order
                auto [itr, added] = map.emplace(uint64(goInfo.displayId) << 32 | goInfo.chest.chestLoot, entry);
                if (!added && entry < itr->second)
                    itr->second = entry;
            }
            return map;
        }();
        if (!herb || herb->type != GAMEOBJECT_TYPE_CHEST || !IsHerbalismLock(herb->chest.open))
            return 0;
        auto itr = twins.find(uint64(herb->displayId) << 32 | herb->chest.chestLoot);
        return itr != twins.end() ? itr->second : 0;
    }

    static std::unordered_map<ObjectGuid, TimePoint> CultivatedHerbs;
    static std::mutex CultivatedHerbsLock;

    static bool WasCultivated(ObjectGuid const& herb)
    {
        std::lock_guard<std::mutex> guard(CultivatedHerbsLock);
        auto itr = CultivatedHerbs.find(herb);
        if (itr == CultivatedHerbs.end())
            return false;
        if (GameTime::Now() - itr->second < HERB_COOLDOWN)
            return true;
        CultivatedHerbs.erase(itr);
        return false;
    }

    static void MarkCultivated(ObjectGuid const& herb)
    {
        std::lock_guard<std::mutex> guard(CultivatedHerbsLock);
        CultivatedHerbs[herb] = GameTime::Now();
    }

    static bool CanCultivate(GameObject const* go)
    {
        return go && go->isSpawned() && go->GetGoState() == GO_STATE_READY && !go->GetOwnerGUID()
            && GetTwinEntry(go->GetGOInfo()) && !WasCultivated(go->GetGUID());
    }

    static GameObject* FindHerb(Unit* caster)
    {
        std::list<GameObject*> objects;
        Trinity::AllWorldObjectsInRange check(caster, SEARCH_RANGE);
        Trinity::GameObjectListSearcher<Trinity::AllWorldObjectsInRange> searcher(caster, objects, check);
        Cell::VisitGridObjects(caster, searcher, SEARCH_RANGE);
        GameObject* best = nullptr;
        for (GameObject* go : objects)
            if (CanCultivate(go) && (!best || caster->GetExactDist2dSq(go) < caster->GetExactDist2dSq(best)))
                best = go;
        return best;
    }
}

// 20552 - Cultivation (Tauren racial, spellbook): starts Cultivate (1312643) on the nearest herb within 5 yd
class classic_spell_tauren_cultivation : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicCultivation::SPELL_CULTIVATE_HERB });
    }

    SpellCastResult CheckCast()
    {
        return ClassicCultivation::FindHerb(GetCaster()) ? SPELL_CAST_OK : SPELL_FAILED_NO_VALID_TARGETS;
    }

    void HandleAfterCast()
    {
        // 20552 and 1312643 share spell category 2578 (15 min category cooldown), and 20552 has just started it, so Cultivate
        // must ignore that cooldown or it always fails with "not ready" (the cooldown ran, no herb grew)
        if (GameObject* herb = ClassicCultivation::FindHerb(GetCaster()))
            GetCaster()->CastSpell(herb, ClassicCultivation::SPELL_CULTIVATE_HERB,
                CastSpellExtraArgs(TriggerCastFlags(TRIGGERED_IGNORE_GCD | TRIGGERED_IGNORE_SPELL_AND_CATEGORY_CD)));
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_tauren_cultivation::CheckCast);
        AfterCast += SpellCastFn(classic_spell_tauren_cultivation::HandleAfterCast);
    }
};

// 1312643 - Cultivate: the herb's twin grows on the same spot, for the caster only
class classic_spell_tauren_cultivate_herb : public SpellScript
{
    SpellCastResult CheckCast()
    {
        GameObject* herb = GetExplTargetGObj();
        return ClassicCultivation::CanCultivate(herb) ? SPELL_CAST_OK : SPELL_FAILED_BAD_TARGETS;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* caster = GetCaster()->ToPlayer();
        GameObject* herb = GetHitGObj();
        if (!caster || !ClassicCultivation::CanCultivate(herb))
            return;

        uint32 twinEntry = ClassicCultivation::GetTwinEntry(herb->GetGOInfo());
        GameObject* twin = GameObject::CreateGameObject(twinEntry, herb->GetMap(), *herb, herb->GetLocalRotation(), 255, GO_STATE_READY);
        if (!twin)
            return;

        ClassicCultivation::MarkCultivated(herb->GetGUID());
        PhasingHandler::InheritPhaseShift(twin, caster);
        twin->SetPrivateObjectOwner(caster->GetGUID());
        twin->SetRespawnTime(ClassicCultivation::TWIN_DURATION.count());
        caster->AddGameObject(twin);
        herb->GetMap()->AddToMap(twin);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_tauren_cultivate_herb::CheckCast);
        OnEffectHitTarget += SpellEffectFn(classic_spell_tauren_cultivate_herb::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Classic 1.60 (client 70374) warrior talent Gore Drinker 1323967: "Your Enrage, Berserker Rage, Bloodrage, Death Wish, and Bloodthirst
// abilities cause your next $m1 melee attacks to restore ${$s2}.1% of your maximum Health." (both effects are server-side dummies: 4
// attacks, 0.5 / 1% by rank). The buff 1323969 procs on melee attacks (SPELL_AURA_PROC_TRIGGER_SPELL_WITH_VALUE) and heals with 1323968
// for its amount.
namespace ClassicGoreDrinker
{
    static constexpr uint32 SPELL_GORE_DRINKER_TALENT = 1323967;
    static constexpr uint32 SPELL_GORE_DRINKER_BUFF = 1323969;

    static void Apply(Unit* warrior)
    {
        AuraEffect const* attacks = warrior->GetAuraEffect(SPELL_GORE_DRINKER_TALENT, EFFECT_0);
        AuraEffect const* healthPct = warrior->GetAuraEffect(SPELL_GORE_DRINKER_TALENT, EFFECT_1);
        if (!attacks || !healthPct || attacks->GetAmount() <= 0 || healthPct->GetAmount() <= 0)
            return;

        int32 heal = std::max(1, int32(warrior->CountPctFromMaxHealth(healthPct->GetAmount())));
        warrior->CastSpell(warrior, SPELL_GORE_DRINKER_BUFF, CastSpellExtraArgs(TRIGGERED_FULL_MASK).AddSpellBP0(heal));
        if (Aura* buff = warrior->GetAura(SPELL_GORE_DRINKER_BUFF))
            buff->SetCharges(uint8(attacks->GetAmount()));
    }
}

// 2687 - Bloodrage, 18499 - Berserker Rage, 12328 - Death Wish, 23881, 23892, 23893, 23894 - Bloodthirst: Gore Drinker
class classic_spell_warr_gore_drinker : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicGoreDrinker::SPELL_GORE_DRINKER_BUFF });
    }

    void HandleAfterCast()
    {
        ClassicGoreDrinker::Apply(GetCaster());
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_warr_gore_drinker::HandleAfterCast);
    }
};

// 12880 - Enrage (talent proc buff): Gore Drinker
class classic_spell_warr_gore_drinker_enrage : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicGoreDrinker::SPELL_GORE_DRINKER_BUFF });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        ClassicGoreDrinker::Apply(GetTarget());
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_warr_gore_drinker_enrage::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

/*######
## classic_spell_undead_touch_of_the_grave
######*/

// 1260189 / 1260201 - Touch of the Grave (Undead racial, 1.60): "Your spells and attacks have a chance to drain Health from the target,
// up to $s1% of your maximum Health." Warriors, paladins and rogues learn 1260189 (20%), priests, mages and warlocks learn 1260201 (30%)
// (SkillLineAbility class masks 11 and 400). The client data procs a dummy aura (15 sec recovery) and has no trigger for the drain
// 1260198, whose health leech base points are a placeholder 5: the drain is cast here for $s1% of the Undead's maximum health.
class classic_spell_undead_touch_of_the_grave : public AuraScript
{
    static constexpr uint32 SPELL_TOUCH_OF_THE_GRAVE_DRAIN = 1260198;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TOUCH_OF_THE_GRAVE_DRAIN });
    }

    bool CheckProc(AuraEffect const* /*aurEff*/, ProcEventInfo& eventInfo)
    {
        Unit* target = eventInfo.GetActionTarget();
        if (!target || target == GetTarget() || !target->IsAlive() || !GetTarget()->IsValidAttackTarget(target))
            return false;

        // "Your spells and attacks": a spell the client marks "not an attack" (Distract, Pick Pocket) is neither, so it drains nothing; the
        // drain put a Distracted or pickpocketed mob in combat with the hidden rogue (Discord 12-07, dmnyks)
        if (SpellInfo const* spellInfo = eventInfo.GetSpellInfo())
            if (spellInfo->HasAttribute(SPELL_ATTR6_NOT_AN_ATTACK))
                return false;

        // Blizzard, hotfix of 1 December 2026: no longer activates on targets affected by breakable crowd control or roots (Frost Nova)
        return !target->HasRootAura() && !target->HasBreakableByDamageCrowdControlAura();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* undead = GetTarget();
        int32 drain = CalculatePct(int32(undead->GetMaxHealth()), aurEff->GetAmount());
        if (drain > 0)
            undead->CastSpell(eventInfo.GetActionTarget(), SPELL_TOUCH_OF_THE_GRAVE_DRAIN, CastSpellExtraArgs(aurEff)
                .AddSpellMod(SPELLVALUE_BASE_POINT0, drain));
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(classic_spell_undead_touch_of_the_grave::CheckProc, EFFECT_0, SPELL_AURA_DUMMY);
        OnEffectProc += AuraEffectProcFn(classic_spell_undead_touch_of_the_grave::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

/*######
## Vanilla item, quest and holiday spells whose retail scripts never attach
######*/

// 8213 - Savory Deviate Delight (vanilla food): eating it turns you into a pirate or a ninja (VMaNGOS 8219 - 8222). The 1.60 client data
// makes 8213 a transform aura without a creature, so the retail dummy handler never ran and the aura changed nothing. The costume
// spell is cast instead of the empty transform.
class classic_spell_item_savory_deviate_delight : public SpellScript
{
    static constexpr uint32 SPELL_FLIP_OUT_MALE   = 8219;
    static constexpr uint32 SPELL_FLIP_OUT_FEMALE = 8220;
    static constexpr uint32 SPELL_YAAARRRR_MALE   = 8221;
    static constexpr uint32 SPELL_YAAARRRR_FEMALE = 8222;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_FLIP_OUT_MALE, SPELL_FLIP_OUT_FEMALE, SPELL_YAAARRRR_MALE, SPELL_YAAARRRR_FEMALE });
    }

    void HandleCostume(SpellEffIndex effIndex)
    {
        PreventHitDefaultEffect(effIndex);
        Unit* target = GetHitUnit();
        if (!target || target->GetTypeId() != TYPEID_PLAYER)
            return;

        bool male = target->GetNativeGender() == GENDER_MALE;
        uint32 costume = urand(0, 1) ? (male ? SPELL_FLIP_OUT_MALE : SPELL_FLIP_OUT_FEMALE) : (male ? SPELL_YAAARRRR_MALE : SPELL_YAAARRRR_FEMALE);
        target->CastSpell(target, costume, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_savory_deviate_delight::HandleCostume, EFFECT_0, SPELL_EFFECT_APPLY_AURA);
    }
};

// 13180 - Gnomish Mind Control Cap (VMaNGOS EffectDummy): one use in six does nothing, one in six makes the target control the
// wearer (not while shapeshifted), otherwise the wearer controls the target (13181). The retail script also needs Dullard 67809,
// which the 1.60 client lacks, so it never attached and the cap did nothing.
class classic_spell_item_mind_control_cap : public SpellScript
{
    static constexpr uint32 SPELL_GNOMISH_MIND_CONTROL_CAP = 13181;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_GNOMISH_MIND_CONTROL_CAP });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;

        uint32 roll = urand(0, 5);
        if (roll < 2 && ClassicEngineering::IsFailurePrevented(caster))
            roll = 5;

        switch (roll)
        {
            case 0:
                break;
            case 1:
                if (caster->GetShapeshiftForm() == FORM_NONE)
                    target->CastSpell(caster, SPELL_GNOMISH_MIND_CONTROL_CAP, true);
                break;
            default:
                caster->CastSpell(target, SPELL_GNOMISH_MIND_CONTROL_CAP, true);
                break;
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_mind_control_cap::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 23448 - Transporter Arrival, Ultrasafe Transporter: Gadgetzan backfire (VMaNGOS EffectDummy): 1/6 polymorph (23444), 4/6 evil
// twin (23445), 1/6 nothing. The retail script also needs the TBC "miss the target" spell 36902, so it never attached.
class classic_spell_gen_gadgetzan_transporter_backfire : public SpellScript
{
    static constexpr uint32 SPELL_TRANSPORTER_MALFUNCTION_POLYMORPH = 23444;
    static constexpr uint32 SPELL_TRANSPORTER_EVIL_TWIN             = 23445;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TRANSPORTER_MALFUNCTION_POLYMORPH, SPELL_TRANSPORTER_EVIL_TWIN });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        int32 r = irand(0, 119);
        if (r < 20)
            caster->CastSpell(caster, SPELL_TRANSPORTER_MALFUNCTION_POLYMORPH, true);
        else if (r < 100)
            caster->CastSpell(caster, SPELL_TRANSPORTER_EVIL_TWIN, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_gen_gadgetzan_transporter_backfire::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 26218 - Mistletoe (Winter Veil, VMaNGOS): the kissed player gets Create Mistletoe or Create Holly (26206 / 26207). The retail script
// also needs the WotLK Create Snowflakes 45036, so it never attached.
class classic_spell_winter_veil_mistletoe : public SpellScript
{
    static constexpr uint32 SPELL_CREATE_MISTLETOE = 26206;
    static constexpr uint32 SPELL_CREATE_HOLLY     = 26207;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_CREATE_MISTLETOE, SPELL_CREATE_HOLLY });
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target || target->GetTypeId() != TYPEID_PLAYER)
            return;

        GetCaster()->CastSpell(target, urand(0, 1) ? SPELL_CREATE_MISTLETOE : SPELL_CREATE_HOLLY, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_winter_veil_mistletoe::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 25860 - Reindeer Transformation (Fresh Holly / Preserved Holly, VMaNGOS): a mounted player gets a reindeer of his mount's speed
// (25859 at 100%, 25858 at 60%). The retail script also needs the flying reindeer spells, so it never attached.
class classic_spell_winter_veil_reindeer_transformation : public SpellScript
{
    static constexpr uint32 SPELL_REINDEER_100 = 25859;
    static constexpr uint32 SPELL_REINDEER_60  = 25858;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_REINDEER_100, SPELL_REINDEER_60 });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        if (!caster->HasAuraType(SPELL_AURA_MOUNTED))
            return;

        float speed = caster->GetSpeedRate(MOVE_RUN);
        caster->RemoveAurasByType(SPELL_AURA_MOUNTED);
        caster->CastSpell(caster, speed >= 2.0f ? SPELL_REINDEER_100 : SPELL_REINDEER_60, true);
    }

    void Register() override
    {
        OnEffectHit += SpellEffectFn(classic_spell_winter_veil_reindeer_transformation::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 24194 - Uther's Tribute, 24195 - Grom's Tribute (VMaNGOS): the tribute item summons the race's offering at the tomb. Uther's
// Tribute answers the Alliance races, Grom's the Horde races. The retail script also needs the Blood Elf and Draenei offerings, so
// it never attached and the items did nothing.
class classic_spell_quest_uther_grom_tribute : public SpellScript
{
    static uint32 TributeSpell(uint32 spellId, uint8 race)
    {
        if (spellId == 24194)
        {
            switch (race)
            {
                case RACE_HUMAN:    return 24105;
                case RACE_GNOME:    return 24106;
                case RACE_DWARF:    return 24107;
                case RACE_NIGHTELF: return 24108;
                default:            return 0;
            }
        }

        switch (race)
        {
            case RACE_TROLL:         return 24101;
            case RACE_TAUREN:        return 24102;
            case RACE_UNDEAD_PLAYER: return 24103;
            case RACE_ORC:           return 24104;
            default:                 return 0;
        }
    }

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 24101, 24102, 24103, 24104, 24105, 24106, 24107, 24108 });
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Player* caster = GetCaster()->ToPlayer();
        if (!caster)
            return;

        if (uint32 spellId = TributeSpell(GetSpellInfo()->Id, caster->GetRace()))
            caster->CastSpell(caster, spellId, true);
    }

    void Register() override
    {
        OnEffectHit += SpellEffectFn(classic_spell_quest_uther_grom_tribute::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 19505, 19731, 19734, 19736 - Devour Magic (felhunter): "If an effect is devoured, the Felhunter will be healed for ..." The heal is
// the rank's Devour Magic Effect (19658, 19732, 19733, 19735, as the tooltips name them); the 1.60 data has no effect that casts it.
// The retail script also needs the WotLK Glyph of Demon Training and the rank 1 effect 1, so no rank ever healed.
class classic_spell_warl_devour_magic : public SpellScript
{
    static uint32 HealSpell(uint32 spellId)
    {
        switch (spellId)
        {
            case 19505: return 19658;
            case 19731: return 19732;
            case 19734: return 19733;
            case 19736: return 19735;
            default:    return 0;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return HealSpell(spellInfo->Id) && ValidateSpellInfo({ HealSpell(spellInfo->Id) });
    }

    void HandleSuccessfulDispel(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        caster->CastSpell(caster, HealSpell(GetSpellInfo()->Id), true);
    }

    void Register() override
    {
        OnEffectSuccessfulDispel += SpellEffectFn(classic_spell_warl_devour_magic::HandleSuccessfulDispel, EFFECT_0, SPELL_EFFECT_DISPEL);
    }
};

// 14297, 26546, 26555 - Shadow Storm (Anubisath Sentinel, Guardian and Defender)
// The vanilla spell only hits players at least 25 yards from the caster: standing close is the answer to it (VMaNGOS
// handles it the same way). The client data has no minimum radius, so without this every player inside 45 yards was hit.
class classic_spell_shadow_storm_min_range : public SpellScript
{
    static constexpr float MIN_RANGE = 25.0f;

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        Unit* caster = GetCaster();
        targets.remove_if([caster](WorldObject* target)
        {
            return caster->GetExactDist2d(target) < MIN_RANGE;
        });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_shadow_storm_min_range::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
    }
};

// 19983 - Cleave (Sapphiron, Vaelastrasz and other classic NPCs): ChainTargets 10, a melee spell. The core chains it jump by jump, 5 y a
// jump, out to 50 y from the target (Spell::SearchChainTargets), so it ran through a whole raid. In vanilla a melee chain only takes those
// within its melee range (range index 2, 5 y) of the target it lands on (VMaNGOS, Spell::SetTargetMap for TARGET_UNIT_ENEMY: the search
// range is the spell's own range for a melee spell, the jumps only for the others). naxx_sapphiron r29 (1118): 16 of 39 died to his
// Cleave, healers among them 34-48 y from him.
class classic_spell_cleave_melee_reach : public SpellScript
{
    static constexpr float MELEE_CHAIN_REACH = 5.0f;

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        Unit* first = GetExplTargetUnit();
        if (!first)
            return;
        targets.remove_if([first](WorldObject* target)
        {
            return first->GetDistance(target) > MELEE_CHAIN_REACH;
        });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_cleave_melee_reach::FilterTargets, EFFECT_0, TARGET_UNIT_TARGET_ENEMY);
    }
};

// 1321560 - Siphon the Grave (4-piece bonus of item set 2133): "When your Mana falls below 15%, restore 200 Mana over 10 sec. May only
// occur once every 5 min." The data gives it a cast-successful proc with a 5 minute proc cooldown, and the 15% is only the effect's
// value: with no check the bonus fired on the first spell cast at any mana (Discord, Vondragon, 2026-11-23: it came up on Lightning
// Shield and Flametongue Weapon at full mana, and then sat on its 5 minute cooldown when the mana really ran low).
class classic_spell_item_siphon_the_grave : public AuraScript
{
    bool CheckProc(AuraEffect const* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        Unit const* wearer = GetTarget();
        if (wearer->GetMaxPower(POWER_MANA) <= 0)
            return false;
        return wearer->GetPowerPct(POWER_MANA) < float(aurEff->GetAmount());
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(classic_spell_item_siphon_the_grave::CheckProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
    }
};

// 1258773 - Testing the Wells (Forever quest 92742, Westfall): the Well Testing Kit 254545 casts a dummy on a "nearby entry" target that
// nothing in the data names, so every use failed with an invalid target and the two water samples could never be had (Discord
// 2026-11-09). The target is the caster now (SpellMgr::LoadSpellInfoCorrections); next to a well the kit gives that well's sample.
// Well spots: the objective points of the quest data (ATT Forever, Westfall 56.7,18.7 Jansen Stead and 46.2,38.3 Molsen Farm) through
// the Westfall map frame fitted on 44 of our spawns (0.6% median error, about 20 yards). The first version fitted the map on two NPCs
// only: its Jansen Stead well sat 35 yards from this one (Molsen 16), more than its 25 yard reach, and the kit was reported broken
// again (Discord, voldemargreed "bugs 3", 2026-11-13). INFERRED: the live well bunnies were never sniffed; 35 yards covers the fit.
class classic_spell_quest_testing_the_wells : public SpellScript
{
    struct Well { float x, y; uint32 sample; };
    static constexpr Well WELLS[] =
    {
        { -9809.3f, 1020.8f, 254546 },      // Jansen Stead
        { -10279.7f, 1398.3f, 254547 },     // Molsen Farm
    };
    static constexpr float WELL_RADIUS = 35.0f;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        for (Well const& well : WELLS)
            if (!sObjectMgr->GetItemTemplate(well.sample))
                return false;
        return true;
    }

    Well const* NearestWell() const
    {
        Unit* caster = GetCaster();
        if (caster->GetMapId() != 0)
            return nullptr;
        for (Well const& well : WELLS)
            if (caster->GetExactDist2d(well.x, well.y) <= WELL_RADIUS)
                return &well;
        return nullptr;
    }

    SpellCastResult CheckWell()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_DONT_REPORT;
        Well const* well = NearestWell();
        if (!well)
            return SPELL_FAILED_NOT_HERE;
        if (player->HasItemCount(well->sample, 1, true))   // this farm's sample is already in the bags or bank
            return SPELL_FAILED_DONT_REPORT;
        return SPELL_CAST_OK;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Well const* well = NearestWell();
        if (!player || !well)
            return;
        if (!player->HasItemCount(well->sample, 1, true))
            player->AddItem(well->sample, 1);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_quest_testing_the_wells::CheckWell);
        OnEffectHitTarget += SpellEffectFn(classic_spell_quest_testing_the_wells::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Shaman weapon imbues of 1.60: one DUMMY aura per imbue, the enchant on the weapon tells the rank.
static Item* ClassicImbuedWeapon(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
{
    Player* player = aurEff->GetBase()->GetUnitOwner()->ToPlayer();
    DamageInfo* damage = eventInfo.GetDamageInfo();
    if (!player || !damage || !eventInfo.GetActionTarget())
        return nullptr;
    WeaponAttackType const attack = damage->GetAttackType();
    if (attack != BASE_ATTACK && attack != OFF_ATTACK)
        return nullptr;
    Item* weapon = player->GetWeaponForAttack(attack, true);
    if (!weapon || weapon->GetGUID() != aurEff->GetBase()->GetCastItemGUID())
        return nullptr;
    return weapon;
}

// 439431 - Windfury Weapon
class classic_spell_sha_windfury_weapon : public AuraScript
{
    // enchant -> the rank's attack power + extra attacks spell
    static uint32 GetRankSpell(uint32 enchantId)
    {
        switch (enchantId)
        {
            case 283:  return 8233;
            case 284:  return 8236;
            case 525:  return 10484;
            case 1669:
            case 7569: return 16361;
            case 8293: return 8233;
            default:   return 0;
        }
    }

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 8233, 8236, 10484, 16361 });
    }

    bool CheckProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        Item* weapon = ClassicImbuedWeapon(aurEff, eventInfo);
        if (!weapon)
            return false;
        uint32 const rank = GetRankSpell(weapon->GetEnchantmentId(IMBUE_ENCHANTMENT_SLOT));
        // the attacks it granted do not grant more
        return rank && GetTarget()->GetLastExtraAttackSpell() != rank;
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        if (Item* weapon = ClassicImbuedWeapon(aurEff, eventInfo))
            if (uint32 rank = GetRankSpell(weapon->GetEnchantmentId(IMBUE_ENCHANTMENT_SLOT)))
                GetTarget()->CastSpell(GetTarget(), rank, CastSpellExtraArgs(aurEff).SetCastItem(weapon));
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(classic_spell_sha_windfury_weapon::CheckProc, EFFECT_0, SPELL_AURA_DUMMY);
        OnEffectProc += AuraEffectProcFn(classic_spell_sha_windfury_weapon::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// Talents of 1.60 whose proc chance is an effect value scaled by the talent rank, not SpellAuraOptions.ProcChance (100).
class classic_spell_proc_chance_from_effect : public AuraScript
{
protected:
    static SpellEffIndex ChanceEffect(uint32 spellId)
    {
        switch (spellId)
        {
            case 11180:   // Winter's Chill: $m2
            case 12298:   // Shield Specialization (warrior): $m2
            case 14909:   // Searing Light: $m2
            case 16850:   // Improved Starfire: $s2
            case 20150:   // Shield Specialization (paladin): $m2
            case 440529:  // Resourcefulness: $m2
            case 1224716: // Puncturing Wounds: $m2
                return EFFECT_1;
            default:
                return EFFECT_0;
        }
    }

    bool CheckProc(ProcEventInfo& /*eventInfo*/)
    {
        AuraEffect const* chance = GetEffect(ChanceEffect(GetId()));
        return chance && roll_chance(chance->GetAmount());
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_proc_chance_from_effect::CheckProc);
    }
};

// 1248806 - Revelation (Enchant Weapon - Revelation, enchant 8217): "a chance to trigger Revelation when a non-periodic spell fails to
// critically strike ... Revelation's chance to trigger is diminished as your critical strike chance increases." The proc aura names no
// spell to trigger: each class has a Revelation buff of its own (one charge, +100% crit to the next spell its class mask names), so
// nothing ever happened. Which hits roll, the level ramp and the rate are the live combat-log counts of wowsims/forever (MIT,
// EV-0129 and EV-0149):
// - a landed direct damage or heal hit of a magic spell rolls; melee and ranged spells (judgements, Hammer of Wrath, Arcane Shot),
//   periodic ticks, Judgement of Light's heal and Vampiric Embrace's heal do not; nor does a spell with no SpellLevels row
// - one roll per hit event, decided by its first target: when that hit crits the event rolls nothing
// - the chance is scaled by clamp((SpellLevel + 32 - level) / 20, 0, 1), so low ranks at a high level roll less or nothing
// - about 8.5% at 9.5% sheet crit; across the logs it falls about 0.265 points per crit percent. No formula is in the game files,
//   so that line (11% less 0.265 per percent of spell crit) is INFERRED from those counts.
// Warriors and rogues have no buff and get nothing, as in the logs.
class classic_spell_item_revelation : public AuraScript
{
    static constexpr float ChanceAtNoCrit = 11.0f;
    static constexpr float ChanceFallPerCritPct = 0.265f;

    static uint32 BuffFor(uint8 playerClass)
    {
        switch (playerClass)
        {
            case CLASS_MAGE:    return 1248808;
            case CLASS_PRIEST:  return 1323377;
            case CLASS_WARLOCK: return 1323392;
            case CLASS_DRUID:   return 1323400;
            case CLASS_HUNTER:  return 1323410;
            case CLASS_SHAMAN:  return 1323418;
            case CLASS_PALADIN: return 1323419;
            default:            return 0;
        }
    }

    static bool IsSkippedHeal(uint32 spellId)
    {
        switch (spellId)
        {
            case 20267: case 20341: case 20342: case 20343: // Judgement of Light's heal
            case 20167: case 20333: case 20334: case 20340: // Seal of Light's heal (rolls nothing since the 2026-11-24 hotfix)
            case 15290:                                     // Vampiric Embrace's heal (2026-11-10 hotfix)
                return true;
            default:
                return false;
        }
    }

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 1248808, 1323377, 1323392, 1323400, 1323410, 1323418, 1323419 });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Player* player = GetTarget()->ToPlayer();
        SpellInfo const* spellInfo = eventInfo.GetSpellInfo();
        Spell const* spell = eventInfo.GetProcSpell();
        if (!player || !spellInfo || !spell || !BuffFor(player->GetClass()))
            return false;

        // one roll per hit event: the later targets of the same cast roll nothing, whatever the first one did
        if (spell->m_castId == _lastCastId)
            return false;
        _lastCastId = spell->m_castId;

        if (eventInfo.GetHitMask() & PROC_HIT_CRITICAL)
            return false;
        if (spellInfo->DmgClass != SPELL_DAMAGE_CLASS_MAGIC || IsSkippedHeal(spellInfo->Id) || !spellInfo->SpellLevel)
            return false;

        DamageInfo const* damage = eventInfo.GetDamageInfo();
        HealInfo const* heal = eventInfo.GetHealInfo();
        if (!(damage && damage->GetDamage()) && !(heal && heal->GetHeal()))
            return false;

        float const share = std::clamp((float(spellInfo->SpellLevel) + 32.0f - float(player->GetLevel())) / 20.0f, 0.0f, 1.0f);
        float const crit = player->m_activePlayerData->SpellCritPercentage;
        float const chance = std::max(0.0f, ChanceAtNoCrit - ChanceFallPerCritPct * crit) * share;
        return chance > 0.0f && roll_chance(chance);
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
        if (uint32 buff = BuffFor(GetTarget()->GetClass()))
            GetTarget()->CastSpell(GetTarget(), buff, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_revelation::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_revelation::HandleProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
    }

    ObjectGuid _lastCastId;
};


// 1306410 - Restore Mathystral Amulet (Mathystral Amulet Fragment 279276): "Combine 20 Mathystral Amulet Fragments into a restored
// Mathystral Amulet." The client spell is a bare dummy with no reagent, so using a fragment did nothing and the amulet 279277, which
// summons Baron Marinous at the Fathom Stone, could not be made. The cast needs 20 fragments and room for the amulet, then trades them
// for it, the fragments going once the amulet is in the bags. Credit: Everlake (buildthehomelab, GPL-3) found it first.
class classic_spell_item_restore_mathystral_amulet : public SpellScript
{
    static constexpr uint32 ITEM_MATHYSTRAL_AMULET_FRAGMENT = 279276;
    static constexpr uint32 ITEM_MATHYSTRAL_AMULET = 279277;
    static constexpr uint32 FRAGMENTS_NEEDED = 20;

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player || !player->HasItemCount(ITEM_MATHYSTRAL_AMULET_FRAGMENT, FRAGMENTS_NEEDED))
            return SPELL_FAILED_REAGENTS;

        ItemPosCountVec dest;
        if (player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, ITEM_MATHYSTRAL_AMULET, 1) != EQUIP_ERR_OK)
            return SPELL_FAILED_DONT_REPORT;
        return SPELL_CAST_OK;
    }

    void HandleAfterCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player || !player->HasItemCount(ITEM_MATHYSTRAL_AMULET_FRAGMENT, FRAGMENTS_NEEDED))
            return;

        if (player->AddItem(ITEM_MATHYSTRAL_AMULET, 1))
            player->DestroyItemCount(ITEM_MATHYSTRAL_AMULET_FRAGMENT, FRAGMENTS_NEEDED, true);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_restore_mathystral_amulet::CheckCast);
        AfterCast += SpellCastFn(classic_spell_item_restore_mathystral_amulet::HandleAfterCast);
    }
};

// 1309550 - Claymore of Two Moons 280080: "Your attacks have a chance to Wax, dealing 189 Arcane damage or Wane, granting 40 Strength
// for 10s." The equip aura is a dummy naming neither spell, so it did nothing. Each proc casts Waxing Moon 1319378 at the target or puts
// up Waning Moon 1319382, one in two each, never both, at 1.35 a minute on landed melee hits (spell_proc row in 2026_11_24_58;
// wowsims/forever, MIT, docs/evidence EV-0163, Warcraft Logs of four wearers). Credit: Everlake (buildthehomelab, GPL-3) found it first.
class classic_spell_item_claymore_of_two_moons : public AuraScript
{
    static constexpr uint32 SPELL_WAXING_MOON = 1319378;
    static constexpr uint32 SPELL_WANING_MOON = 1319382;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_WAXING_MOON, SPELL_WANING_MOON });
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* wearer = GetTarget();
        Unit* enemy = eventInfo.GetActionTarget();
        if (enemy && enemy != wearer && roll_chance(50))
            wearer->CastSpell(enemy, SPELL_WAXING_MOON, CastSpellExtraArgs(aurEff));
        else
            wearer->CastSpell(wearer, SPELL_WANING_MOON, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_spell_item_claymore_of_two_moons::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1239173 - Permanent Feign Death (the Forever corpses on Zephras Isle: Tower Watchman, Al'Aketh Attacker, Slain Fledgling)
// Its only effect is a stun aura, so nothing laid the creature down: it stood stunned. Like 29266 and 96733, it now shows the
// creature as dead (fake dead + feign death flags), keeps it out of fights and passive while the aura is up.
class classic_spell_gen_permanent_feign_death_stun : public AuraScript
{
    void HandleEffectApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/) const
    {
        Unit* target = GetTarget();
        target->SetUnitFlag3(UNIT_FLAG3_FAKE_DEAD);
        target->SetUnitFlag2(UNIT_FLAG2_FEIGN_DEATH);
        target->SetUnitFlag(UNIT_FLAG_PREVENT_EMOTES_FROM_CHAT_TEXT);
        target->SetImmuneToAll(true);

        if (Creature* creature = target->ToCreature())
            creature->SetReactState(REACT_PASSIVE);
    }

    void HandleEffectRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/) const
    {
        Unit* target = GetTarget();
        target->RemoveUnitFlag3(UNIT_FLAG3_FAKE_DEAD);
        target->RemoveUnitFlag2(UNIT_FLAG2_FEIGN_DEATH);
        target->RemoveUnitFlag(UNIT_FLAG_PREVENT_EMOTES_FROM_CHAT_TEXT);
        target->SetImmuneToAll(false);

        if (Creature* creature = target->ToCreature())
            creature->InitializeReactState();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_spell_gen_permanent_feign_death_stun::HandleEffectApply, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_spell_gen_permanent_feign_death_stun::HandleEffectRemove, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

// World bosses Azuregos (6109) and Lord Kazzak (12397): the parts of their fights that the vanilla spells leave to the server
// (ported from VMaNGOS SpellEffects.cpp / SpellAuras.cpp, GPL-2). Without them Arcane Vacuum, Mark of Frost and Mark of Kazzak
// did nothing.
namespace ClassicWorldBosses
{
enum
{
    SPELL_SUMMON_PLAYER_AZUREGOS = 21150,
    SPELL_MARK_OF_FROST_DEBUFF   = 23182, // on a player who died near Azuregos
    SPELL_AURA_OF_FROST_STUN     = 23186,
    SPELL_MARK_OF_KAZZAK_BLAST   = 21058,
};
}

// 21147 - Arcane Vacuum (Azuregos): pulls everyone near to him and wipes their threat.
class classic_spell_azuregos_arcane_vacuum : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicWorldBosses::SPELL_SUMMON_PLAYER_AZUREGOS });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/) const
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target || target == caster)
            return;

        if (caster->GetThreatManager().IsThreatenedBy(target))
            caster->GetThreatManager().ModifyThreatByPercent(target, -100);

        caster->CastSpell(target, ClassicWorldBosses::SPELL_SUMMON_PLAYER_AZUREGOS, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_azuregos_arcane_vacuum::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 23183 - Mark of Frost (Azuregos's passive 23184 keeps it on players near him): a player who dies with it is marked
// (23182, 15 minutes) and can't come back to the fight while the mark lasts.
class classic_spell_azuregos_mark_of_frost : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicWorldBosses::SPELL_MARK_OF_FROST_DEBUFF });
    }

    void HandleRemove(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/) const
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_DEATH)
            return;

        Unit* target = GetTarget();
        if (target->GetTypeId() == TYPEID_PLAYER)
            target->CastSpell(target, ClassicWorldBosses::SPELL_MARK_OF_FROST_DEBUFF, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_azuregos_mark_of_frost::HandleRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 23185 - Aura of Frost (Azuregos, every few seconds, also out of combat): freezes a marked player who comes near.
class classic_spell_azuregos_aura_of_frost : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicWorldBosses::SPELL_MARK_OF_FROST_DEBUFF, ClassicWorldBosses::SPELL_AURA_OF_FROST_STUN });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/) const
    {
        Unit* target = GetHitUnit();
        if (!target || !target->HasAura(ClassicWorldBosses::SPELL_MARK_OF_FROST_DEBUFF))
            return;

        target->CastSpell(target, ClassicWorldBosses::SPELL_AURA_OF_FROST_STUN, true);
        target->RemoveAurasByType(SPELL_AURA_MOD_STEALTH);
        if (!target->IsStandState())
            target->SetStandState(UNIT_STAND_STATE_STAND);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_azuregos_aura_of_frost::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 21056 - Mark of Kazzak: drains the target's mana; once there is none left it explodes (21058) on the target and its friends.
class classic_spell_kazzak_mark_of_kazzak : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicWorldBosses::SPELL_MARK_OF_KAZZAK_BLAST });
    }

    void HandlePeriodic(AuraEffect const* aurEff)
    {
        Unit* target = GetTarget();
        if (!target->IsAlive() || target->GetPowerType() != POWER_MANA)
            return;

        // The tick that takes the last mana sets it off, as in vanilla.
        if (target->GetPower(POWER_MANA) > aurEff->GetAmount())
            return;

        target->CastSpell(target, ClassicWorldBosses::SPELL_MARK_OF_KAZZAK_BLAST, CastSpellExtraArgs(aurEff));
        GetAura()->SetDuration(0);
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_kazzak_mark_of_kazzak::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_MANA_LEECH);
    }
};

// Creature spells whose client data is only a dummy (or a dummy periodic aura), so they did nothing on our server.
namespace ClassicCreatureDummies
{
enum : uint32
{
    SPELL_CURSE_OF_THE_EYE_MALE     = 10651,
    SPELL_CURSE_OF_THE_EYE_FEMALE   = 10653,
    SPELL_EMBRINE_BUBBLE            = 1282843,
    NPC_ABYSSAL_BUBBLE              = 260150,
};
}

// 3360 - Curse of the Eye (Cursed Sailors and Marines, First Mate Snellig): the curse itself, one copy for men and one for
// women (VMaNGOS Spell::EffectDummy).
class classic_spell_curse_of_the_eye : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicCreatureDummies::SPELL_CURSE_OF_THE_EYE_MALE, ClassicCreatureDummies::SPELL_CURSE_OF_THE_EYE_FEMALE });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/) const
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target)
            return;

        uint32 const curse = target->GetGender() == GENDER_MALE ? ClassicCreatureDummies::SPELL_CURSE_OF_THE_EYE_MALE
            : ClassicCreatureDummies::SPELL_CURSE_OF_THE_EYE_FEMALE;
        caster->CastSpell(target, curse, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_curse_of_the_eye::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1313152 - Curse of the Mountain (Basaltus, Hyjal Summit): a periodic dummy whose client data names its tick, 1313153
// (root and shadow damage on everyone within 10 yards of a spot). Each tick Basaltus casts it where the cursed player stands.
class classic_aura_hyjal_curse_of_the_mountain : public AuraScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_0 } }) && ValidateSpellInfo({ spellInfo->GetEffect(EFFECT_0).TriggerSpell });
    }

    void HandlePeriodic(AuraEffect const* aurEff) const
    {
        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive())
            return;

        caster->CastSpell(GetTarget()->GetPosition(), aurEff->GetSpellEffectInfo().TriggerSpell, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_hyjal_curse_of_the_mountain::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
    }
};

// 1282842 - Embrine (Captain Dreadrise, The Drowned City): "conjures a bubble of water around a random nearby target, stunning
// them". The client spell is a dummy on every enemy around the caster; it takes one of them (the one the boss picked, if it is
// there) and puts the bubble 1282843 on them.
class classic_spell_tdc_embrine : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicCreatureDummies::SPELL_EMBRINE_BUBBLE });
    }

    void FilterTargets(std::list<WorldObject*>& targets) const
    {
        if (targets.empty())
            return;

        Unit* picked = GetExplTargetUnit();
        if (picked && std::find(targets.begin(), targets.end(), picked) != targets.end())
        {
            targets.clear();
            targets.push_back(picked);
            return;
        }

        Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/) const
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target || !target->IsAlive())
            return;

        caster->CastSpell(target, ClassicCreatureDummies::SPELL_EMBRINE_BUBBLE, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_tdc_embrine::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_tdc_embrine::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1282843 - Embrine, the bubble on the player. Effect 2 (linked summon) would make the player summon the Abyssal Bubble through
// SummonProperties 64, which our client data has no row for; the caster summons it instead, on the player, at its own level.
// Killing the bubble frees the player; the bubble goes when the aura does.
class classic_aura_tdc_embrine_bubble : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return sObjectMgr->GetCreatureTemplate(ClassicCreatureDummies::NPC_ABYSSAL_BUBBLE) != nullptr;
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster)
            return;

        TempSummonType const type = GetDuration() > 0 ? TEMPSUMMON_TIMED_DESPAWN : TEMPSUMMON_MANUAL_DESPAWN;
        if (TempSummon* bubble = caster->SummonCreature(ClassicCreatureDummies::NPC_ABYSSAL_BUBBLE, target->GetPosition(), type,
            Milliseconds(std::max(GetDuration(), 1000))))
        {
            _bubble = bubble->GetGUID();
            bubble->SetLevel(caster->GetLevel());
            bubble->UpdateLevelDependantStats();
            if (bubble->AI())
                bubble->AI()->SetGUID(target->GetGUID(), 0);
        }
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
        if (Creature* bubble = ObjectAccessor::GetCreature(*GetTarget(), _bubble))
            if (bubble->IsAlive())
                bubble->DespawnOrUnsummon();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_aura_tdc_embrine_bubble::HandleApply, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_aura_tdc_embrine_bubble::HandleRemove, EFFECT_2, SPELL_AURA_LINKED_SUMMON, AURA_EFFECT_HANDLE_REAL);
    }

    ObjectGuid _bubble;
};

// Abyssal Bubble (260150): rooted and passive; killing it frees the player in it. The bubble has no end of its own, so it also
// lets the player go once they leave combat (the pull reset or ended).
struct classic_npc_tdc_abyssal_bubble : public ScriptedAI
{
    explicit classic_npc_tdc_abyssal_bubble(Creature* creature) : ScriptedAI(creature) { }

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
    }

    void JustDied(Unit* /*killer*/) override
    {
        Free();
    }

    void UpdateAI(uint32 diff) override
    {
        _checkTimer += diff;
        if (_checkTimer < 1000)
            return;
        _checkTimer = 0;

        Unit* prisoner = ObjectAccessor::GetUnit(*me, _prisoner);
        if (!prisoner || !prisoner->IsAlive() || !prisoner->HasAura(ClassicCreatureDummies::SPELL_EMBRINE_BUBBLE))
        {
            me->DespawnOrUnsummon();
            return;
        }

        if (!prisoner->IsInCombat())
            Free();
    }

private:
    void Free()
    {
        if (Unit* prisoner = ObjectAccessor::GetUnit(*me, _prisoner))
            prisoner->RemoveAurasDueToSpell(ClassicCreatureDummies::SPELL_EMBRINE_BUBBLE);
    }

    ObjectGuid _prisoner;
    uint32 _checkTimer = 0;
};

// Ahn'Qiraj and Naxxramas creature spells that are only dummies or script effects in the client data
// (ported from VMaNGOS SpellEffects.cpp / SpellAuras.cpp, GPL-2).
namespace ClassicQirajNaxxDummies
{
enum : uint32
{
    SPELL_ROTATE_360            = 26009,
    SPELL_ROTATE_MINUS_360      = 26136,
    SPELL_DARK_GLARE            = 26029,
    SPELL_HIVEZARA_CATALYST     = 25187,
    SPELL_STINGER_CHARGE_NORMAL = 25190,
    SPELL_STINGER_CHARGE_BIG    = 25191,
};
}

// 26137 - Rotate Trigger (Eye of C'Thun): starts the Dark Glare, turning left or right at random.
class classic_spell_cthun_rotate_trigger : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicQirajNaxxDummies::SPELL_ROTATE_360, ClassicQirajNaxxDummies::SPELL_ROTATE_MINUS_360 });
    }

    void HandleScript(SpellEffIndex /*effIndex*/) const
    {
        Unit* target = GetHitUnit();
        if (!target)
            return;

        target->CastSpell(target, urand(0, 1) ? ClassicQirajNaxxDummies::SPELL_ROTATE_360 : ClassicQirajNaxxDummies::SPELL_ROTATE_MINUS_360, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_cthun_rotate_trigger::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 26009 - Rotate 360 / 26136 - Rotate -360 (Eye of C'Thun): a periodic trigger with no spell to trigger. Each second the eye turns
// a fortieth of a half turn and sends the Dark Glare (26029, a narrow cone) where it faces.
class classic_aura_cthun_rotate : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicQirajNaxxDummies::SPELL_DARK_GLARE });
    }

    void HandlePeriodic(AuraEffect const* aurEff)
    {
        PreventDefaultAction();
        Unit* target = GetTarget();
        if (!target->IsAlive())
            return;

        float const step = float(M_PI) / 40.0f;
        float const angle = Position::NormalizeOrientation(target->GetOrientation()
            + (GetId() == ClassicQirajNaxxDummies::SPELL_ROTATE_360 ? step : -step));
        target->SetFacingTo(angle);
        target->CastSpell(target, ClassicQirajNaxxDummies::SPELL_DARK_GLARE, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_aura_cthun_rotate::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// 24150 - Stinger Charge Primer (Hive'Zara Hornets of Ayamiss): charges one nearby enemy, much harder if Hive'Zara Catalyst
// is on it.
class classic_spell_stinger_charge_primer : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ ClassicQirajNaxxDummies::SPELL_STINGER_CHARGE_NORMAL, ClassicQirajNaxxDummies::SPELL_STINGER_CHARGE_BIG });
    }

    void FilterTargets(std::list<WorldObject*>& targets) const
    {
        Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/) const
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target)
            return;

        caster->CastSpell(target, target->HasAura(ClassicQirajNaxxDummies::SPELL_HIVEZARA_CATALYST)
            ? ClassicQirajNaxxDummies::SPELL_STINGER_CHARGE_BIG : ClassicQirajNaxxDummies::SPELL_STINGER_CHARGE_NORMAL, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_stinger_charge_primer::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_stinger_charge_primer::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 25680 - Random Aggro (Grobbulus's Fallout Slimes every 3 s, Moam's Mana Fiends): attack a random player of the fight. An add
// summoned by a boss picks from the boss's threat list (VMaNGOS: from its owner's).
class classic_spell_random_aggro : public SpellScript
{
    void HandleAfterCast() const
    {
        Creature* caster = GetCaster() ? GetCaster()->ToCreature() : nullptr;
        if (!caster || !caster->IsAlive() || !caster->AI())
            return;

        Creature* pool = caster;
        if (TempSummon* summon = caster->ToTempSummon())
            if (Creature* summoner = summon->GetSummonerCreatureBase())
                if (summoner->IsAlive())
                    pool = summoner;

        if (!pool->CanHaveThreatList() || pool->GetThreatManager().IsThreatListEmpty())
            return;

        std::vector<Unit*> candidates;
        for (ThreatReference const* ref : pool->GetThreatManager().GetUnsortedThreatList())
            if (Unit* victim = ref->GetVictim())
                if (victim->IsAlive() && caster->IsValidAttackTarget(victim))
                    candidates.push_back(victim);

        if (candidates.empty())
            return;

        Unit* target = Trinity::Containers::SelectRandomContainerElement(candidates);
        caster->GetThreatManager().AddThreat(target, 100.0f);
        caster->AI()->AttackStart(target);
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_random_aggro::HandleAfterCast);
    }
};

// Love is in the Air (vanilla, game event 8). Ported from VMaNGOS (GPL-2.0-or-later), src/game/Spells/SpellEffects.cpp,
// SpellAuras.cpp and its world data (the town NPC list, the love texts and the token option). While the event runs the town NPCs
// below carry Amorous Timer 27742, which makes them Amorous 26869 and shows hearts (27741) to players in sight who wear the
// matching scent. An Amorous NPC takes gossip; Player::PrepareGossipMenu adds the love text and token option for it, and the
// option makes the NPC cast Valentine (guards 26923 / citizens 26663) at the player. Nothing is in the world DB but the spell
// script names, so the NPCs' own menus and services are untouched outside the event.
namespace ClassicLoveIsInTheAir
{
    static constexpr uint16 GAME_EVENT_LOVE_IS_IN_THE_AIR  = 8;
    static constexpr uint32 SPELL_AMOROUS                  = 26869;
    static constexpr uint32 SPELL_AMOROUS_TIMER_STANDARD   = 27742;
    static constexpr uint32 SPELL_AMOROUS_TIMER_TEST       = 26870;
    static constexpr uint32 SPELL_LOVE_IS_IN_THE_AIR       = 27741;
    static constexpr uint32 SPELL_LOVE_IS_IN_THE_AIR_TEST  = 27654;
    static constexpr uint32 SPELL_ADORED                   = 26680;
    static constexpr uint32 SPELL_HEARTBROKEN              = 26898;
    static constexpr uint32 SPELL_CREATE_BRACELET          = 26921;
    static constexpr uint32 SPELL_POWER_OF_FRIENDSHIP      = 26664;
    static constexpr uint32 ITEM_LOVE_TOKEN                = 21815;
    static constexpr uint32 SPELL_COLOGNE                  = 26681;
    static constexpr uint32 SPELL_PERFUME                  = 26682;
    static constexpr int32  HEARTS_SCAN_MS                 = 3000;   // VMaNGOS line of sight event, 3 s repeat, 50 yards
    static constexpr float  HEARTS_RANGE                   = 50.0f;
    static constexpr uint32 AMOROUS_EVERY_TICKS            = 30;     // the timer's own 90 s period, counted in 3 s scans

    struct CityPledges { uint32 zoneId; uint32 guardFriendship; uint32 guardAdoration; uint32 citizenFriendship; uint32 citizenAdoration; };
    // VMaNGOS keys these by faction template; ours carry retail factions, so the city zone picks them here.
    static constexpr CityPledges Cities[] =
    {
        { 1519, 27242, 27510, 27525, 27509 },   // Stormwind
        { 1537, 27244, 27506, 27520, 27503 },   // Ironforge
        { 1657, 27245, 27504, 27519, 26901 },   // Darnassus
        { 1637, 27247, 27507, 27523, 27505 },   // Orgrimmar
        { 1638, 27248, 27513, 27524, 27511 },   // Thunder Bluff
        { 1497, 27246, 27515, 27529, 27512 },   // Undercity
    };

    CityPledges const* FindCity(WorldObject const* npc)
    {
        for (CityPledges const& city : Cities)
            if (npc->GetZoneId() == city.zoneId)
                return &city;
        // Town NPCs outside the capitals give their faction's capital pledge.
        if (Unit const* unit = npc->ToUnit())
        {
            if (FactionTemplateEntry const* faction = unit->GetFactionTemplateEntry())
            {
                if (faction->FactionGroup & FACTION_MASK_ALLIANCE)
                    return &Cities[0];
                if (faction->FactionGroup & FACTION_MASK_HORDE)
                    return &Cities[3];
            }
        }
        return nullptr;
    }

    // VMaNGOS game_event_creature_data 27742 list and the NPCs with a love token menu (guards included), as spawned here.
    static constexpr uint32 Npcs[] =
    {
        68, 223, 277, 279, 297, 331, 338, 340, 375, 376, 461, 482, 483, 543, 656, 837,
        911, 914, 918, 944, 957, 985, 986, 1141, 1212, 1226, 1246, 1257, 1274, 1275, 1285, 1286,
        1287, 1289, 1291, 1292, 1294, 1295, 1297, 1298, 1299, 1300, 1301, 1302, 1303, 1304, 1305, 1307,
        1308, 1309, 1310, 1311, 1312, 1313, 1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321, 1323, 1324,
        1325, 1326, 1327, 1333, 1339, 1341, 1346, 1347, 1348, 1349, 1350, 1351, 1355, 1356, 1365, 1383,
        1413, 1414, 1415, 1416, 1427, 1428, 1430, 1431, 1432, 1435, 1439, 1440, 1444, 1466, 1472, 1477,
        1478, 1498, 1646, 1699, 1703, 1721, 1752, 1901, 1976, 2050, 2055, 2092, 2198, 2227, 2285, 2308,
        2327, 2330, 2485, 2489, 2492, 2504, 2695, 2704, 2708, 2737, 2786, 2790, 2795, 2796, 2798, 2799,
        2802, 2855, 2857, 2878, 2879, 2912, 2916, 2918, 2934, 2943, 2987, 2997, 2998, 2999, 3001, 3002,
        3003, 3004, 3005, 3007, 3008, 3009, 3010, 3011, 3012, 3013, 3014, 3015, 3016, 3017, 3018, 3019,
        3020, 3021, 3022, 3023, 3024, 3025, 3026, 3027, 3028, 3029, 3030, 3031, 3032, 3033, 3034, 3036,
        3037, 3038, 3039, 3040, 3041, 3042, 3043, 3044, 3045, 3046, 3048, 3049, 3050, 3084, 3087, 3092,
        3093, 3095, 3153, 3154, 3157, 3169, 3189, 3216, 3296, 3306, 3312, 3313, 3314, 3315, 3316, 3317,
        3319, 3321, 3322, 3323, 3324, 3325, 3326, 3327, 3328, 3329, 3330, 3331, 3332, 3333, 3334, 3335,
        3342, 3344, 3345, 3346, 3347, 3348, 3349, 3350, 3352, 3353, 3354, 3355, 3356, 3357, 3358, 3359,
        3360, 3361, 3363, 3364, 3365, 3366, 3367, 3368, 3369, 3370, 3371, 3372, 3373, 3399, 3400, 3402,
        3403, 3404, 3405, 3406, 3407, 3408, 3409, 3410, 3412, 3413, 3419, 3441, 3447, 3517, 3518, 3545,
        3561, 3562, 3595, 3597, 3598, 3600, 3620, 3622, 3624, 3627, 3629, 3688, 3698, 3706, 3707, 3842,
        3978, 3979, 4043, 4078, 4081, 4087, 4088, 4089, 4090, 4091, 4092, 4138, 4146, 4156, 4159, 4160,
        4161, 4163, 4164, 4165, 4167, 4168, 4169, 4170, 4171, 4172, 4173, 4175, 4177, 4180, 4181, 4203,
        4204, 4205, 4210, 4211, 4212, 4213, 4214, 4215, 4216, 4217, 4218, 4219, 4220, 4221, 4222, 4223,
        4225, 4226, 4228, 4229, 4230, 4231, 4232, 4233, 4234, 4235, 4236, 4240, 4241, 4254, 4256, 4259,
        4262, 4309, 4310, 4320, 4451, 4485, 4486, 4488, 4552, 4553, 4554, 4555, 4556, 4557, 4558, 4559,
        4560, 4561, 4562, 4563, 4564, 4565, 4566, 4567, 4568, 4569, 4570, 4571, 4572, 4573, 4574, 4575,
        4576, 4577, 4578, 4580, 4581, 4582, 4583, 4584, 4585, 4586, 4587, 4588, 4589, 4590, 4591, 4592,
        4593, 4594, 4595, 4596, 4597, 4598, 4599, 4600, 4601, 4602, 4603, 4604, 4605, 4606, 4607, 4608,
        4609, 4610, 4611, 4613, 4614, 4615, 4616, 4617, 4721, 4752, 4753, 4775, 4943, 4960, 4974, 4981,
        5047, 5049, 5052, 5054, 5081, 5100, 5101, 5102, 5103, 5106, 5107, 5108, 5109, 5110, 5112, 5113,
        5114, 5115, 5116, 5117, 5119, 5120, 5121, 5122, 5123, 5124, 5125, 5126, 5127, 5128, 5129, 5130,
        5132, 5133, 5137, 5138, 5140, 5141, 5142, 5143, 5144, 5145, 5146, 5147, 5148, 5149, 5150, 5151,
        5152, 5153, 5154, 5155, 5156, 5157, 5158, 5159, 5160, 5161, 5162, 5163, 5165, 5166, 5167, 5169,
        5170, 5171, 5172, 5173, 5174, 5175, 5177, 5178, 5188, 5189, 5190, 5191, 5193, 5204, 5384, 5386,
        5413, 5479, 5480, 5482, 5483, 5484, 5489, 5491, 5492, 5493, 5494, 5495, 5496, 5497, 5498, 5499,
        5500, 5502, 5503, 5504, 5505, 5506, 5509, 5510, 5511, 5512, 5513, 5514, 5515, 5516, 5517, 5518,
        5519, 5520, 5543, 5564, 5565, 5566, 5567, 5570, 5595, 5597, 5599, 5603, 5605, 5606, 5609, 5610,
        5611, 5613, 5614, 5624, 5637, 5639, 5640, 5651, 5661, 5663, 5664, 5665, 5668, 5669, 5670, 5675,
        5679, 5693, 5696, 5698, 5699, 5700, 5701, 5703, 5704, 5705, 5706, 5707, 5731, 5732, 5733, 5734,
        5744, 5747, 5749, 5750, 5753, 5754, 5769, 5770, 5782, 5811, 5812, 5815, 5816, 5817, 5819, 5820,
        5821, 5875, 5880, 5882, 5883, 5884, 5885, 5892, 5906, 5909, 5910, 5957, 5958, 5994, 6014, 6018,
        6027, 6031, 6034, 6089, 6114, 6120, 6122, 6142, 6169, 6171, 6173, 6174, 6175, 6178, 6179, 6267,
        6291, 6292, 6293, 6294, 6328, 6373, 6374, 6376, 6382, 6393, 6410, 6411, 6446, 6467, 6522, 6566,
        6579, 6986, 6987, 7010, 7087, 7088, 7089, 7230, 7231, 7232, 7292, 7294, 7296, 7297, 7298, 7311,
        7312, 7313, 7315, 7683, 7740, 7790, 7792, 7793, 7825, 7936, 7944, 7951, 7976, 7978, 7999, 8026,
        8142, 8256, 8358, 8359, 8360, 8361, 8362, 8363, 8364, 8390, 8393, 8398, 8401, 8403, 8404, 8507,
        8517, 8659, 8664, 8665, 8681, 9076, 9087, 9099, 9317, 9550, 9584, 9616, 9977, 9984, 9988, 10053,
        10054, 10056, 10086, 10088, 10089, 10090, 10136, 10266, 10276, 10277, 10278, 10455, 10456, 10781, 10782, 10877,
        10879, 11017, 11026, 11028, 11029, 11031, 11041, 11042, 11044, 11046, 11047, 11048, 11049, 11050, 11051, 11065,
        11066, 11067, 11068, 11069, 11070, 11071, 11081, 11083, 11084, 11096, 11397, 11401, 11406, 11700, 11709, 11827,
        11828, 11833, 11835, 11865, 11866, 11867, 11868, 11869, 11870, 11916, 12776, 12807, 12996, 13084, 13283, 13417,
        13444, 14183, 14450, 14451, 14480, 14481, 14497, 14498, 14722, 14723, 14724, 14725, 14726, 14727, 14728, 14729,
        15116, 15119, 16007, 16009, 16013, 16070, 16076,
    };

    bool IsLoveNpc(uint32 entry)
    {
        static std::unordered_set<uint32> const npcs(std::begin(Npcs), std::end(Npcs));
        return npcs.contains(entry);
    }

    void StartOn(Creature* creature)
    {
        if (!creature->IsAlive() || creature->HasAura(SPELL_AMOROUS_TIMER_STANDARD) || !IsLoveNpc(creature->GetEntry()))
            return;

        if (Aura* aura = creature->AddAura(SPELL_AMOROUS_TIMER_STANDARD, creature))
        {
            aura->SetMaxDuration(-1);
            aura->SetDuration(-1);
        }
    }

    void StopOn(Creature* creature)
    {
        creature->RemoveAurasDueToSpell(SPELL_AMOROUS_TIMER_TEST);
        creature->RemoveAurasDueToSpell(SPELL_AMOROUS_TIMER_STANDARD);
        creature->RemoveAurasDueToSpell(SPELL_AMOROUS);
        creature->RemoveAurasDueToSpell(SPELL_LOVE_IS_IN_THE_AIR_TEST);
        creature->RemoveAurasDueToSpell(SPELL_LOVE_IS_IN_THE_AIR);
    }

    // Perfume for male NPCs, cologne for female ones (VMaNGOS conditions 466-470).
    bool WearsMatchingScent(Player const* player, Unit const* npc)
    {
        return npc->GetGender() == GENDER_FEMALE ? player->HasAura(SPELL_COLOGNE) : player->HasAura(SPELL_PERFUME);
    }

    uint64 BaseNpcFlags(Creature const* creature)
    {
        if (CreatureData const* data = creature->GetCreatureData())
            if (data->npcflag)
                return *data->npcflag;
        return creature->GetCreatureTemplate()->npcflag;
    }
}

// 27742 - Amorous Timer, Standard: every 90 s the NPC becomes Amorous again (after a token took it); in between it looks every
// 3 s for a player in sight with the matching scent and shows its hearts (VMaNGOS creature_ai_events, line of sight).
class classic_spell_love_is_in_the_air_amorous_timer : public AuraScript
{
    void CalcPeriodic(AuraEffect const* /*aurEff*/, bool& isPeriodic, int32& amplitude)
    {
        isPeriodic = true;
        amplitude = ClassicLoveIsInTheAir::HEARTS_SCAN_MS;
    }

    void HandlePeriodic(AuraEffect const* aurEff)
    {
        PreventDefaultAction();
        Creature* npc = GetTarget()->ToCreature();
        if (!npc || !npc->IsAlive())
            return;

        if (!sGameEventMgr->IsActiveEvent(ClassicLoveIsInTheAir::GAME_EVENT_LOVE_IS_IN_THE_AIR))
        {
            npc->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_AMOROUS);
            npc->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR);
            Remove();
            return;
        }

        if (aurEff->GetTickNumber() % ClassicLoveIsInTheAir::AMOROUS_EVERY_TICKS == 0 && !npc->HasAura(ClassicLoveIsInTheAir::SPELL_AMOROUS))
            npc->CastSpell(npc, ClassicLoveIsInTheAir::SPELL_AMOROUS, true);

        if (npc->IsEngaged() || !npc->HasAura(ClassicLoveIsInTheAir::SPELL_AMOROUS) || npc->HasAura(ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR))
            return;

        std::list<Player*> players;
        npc->GetPlayerListInGrid(players, ClassicLoveIsInTheAir::HEARTS_RANGE);
        for (Player* player : players)
        {
            if (!player->IsGameMaster() && ClassicLoveIsInTheAir::WearsMatchingScent(player, npc) && npc->IsWithinLOSInMap(player))
            {
                npc->CastSpell(npc, ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR, true);
                break;
            }
        }
    }

    void Register() override
    {
        DoEffectCalcPeriodic += AuraEffectCalcPeriodicFn(classic_spell_love_is_in_the_air_amorous_timer::CalcPeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_love_is_in_the_air_amorous_timer::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// Event start and stop reach the NPCs already in the world; the rest get the timer when they appear (grid load, respawn).
class classic_love_is_in_the_air_event : public WorldScript
{
public:
    classic_love_is_in_the_air_event() : WorldScript("classic_love_is_in_the_air_event") { }

    void OnGameEventStart(uint16 eventId) override { ForAll(eventId, true); }
    void OnGameEventStop(uint16 eventId) override { ForAll(eventId, false); }

private:
    static void ForAll(uint16 eventId, bool start)
    {
        if (eventId != ClassicLoveIsInTheAir::GAME_EVENT_LOVE_IS_IN_THE_AIR)
            return;

        sMapMgr->DoForAllMaps([start](Map* map)
        {
            for (auto const& [spawnId, creature] : map->GetCreatureBySpawnIdStore())
            {
                if (!ClassicLoveIsInTheAir::IsLoveNpc(creature->GetEntry()))
                    continue;
                if (start)
                    ClassicLoveIsInTheAir::StartOn(creature);
                else
                    ClassicLoveIsInTheAir::StopOn(creature);
            }
        });
    }
};

class classic_love_is_in_the_air_npcs : public AllCreatureScript
{
public:
    classic_love_is_in_the_air_npcs() : AllCreatureScript("classic_love_is_in_the_air_npcs") { }

    void OnCreatureAppear(Creature* creature) override
    {
        if (sGameEventMgr->IsActiveEvent(ClassicLoveIsInTheAir::GAME_EVENT_LOVE_IS_IN_THE_AIR))
            ClassicLoveIsInTheAir::StartOn(creature);
    }
};

// 26869 - Amorous: the NPC takes gossip while it lasts (Player::PrepareGossipMenu adds the love text and token option).
class classic_spell_love_is_in_the_air_amorous : public AuraScript
{
    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Creature* creature = GetTarget()->ToCreature())
            creature->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Creature* creature = GetTarget()->ToCreature();
        if (!creature)
            return;

        creature->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR);
        if (!(ClassicLoveIsInTheAir::BaseNpcFlags(creature) & UNIT_NPC_FLAG_GOSSIP))
            creature->RemoveNpcFlag(UNIT_NPC_FLAG_GOSSIP);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_love_is_in_the_air_amorous::HandleApply, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_love_is_in_the_air_amorous::HandleRemove, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL, AURA_EFFECT_HANDLE_REAL);
    }
};

// 26870 - Amorous Timer, Standard Test / 27654 - Love is in the Air Test: the NPC gets its aura at once.
class classic_spell_love_is_in_the_air_test : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target || target->GetTypeId() == TYPEID_PLAYER)
            return;

        if (Creature* creature = target->ToCreature())
        {
            creature->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);
            if (creature->HasNpcFlag(UNIT_NPC_FLAG_INNKEEPER))
                creature->SetNpcFlag(UNIT_NPC_FLAG_VENDOR);
        }

        target->CastSpell(target, GetSpellInfo()->Id == ClassicLoveIsInTheAir::SPELL_AMOROUS_TIMER_TEST
            ? ClassicLoveIsInTheAir::SPELL_AMOROUS : ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_love_is_in_the_air_test::HandleScript, EFFECT_1, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 27657 - Valentine End Check (triggered by Amorous and Love is in the Air): everything comes off once the event is over.
class classic_spell_love_is_in_the_air_end_check : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster() ? GetCaster()->ToUnit() : nullptr;
        if (!caster || sGameEventMgr->IsActiveEvent(ClassicLoveIsInTheAir::GAME_EVENT_LOVE_IS_IN_THE_AIR))
            return;

        caster->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_AMOROUS_TIMER_TEST);
        caster->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_AMOROUS_TIMER_STANDARD);
        caster->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_AMOROUS);
        caster->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR_TEST);
        caster->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_LOVE_IS_IN_THE_AIR);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_love_is_in_the_air_end_check::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 26923 - Valentine (Guards) / 26663 - Valentine (Citizens): the player hands over a Love Token (the Adored and Heartbroken
// spells take it as their reagent). One in six leaves the player Heartbroken; otherwise the player becomes Adored and gets the
// city's Pledge (guards) or Gift (citizens): of Adoration when not Adored before, of Friendship when already Adored.
class classic_spell_love_is_in_the_air_valentine : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetHitUnit() ? GetHitUnit()->ToPlayer() : nullptr;
        Unit* npc = GetCaster() ? GetCaster()->ToUnit() : nullptr;
        if (!player || !npc)
            return;

        if (player->HasAura(ClassicLoveIsInTheAir::SPELL_HEARTBROKEN) || !player->HasItemCount(ClassicLoveIsInTheAir::ITEM_LOVE_TOKEN, 1, false))
            return;

        ClassicLoveIsInTheAir::CityPledges const* city = ClassicLoveIsInTheAir::FindCity(npc);
        if (!city)
            return;

        bool const guard = GetSpellInfo()->Id == 26923;
        uint32 pledge = guard ? city->guardFriendship : city->citizenFriendship;
        uint32 adoredOrBroken = ClassicLoveIsInTheAir::SPELL_ADORED;
        if (!urand(0, 5))
            adoredOrBroken = ClassicLoveIsInTheAir::SPELL_HEARTBROKEN;
        else if (!player->HasAura(ClassicLoveIsInTheAir::SPELL_ADORED))
            pledge = guard ? city->guardAdoration : city->citizenAdoration;

        if (player->CastSpell(player, adoredOrBroken, false) != SPELL_CAST_OK)
            return;

        if (adoredOrBroken == ClassicLoveIsInTheAir::SPELL_HEARTBROKEN)
            return;

        player->CastSpell(player, pledge, true);
        npc->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_AMOROUS);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_love_is_in_the_air_valentine::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 26899 - Friendship Bracelet: a Heartbroken friend gets better and a bracelet; the giver gets The Power of Friendship.
class classic_spell_love_is_in_the_air_friendship_bracelet : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        Unit* caster = GetCaster() ? GetCaster()->ToUnit() : nullptr;
        if (!target || !caster || !target->HasAura(ClassicLoveIsInTheAir::SPELL_HEARTBROKEN))
            return;

        target->RemoveAurasDueToSpell(ClassicLoveIsInTheAir::SPELL_HEARTBROKEN);
        target->CastSpell(target, ClassicLoveIsInTheAir::SPELL_CREATE_BRACELET, true);
        caster->CastSpell(caster, ClassicLoveIsInTheAir::SPELL_POWER_OF_FRIENDSHIP, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_love_is_in_the_air_friendship_bracelet::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_classic_spell_scripts()
{
    RegisterSpellScript(classic_spell_love_is_in_the_air_amorous_timer);
    RegisterSpellScript(classic_spell_love_is_in_the_air_amorous);
    new classic_love_is_in_the_air_event();
    new classic_love_is_in_the_air_npcs();
    RegisterSpellScript(classic_spell_love_is_in_the_air_test);
    RegisterSpellScript(classic_spell_love_is_in_the_air_end_check);
    RegisterSpellScript(classic_spell_love_is_in_the_air_valentine);
    RegisterSpellScript(classic_spell_love_is_in_the_air_friendship_bracelet);
    RegisterSpellScript(classic_spell_cthun_rotate_trigger);
    RegisterSpellScript(classic_aura_cthun_rotate);
    RegisterSpellScript(classic_spell_stinger_charge_primer);
    RegisterSpellScript(classic_spell_random_aggro);
    RegisterSpellScript(classic_spell_curse_of_the_eye);
    RegisterSpellScript(classic_aura_hyjal_curse_of_the_mountain);
    RegisterSpellScript(classic_spell_tdc_embrine);
    RegisterSpellScript(classic_aura_tdc_embrine_bubble);
    RegisterCreatureAI(classic_npc_tdc_abyssal_bubble);
    RegisterSpellScript(classic_spell_azuregos_arcane_vacuum);
    RegisterSpellScript(classic_spell_azuregos_mark_of_frost);
    RegisterSpellScript(classic_spell_azuregos_aura_of_frost);
    RegisterSpellScript(classic_spell_kazzak_mark_of_kazzak);
    RegisterSpellScript(classic_spell_item_restore_mathystral_amulet);
    RegisterSpellScript(classic_spell_item_claymore_of_two_moons);
    RegisterSpellScript(classic_spell_sha_windfury_weapon);
    RegisterSpellScript(classic_spell_proc_chance_from_effect);
    RegisterSpellScript(classic_spell_item_revelation);
    RegisterSpellScript(classic_spell_warr_gore_drinker);
    RegisterSpellScript(classic_spell_dru_not_from_shadowmeld);
    RegisterSpellScript(classic_spell_warr_gore_drinker_enrage);
    RegisterSpellScript(classic_spell_undead_touch_of_the_grave);
    RegisterSpellScript(classic_spell_tauren_cultivation);
    RegisterSpellScript(classic_spell_tauren_cultivate_herb);
    new classic_unit_tigers_fury();
    new classic_unit_unflinching_morale();
    RegisterSpellScript(classic_spell_pri_vampiric_embrace);
    RegisterSpellScript(classic_spell_pri_vampiric_embrace_heal);
    RegisterSpellScript(classic_spell_item_moonshadow_stave);
    RegisterSpellScript(classic_spell_item_prism_of_duality);
    RegisterSpellScript(classic_spell_item_argent_defender);
    RegisterSpellScriptWithArgs((classic_spell_item_area_doubled_proc<AREA_GROUP_STRONGHOLDS_CITIES>), "classic_spell_item_stronghold_doubled_proc");
    RegisterSpellScriptWithArgs((classic_spell_item_area_doubled_proc<AREA_GROUP_WASTELAND, AREA_GROUP_HAUNTED>), "classic_spell_item_haunted_doubled_proc");
    RegisterSpellScript(classic_spell_item_fatal_wound);
    RegisterSpellScript(classic_spell_item_versus_bonus);
    RegisterSpellScript(classic_spell_item_toofbreak);
    RegisterSpellScript(classic_spell_item_rend_bonus);
    RegisterSpellScript(classic_spell_item_pendulum_of_doom);
    RegisterSpellScript(classic_spell_item_zandalarian_hero_badge);
    RegisterSpellScript(classic_spell_item_totem_of_flowing_water);
    RegisterSpellScript(classic_spell_item_set_proc_mana_cast);
    RegisterSpellScript(classic_spell_item_natures_bounty);
    RegisterSpellScript(classic_spell_pal_consecration);
    RegisterSpellScript(classic_spell_pal_consecration_tick);
    RegisterSpellScript(classic_spell_pal_seal_of_fury);
    RegisterSpellScript(classic_spell_pal_seal_of_fury_damage);
    RegisterSpellScript(classic_spell_pal_unsealed_wrath);
    RegisterSpellScript(classic_spell_well_fed_xp_boost);
    RegisterSpellScript(classic_spell_pal_judgement_of_fury);
    RegisterSpellScript(classic_spell_legacy_high_alert);
    new classic_player_high_alert_map();
    RegisterSpellScript(classic_spell_legacy_dedicated_study);
    RegisterSpellScript(classic_spell_recently_bandaged_field_medicine);
    new classic_player_thrill_of_adventure();
    RegisterSpellScript(classic_spell_legacy_reagent_economy);
    RegisterSpellScript(classic_spell_legacy_fast_recovery);
    RegisterSpellScript(classic_spell_legacy_second_home);
    RegisterSpellScript(classic_spell_legacy_second_home_location);
    RegisterSpellScript(classic_spell_legacy_boss_celebration_buff);
    RegisterSpellScript(classic_spell_capital_world_buff);
    RegisterSpellScript(classic_spell_profession_certification);
    RegisterSpellScript(classic_spell_executors_motivator);
    RegisterSpellScriptWithArgs(classic_spell_skyborne_racial_focus, "classic_spell_skyborne_read_ley_line", 2246, 1259691, 1271952, 100, true);
    // Skysight also gives Elemental Convergence 1271953 itself next to the convergence: the trap 616510 (2026_10_02_03) picks one player
    // every 5 s, so with two players at the spot only the first ever got it and The Gift of Skysight 92598 never counted for the other
    // (Discord co-op post, 11-23). Read Ley Line already does the same with Leyline Convergence.
    RegisterSpellScriptWithArgs(classic_spell_skyborne_racial_focus, "classic_spell_skyborne_skysight", 2271, 1270893, 1271953, 30, false);
    RegisterSpellScript(classic_spell_innervate_replaces_energized);
    RegisterSpellScript(classic_spell_warl_immolate);
    RegisterSpellScript(classic_spell_hun_taming_rod);
    RegisterSpellScript(classic_spell_hun_tame_beast_channel);
    RegisterSpellScript(classic_spell_pal_holy_shock);
    RegisterSpellScript(classic_spell_pal_judgement_refresh);
    RegisterSpellScript(classic_spell_pal_seal_of_righteousness);
    RegisterSpellScript(classic_spell_pal_judgement);
    RegisterSpellScript(classic_spell_pal_judgement_of_command);
    RegisterSpellScript(classic_spell_pal_judgement_intermediate);
    RegisterSpellScript(classic_spell_profession_book);
    RegisterSpellScript(classic_spell_ground_area_damage);
    RegisterSpellScript(classic_spell_mage_flamestrike_ground);
    RegisterSpellScript(classic_spell_hun_volley_wave);
    RegisterSpellScript(classic_spell_heal_injured_druid);
    RegisterSpellScript(classic_spell_item_savory_deviate_delight);
    RegisterSpellScript(classic_spell_item_mind_control_cap);
    RegisterSpellScript(classic_spell_gen_gadgetzan_transporter_backfire);
    RegisterSpellScript(classic_spell_winter_veil_mistletoe);
    RegisterSpellScript(classic_spell_winter_veil_reindeer_transformation);
    RegisterSpellScript(classic_spell_quest_uther_grom_tribute);
    RegisterSpellScript(classic_spell_warl_devour_magic);
    RegisterSpellScript(classic_spell_alaketh_spiritcaller_dot);
    RegisterSpellScript(classic_spell_mage_decipher);
    new classic_player_scroll_deciphering();
    RegisterSpellScript(classic_spell_shadow_storm_min_range);
    RegisterSpellScript(classic_spell_cleave_melee_reach);
    RegisterSpellScript(classic_spell_quest_testing_the_wells);
    RegisterSpellScript(classic_spell_item_siphon_the_grave);
    RegisterSpellScript(classic_spell_gen_permanent_feign_death_stun);
}
