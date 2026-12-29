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

// WoW Forever item effects whose second half is only in the tooltip ("This effect is doubled at Night", "in Strongholds and Cities", "while
// carrying a full inventory") or that are a bare dummy in the client data. Spell ids and values are the client's; proc details checked against
// wowsims/forever (MIT), sim/common/forever and docs/evidence. Bound in 2026_12_25_53_world_forever_item_effects.sql.

#include "ScriptMgr.h"
#include "ClassicEngineering.h"
#include "ClassicVersusBonus.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "DayCycle.h"
#include "GameTime.h"
#include "Item.h"
#include "Loot.h"
#include "Player.h"
#include "Random.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "Unit.h"
#include "World.h"
#include "WowTime.h"
#include <algorithm>
#include <array>
#include <list>
#include <span>
#include <vector>

namespace
{
// AreaGroupMember.db2
enum ItemEffectAreaGroups
{
    AREA_GROUP_DESERT               = 9097,
    AREA_GROUP_FOREST_GRASSLAND     = 9161,
    AREA_GROUP_SWAMP                = 9162,
    AREA_GROUP_WASTELAND            = 9163,
    AREA_GROUP_SNOWY                = 9164,
    AREA_GROUP_MOUNTAINOUS          = 9165,
    AREA_GROUP_HAUNTED              = 9202,
    AREA_GROUP_VOLCANIC             = 9203,
    AREA_GROUP_STRONGHOLDS_CITIES   = 9326
};

bool IsInAreaGroup(WorldObject const* object, uint32 areaGroupId)
{
    std::vector<uint32> const areas = sDB2Manager.GetAreasForGroup(areaGroupId);
    return std::any_of(areas.begin(), areas.end(), [areaId = object->GetAreaId()](uint32 groupArea) { return DB2Manager::IsInArea(areaId, groupArea); });
}

// Night on the sky the player sees (Forever.DayCycle.Speed, .time day / .time night). The client data names no hours; 21:00 to 06:00 is an
// estimate from when the sky is dark.
bool IsNightFor(Unit const* unit)
{
    DayCycle::SkyMode mode = DayCycle::SkyMode::Auto;
    if (Player const* player = unit->ToPlayer())
        mode = player->GetSkyMode();

    DayCycle::SkyClock const sky = DayCycle::ShownClock(int64(GameTime::GetLocalGameTime()), sWorld->getIntConfig(CONFIG_FOREVER_DAY_CYCLE_SPEED), mode);
    return sky.Hour >= 21 || sky.Hour < 6;
}

bool IsInStrengthenedArea(uint32 spellId, WorldObject const* object)
{
    switch (spellId)
    {
        case 15604:   // Second Wind
            return IsInAreaGroup(object, AREA_GROUP_MOUNTAINOUS);
        case 1249110: // Chthonic Power (Frozen Heart of the Mountain)
            return IsInAreaGroup(object, AREA_GROUP_SNOWY);
        case 1249113: // Molten Fury (Molten Heart of the Mountain)
            return IsInAreaGroup(object, AREA_GROUP_VOLCANIC);
        case 1287571: // Monkey Business (Golden Banana)
            return IsInAreaGroup(object, AREA_GROUP_FOREST_GRASSLAND);
        case 1287842: // Bastion of Tyranny (Mark of Tyranny)
        case 1291105: // Stabilized (Defender's Grip Stabilizer)
        case 1293820: // Toy Soldier
        case 1324296: // Krol'dok Resolve (Krol'dok Battlegear 4 pieces)
        case 1324315: // Violet Meditation
            return IsInAreaGroup(object, AREA_GROUP_STRONGHOLDS_CITIES);
        case 24865:   // Sanctified Orb
        case 1321558: // Siphon the Grave
            return IsInAreaGroup(object, AREA_GROUP_WASTELAND) || IsInAreaGroup(object, AREA_GROUP_HAUNTED);
        case 1324683: // Defias Juggernaut (Defias Enforcer's Garb 5 pieces)
        case 1324685: // Unearthed Barrier
            return IsInAreaGroup(object, AREA_GROUP_SWAMP);
        case 1320579: // Desert Winds (Winds of Tanaris)
            return IsInAreaGroup(object, AREA_GROUP_DESERT);
        default:
            return false;
    }
}

// The value in the area: the second effect of the spells that carry one as a plain dummy (Desert Winds -50 and -80), else twice the first.
double StrengthenedFactor(SpellInfo const* spellInfo)
{
    if (spellInfo->GetEffects().size() > EFFECT_1)
    {
        SpellEffectInfo const& stated = spellInfo->GetEffect(EFFECT_1);
        double const base = double(spellInfo->GetEffect(EFFECT_0).CalcValue());
        if (stated.IsEffect(SPELL_EFFECT_DUMMY) && base != 0.0)
            return double(stated.CalcValue()) / base;
    }
    return 2.0;
}

void ExtendAura(Aura* aura, int32 milliseconds)
{
    if (aura->GetMaxDuration() > 0)
        aura->SetDuration(std::min(aura->GetDuration() + milliseconds, aura->GetMaxDuration()));
}
}

// Buffs "doubled in" some kind of area (IsInStrengthenedArea): the area is taken when the buff goes on. Golden Banana doubles its time too.
class classic_spell_item_area_buff : public AuraScript
{
    static constexpr uint32 SPELL_MONKEY_BUSINESS = 1287571;

    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        if (Unit const* owner = GetUnitOwner())
            if (IsInStrengthenedArea(GetId(), owner))
                amount = SpellEffectValue(double(amount) * StrengthenedFactor(GetSpellInfo()));
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetId() != SPELL_MONKEY_BUSINESS || !IsInStrengthenedArea(GetId(), GetTarget()))
            return;

        int32 const duration = GetSpellInfo()->GetMaxDuration() * 2;
        SetMaxDuration(duration);
        SetDuration(duration);
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_area_buff::CalcAmount, EFFECT_ALL, SPELL_AURA_ANY);
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_area_buff::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
    }
};

// 24865 - Sanctified Orb: "Restores $s1 Mana. This effect is doubled in Wasteland and Haunted areas."
class classic_spell_item_sanctified_orb : public SpellScript
{
    void HandleEnergize(SpellEffIndex /*effIndex*/)
    {
        if (IsInStrengthenedArea(GetSpellInfo()->Id, GetCaster()))
            SetEffectValue(GetEffectValue() * 2);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_sanctified_orb::HandleEnergize, EFFECT_0, SPELL_EFFECT_ENERGIZE);
    }
};

// 1324685 - Unearthed Barrier: "Deals 15 Nature damage every time you block. Damage is doubled in swamps."
class classic_spell_item_area_damage : public SpellScript
{
    void CalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* /*victim*/, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (IsInStrengthenedArea(GetSpellInfo()->Id, GetCaster()))
            pctMod *= float(StrengthenedFactor(GetSpellInfo()));
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_area_damage::CalcDamage);
    }
};

// 1324296 - Krol'dok Resolve: "Chance on block to heal for 18. Healing is doubled in Strongholds and Cities." The second effect states 44.
class classic_spell_item_area_heal : public SpellScript
{
    void CalcHealing(SpellEffectInfo const& /*spellEffectInfo*/, Unit* /*victim*/, int32& /*healing*/, int32& /*flatMod*/, float& pctMod)
    {
        if (IsInStrengthenedArea(GetSpellInfo()->Id, GetCaster()))
            pctMod *= float(StrengthenedFactor(GetSpellInfo()));
    }

    void Register() override
    {
        SpellScript::CalcHealing += SpellCalcHealingFn(classic_spell_item_area_heal::CalcHealing);
    }
};

// 1302833 - Mirage Mirror: "While out of combat in Desert areas, gain an additional $s2% movement speed and become invisible." The invisibility
// (1302834, cast by the third effect) is bound to deserts by the client, but not to being out of combat.
class classic_spell_item_mirage_mirror : public SpellScript
{
    void HandleInvisibility(SpellEffIndex effIndex)
    {
        if (GetCaster()->IsInCombat())
            PreventHitDefaultEffect(effIndex);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_mirage_mirror::HandleInvisibility, EFFECT_2, SPELL_EFFECT_FORCE_CAST);
    }
};

class classic_spell_item_mirage_mirror_aura : public AuraScript
{
    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        Unit const* owner = GetUnitOwner();
        if (owner && !owner->IsInCombat() && IsInAreaGroup(owner, AREA_GROUP_DESERT))
            amount += GetEffectInfo(EFFECT_1).CalcValue(GetCaster());
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_mirage_mirror_aura::CalcAmount, EFFECT_0, SPELL_AURA_ANY);
    }
};

// Equip effects with a second aura that is only up while a condition holds: at Night (Moonwoven Leggings 1306158, Nightsaber Leggings 1308020,
// Spirit of Eskhandar 3 pieces 1314828, Moongazer's Wand 1315339), during the Day (Dawnbloom Bracers 1308023), in or on Water (Stillwater
// Striders 1308816), with full bags (Warplate of Burden 1307760). The client data holds the second aura, nothing put it on. Checked when the
// item goes on and on each heartbeat of the wearer (about 5 s).
class classic_spell_item_conditional_aura : public AuraScript
{
    static uint32 GetCompanion(uint32 spellId)
    {
        switch (spellId)
        {
            case 1306158: return 1306160;
            case 1307760: return 1307762;
            case 1308020: return 1308021;
            case 1308023: return 1308024;
            case 1308816: return 1308817;
            case 1314828: return 1314829;
            case 1315339: return 1315330;
            default:      return 0;
        }
    }

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ GetCompanion(spellInfo->Id) });
    }

    bool IsActive(Unit const* wearer) const
    {
        switch (GetId())
        {
            case 1307760:
            {
                Player const* player = wearer->ToPlayer();
                return player && player->GetFreeInventorySlotCount() == 0;
            }
            case 1308023:
                return !IsNightFor(wearer);
            case 1308816:
                return (wearer->GetLiquidStatus() & (LIQUID_MAP_IN_WATER | LIQUID_MAP_UNDER_WATER | LIQUID_MAP_WATER_WALK)) != 0;
            default:
                return IsNightFor(wearer);
        }
    }

    void Update()
    {
        Unit* wearer = GetUnitOwner();
        if (!wearer)
            return;

        uint32 const companion = GetCompanion(GetId());
        bool const active = wearer->IsAlive() && IsActive(wearer);
        if (active == wearer->HasAura(companion, wearer->GetGUID()))
            return;

        if (active)
            wearer->CastSpell(wearer, companion, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        else
            wearer->RemoveAurasDueToSpell(companion, wearer->GetGUID());
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Update();
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(GetCompanion(GetId()), GetTarget()->GetGUID());
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_conditional_aura::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        OnHeartbeat += AuraHeartbeatFn(classic_spell_item_conditional_aura::Update);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_conditional_aura::HandleRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// The same with a check each second, the client's own periodic dummy: 1314784 Fingerbreaker Stamp ("while affected by a Bleed") and 1309241
// Legwraps of Gathering Flame ("When you have not moved for $s3 sec, this effect is doubled"). Both end at the next check.
template <SpellEffIndex PeriodicEffect, uint32 Companion>
class classic_spell_item_periodic_conditional_aura : public AuraScript
{
    static constexpr uint32 SPELL_FINGERBREAKER_STAMP = 1314784;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ Companion }) && ValidateSpellEffect({ { spellInfo->Id, PeriodicEffect } });
    }

    void HandlePeriodic(AuraEffect const* aurEff)
    {
        PreventDefaultAction();
        Unit* wearer = GetTarget();

        bool active = false;
        if (GetId() == SPELL_FINGERBREAKER_STAMP)
            active = wearer->HasAuraWithMechanic(UI64LIT(1) << MECHANIC_BLEED);
        else
        {
            Position const position = wearer->GetPosition();
            _secondsStill = position.GetExactDistSq(_lastPosition) < 0.01f ? _secondsStill + 1 : 0;
            _lastPosition = position;
            active = _secondsStill >= aurEff->GetAmountAsInt();
        }

        if (active == wearer->HasAura(Companion, wearer->GetGUID()))
            return;

        if (active)
            wearer->CastSpell(wearer, Companion, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        else
            wearer->RemoveAurasDueToSpell(Companion, wearer->GetGUID());
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(Companion, GetTarget()->GetGUID());
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_item_periodic_conditional_aura::HandlePeriodic, PeriodicEffect, SPELL_AURA_PERIODIC_DUMMY);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_periodic_conditional_aura::HandleRemove, PeriodicEffect, SPELL_AURA_PERIODIC_DUMMY,
            AURA_EFFECT_HANDLE_REAL);
    }

    Position _lastPosition;
    int32 _secondsStill = 0;
};

// 1293740, 1293741, 1293742, 1293743 - Flasks of Natural Accuracy, Aggression, Precision and Swiftness: "While in Mount Hyjal, Hyjal Summit,
// and the Barrow Deeps, you also gain $s2% Hit Chance" (critical strike, not being dodged or parried, haste). The percent is a dummy in the
// second effect and the auras after it hold 0. Followed on each heartbeat (about 5 s).
class classic_spell_item_natural_flask : public AuraScript
{
    static constexpr uint32 ZONE_MOUNT_HYJAL = 616;
    static constexpr uint32 MAP_HYJAL_SUMMIT = 2981;
    static constexpr uint32 MAP_BARROW_DEEPS = 3052;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    SpellEffectValue GetBonus() const
    {
        Unit const* owner = GetUnitOwner();
        if (!owner || (owner->GetZoneId() != ZONE_MOUNT_HYJAL && owner->GetMapId() != MAP_HYJAL_SUMMIT && owner->GetMapId() != MAP_BARROW_DEEPS))
            return SpellEffectValue(0);
        return GetEffectInfo(EFFECT_1).CalcValue();
    }

    void CalcAmount(AuraEffect const* aurEff, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        if (aurEff->GetEffIndex() >= EFFECT_2)
            amount = GetBonus();
    }

    void Update()
    {
        SpellEffectValue const bonus = GetBonus();
        for (AuraEffect* effect : GetAura()->GetAuraEffects())
            if (effect->GetEffIndex() >= EFFECT_2 && effect->GetAmount() != bonus)
                effect->ChangeAmount(bonus);
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_natural_flask::CalcAmount, EFFECT_ALL, SPELL_AURA_ANY);
        OnHeartbeat += AuraHeartbeatFn(classic_spell_item_natural_flask::Update);
    }
};

// 1292706 - Mana Drain (Slitherwrap Girdle): "When struck in combat, drain mana from the attacker."
class classic_spell_item_slitherwrap_girdle : public AuraScript
{
    static constexpr uint32 SPELL_MANA_DRAIN = 1292707;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_MANA_DRAIN });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Unit const* attacker = eventInfo.GetActor();
        return attacker && attacker != GetTarget() && attacker->GetPower(POWER_MANA) > 0;
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        GetTarget()->CastSpell(eventInfo.GetActor(), SPELL_MANA_DRAIN, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_slitherwrap_girdle::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_slitherwrap_girdle::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// Whether the swing or ability of a proc was made with the weapon the equip aura comes from
static bool IsMadeWithItemOf(Aura const* aura, Unit const* wielder, ProcEventInfo const& eventInfo)
{
    Player const* player = wielder->ToPlayer();
    DamageInfo const* damageInfo = eventInfo.GetDamageInfo();
    if (!player || !damageInfo || !eventInfo.GetActionTarget())
        return false;

    Item const* weapon = player->GetWeaponForAttack(damageInfo->GetAttackType());
    return weapon && weapon->GetGUID() == aura->GetCastItemGUID();
}

// 1293433 - Torture (Torturing Poker): "Melee attacks with this weapon torture the target, dealing 1 Fire damage and increasing your damage
// dealt to that target with this effect by 1, stacking up to 10 times."
class classic_spell_item_torturing_poker : public AuraScript
{
    static constexpr uint32 SPELL_TORTURE_DAMAGE = 1293429;
    static constexpr uint32 SPELL_TORTURED = 1293451;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_TORTURE_DAMAGE, EFFECT_0 }, { SPELL_TORTURED, EFFECT_0 } });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return IsMadeWithItemOf(GetAura(), GetTarget(), eventInfo);
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* wielder = GetTarget();
        Unit* target = eventInfo.GetActionTarget();

        int32 damage = sSpellMgr->AssertSpellInfo(SPELL_TORTURE_DAMAGE, DIFFICULTY_NONE)->GetEffect(EFFECT_0).CalcValueAsInt();
        if (AuraEffect const* tortured = target->GetAuraEffect(SPELL_TORTURED, EFFECT_0, wielder->GetGUID()))
            damage += tortured->GetAmountAsInt();

        wielder->CastSpell(target, SPELL_TORTURE_DAMAGE, CastSpellExtraArgs(aurEff).AddSpellBP0(damage));
        if (target->IsAlive())
            wielder->CastSpell(target, SPELL_TORTURED, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_torturing_poker::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_torturing_poker::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1306682 - Rumination: "Misses with Rumination have a $h% chance to strike again." The strike is one spell per hand.
class classic_spell_item_rumination : public AuraScript
{
    static constexpr uint32 SPELL_RUMINATION_MAIN_HAND = 1306683;
    static constexpr uint32 SPELL_RUMINATION_OFF_HAND = 1306684;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_RUMINATION_MAIN_HAND, SPELL_RUMINATION_OFF_HAND });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return IsMadeWithItemOf(GetAura(), GetTarget(), eventInfo);
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        GetTarget()->CastSpell(eventInfo.GetActionTarget(),
            eventInfo.GetDamageInfo()->GetAttackType() == OFF_ATTACK ? SPELL_RUMINATION_OFF_HAND : SPELL_RUMINATION_MAIN_HAND, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_rumination::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_rumination::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1306676 - Bulwark of Lost Seasons: "Deals 57 damage whenever you block. Damage range and school change with the Season." Spring Nature, summer
// Fire, autumn Shadow, winter Frost (wowsims/forever, MIT, sim/common/forever/items_armor.go). The season is read from the realm's month; the
// client data has no dates for it.
class classic_spell_item_bulwark_of_lost_seasons : public AuraScript
{
    static constexpr uint32 SPELL_SUMMER_FIRE = 1306675;
    static constexpr uint32 SPELL_SPRING_NATURE = 1306677;
    static constexpr uint32 SPELL_AUTUMN_SHADOW = 1306678;
    static constexpr uint32 SPELL_WINTER_FROST = 1306679;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_SUMMER_FIRE, SPELL_SPRING_NATURE, SPELL_AUTUMN_SHADOW, SPELL_WINTER_FROST });
    }

    static uint32 GetSeasonSpell()
    {
        switch (GameTime::GetWowTime()->GetMonth())   // 0 is January
        {
            case 2: case 3: case 4:
                return SPELL_SPRING_NATURE;
            case 5: case 6: case 7:
                return SPELL_SUMMER_FIRE;
            case 8: case 9: case 10:
                return SPELL_AUTUMN_SHADOW;
            default:
                return SPELL_WINTER_FROST;
        }
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        if (Unit* attacker = eventInfo.GetActor())
            GetTarget()->CastSpell(attacker, GetSeasonSpell(), CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_spell_item_bulwark_of_lost_seasons::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1311505 - Bolt's Charged Eyeball: "Dealing damage has a chance to deal 60 Nature damage to you or your current target." One shock in four hits
// the wearer (wowsims/forever, MIT, docs/evidence EV-0202). "3 times as much damage to Dinosaurs" is a spell_versus_bonus row.
class classic_spell_item_bolts_charged_eyeball : public AuraScript
{
    static constexpr uint32 SPELL_GROUNDED_ELECTROSHOCK = 1315996;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_GROUNDED_ELECTROSHOCK });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        DamageInfo const* damageInfo = eventInfo.GetDamageInfo();
        return damageInfo && damageInfo->GetDamage() && eventInfo.GetActionTarget();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* wearer = GetTarget();
        wearer->CastSpell(roll_chance(25) ? wearer : eventInfo.GetActionTarget(), SPELL_GROUNDED_ELECTROSHOCK, CastSpellExtraArgs(aurEff));
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_bolts_charged_eyeball::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_bolts_charged_eyeball::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_bolts_charged_eyeball::HandleFactor, EFFECT_1, SPELL_AURA_DUMMY);
    }

    void HandleFactor(AuraEffect const* /*aurEff*/, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();   // only the number of the Dinosaur bonus
    }
};

// 1295271 - Everlook Delivery Bot: "Marks a target for delivery. After landing 6 to 8 spells or attacks, deal 467 Fire damage. Number of
// spells or attacks is halved in Snowy areas."
class classic_spell_item_everlook_delivery_bot : public AuraScript
{
    static constexpr uint32 SPELL_DELIVERY = 1295633;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ SPELL_DELIVERY }) && ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        _hitsLeft = urand(uint32(GetEffectInfo(EFFECT_0).CalcValueAsInt()), uint32(GetEffectInfo(EFFECT_1).CalcValueAsInt()));
        if (Unit const* caster = GetCaster())
            if (IsInAreaGroup(caster, AREA_GROUP_SNOWY))
                _hitsLeft = std::max<uint32>(_hitsLeft / 2, 1);
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        return eventInfo.GetActor() && eventInfo.GetActor()->GetGUID() == GetCasterGUID();
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
        if (!_hitsLeft || --_hitsLeft)
            return;

        if (Unit* caster = GetCaster())
            caster->CastSpell(GetTarget(), SPELL_DELIVERY, CastSpellExtraArgs(aurEff));
        Remove();
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_everlook_delivery_bot::HandleApply, EFFECT_2, SPELL_AURA_DUMMY,
            AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
        DoCheckProc += AuraCheckProcFn(classic_spell_item_everlook_delivery_bot::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_everlook_delivery_bot::HandleProc, EFFECT_2, SPELL_AURA_DUMMY);
    }

    uint32 _hitsLeft = 0;
};

// 1301123 - Roar of the Crowd (The Gladiator 4 pieces): "Attacks while no allies are within $s3 yds are $s2 times as likely to activate this
// effect." The spell_proc row holds the doubled chance, so half of the procs are dropped with another friendly player near.
class classic_spell_item_roar_of_the_crowd : public AuraScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    bool CheckProc(ProcEventInfo& /*eventInfo*/)
    {
        Unit* wearer = GetTarget();
        std::vector<Player*> players;
        wearer->GetPlayerListInGrid(players, float(GetEffectInfo(EFFECT_2).CalcValueAsInt()));
        bool const hasAlly = std::any_of(players.begin(), players.end(), [wearer](Player const* player)
        {
            return player != wearer && player->IsFriendlyTo(wearer);
        });
        return !hasAlly || roll_chance(50);
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_roar_of_the_crowd::CheckProc);
    }
};

// 1309191 - Riftbite: "Deals $s2 times as much damage if the target is casting."
class classic_spell_item_riftbite : public SpellScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellEffect({ { spellInfo->Id, EFFECT_1 } });
    }

    void CalcDamage(SpellEffectInfo const& /*spellEffectInfo*/, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        if (victim && victim->IsNonMeleeSpellCast(false, false, true))
            pctMod *= float(GetEffectInfo(EFFECT_1).CalcValue(GetCaster()));
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_riftbite::CalcDamage);
    }
};

// 1318944 - Blackhand's Breadth: "Marks your target, increasing your Critical Strike chance against them by $s1%. This effect is doubled against
// Orcs and Ogres."
class classic_spell_item_blackhands_breadth : public AuraScript
{
    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        if (Unit const* owner = GetUnitOwner())
            if (sSpellMgr->GetClassicVersusGroups(owner) & (ClassicVersusBonus::GROUP_ORC | ClassicVersusBonus::GROUP_OGRE))
                amount *= 2;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_blackhands_breadth::CalcAmount, EFFECT_0, SPELL_AURA_MOD_CRIT_CHANCE_FOR_CASTER);
    }
};

// 1315972 - Slammed (Emblem of Slamming): "Stuns target and yourself. Ogres are Stunned for $1317450d and refund $1317450s2% of the cooldown."
class classic_spell_item_emblem_of_slamming : public SpellScript
{
    static constexpr uint32 SPELL_SLAMMED_OGRE = 1317450;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_SLAMMED_OGRE, EFFECT_1 } });
    }

    void HandleHit()
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target || target == caster || !(sSpellMgr->GetClassicVersusGroups(target) & ClassicVersusBonus::GROUP_OGRE))
            return;

        caster->CastSpell(target, SPELL_SLAMMED_OGRE, CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));

        int32 const refundPct = sSpellMgr->AssertSpellInfo(SPELL_SLAMMED_OGRE, DIFFICULTY_NONE)->GetEffect(EFFECT_1).CalcValueAsInt();
        Milliseconds const remaining = caster->GetSpellHistory()->GetRemainingCooldown(GetSpellInfo());
        if (remaining > 0ms)
            caster->GetSpellHistory()->ModifyCooldown(GetSpellInfo(), -(remaining * refundPct / 100));
    }

    void Register() override
    {
        AfterHit += SpellHitFn(classic_spell_item_emblem_of_slamming::HandleHit);
    }
};

// Class relics whose equip aura is a dummy with the numbers (seconds in milliseconds), read when the class spell they name lands:
//  1307400 Idol of the Wild Court: Wrath critical strikes extend Insect Swarm by 1 s, 2 s more on Beasts.
//  1309062 Idol of Primal Attraction: Shred damage extends Rake by 1 s, 2 s more on Demons.
//  1308939 Totem of Elders: Fire Nova damage extends Flame Shock by 1 s, 2 s more on Beasts.
//  1306483 Idol of the Ursine Twins: Lacerate hits have a chance to reset Primal Bite (the tooltip's "Mangle (Bear)").
// An extended effect never lasts longer than a fresh one. Fire Nova's damage is cast by the totem for the shaman, so the owner is the original
// caster.
class classic_spell_item_relic_on_hit : public SpellScript
{
    static constexpr uint32 SPELL_IDOL_WILD_COURT = 1307400;
    static constexpr uint32 SPELL_IDOL_PRIMAL_ATTRACTION = 1309062;
    static constexpr uint32 SPELL_TOTEM_ELDERS = 1308939;
    static constexpr uint32 SPELL_IDOL_URSINE_TWINS = 1306483;

    static constexpr std::array<uint32, 5> InsectSwarm = { 5570, 24974, 24975, 24976, 24977 };
    static constexpr std::array<uint32, 4> Rake = { 1822, 1823, 1824, 9904 };
    static constexpr std::array<uint32, 6> FlameShock = { 8050, 8052, 8053, 10447, 10448, 29228 };
    static constexpr std::array<uint32, 4> PrimalBite = { 407995, 1238069, 1238070, 1238073 };

    static void Extend(Unit const* owner, Unit* target, uint32 relic, std::span<uint32 const> ranks, CreatureType favored)
    {
        AuraEffect const* base = owner->GetAuraEffect(relic, EFFECT_0);
        if (!base)
            return;

        int32 milliseconds = base->GetAmountAsInt();
        if (AuraEffect const* extra = owner->GetAuraEffect(relic, EFFECT_1); extra && target->GetCreatureType() == favored)
            milliseconds += extra->GetAmountAsInt();

        for (uint32 spellId : ranks)
            if (Aura* aura = target->GetAura(spellId, owner->GetGUID()))
                ExtendAura(aura, milliseconds);
    }

    void HandleHit()
    {
        Unit* owner = GetOriginalCaster();
        Unit* target = GetHitUnit();
        if (!owner || !target || !target->IsAlive())
            return;

        switch (GetSpellInfo()->Id)
        {
            // Wrath
            case 5176: case 5177: case 5178: case 5179: case 5180: case 6780: case 8905: case 9912:
                if (IsHitCrit())
                    Extend(owner, target, SPELL_IDOL_WILD_COURT, InsectSwarm, CREATURE_TYPE_BEAST);
                break;
            // Shred
            case 5221: case 6800: case 8992: case 9829: case 9830:
                if (GetHitDamage() > 0)
                    Extend(owner, target, SPELL_IDOL_PRIMAL_ATTRACTION, Rake, CREATURE_TYPE_DEMON);
                break;
            // Fire Nova (the damage of each rank)
            case 408423: case 408424: case 408426: case 408427: case 408428:
                if (GetHitDamage() > 0)
                    Extend(owner, target, SPELL_TOTEM_ELDERS, FlameShock, CREATURE_TYPE_BEAST);
                break;
            default: // Lacerate
                if (Aura const* idol = owner->GetAura(SPELL_IDOL_URSINE_TWINS); idol && roll_chance(float(idol->GetSpellInfo()->ProcChance)))
                    for (uint32 spellId : PrimalBite)
                        if (owner->GetSpellHistory()->HasCooldown(spellId))
                            owner->GetSpellHistory()->ResetCooldown(spellId, true);
                break;
        }
    }

    void Register() override
    {
        AfterHit += SpellHitFn(classic_spell_item_relic_on_hit::HandleHit);
    }
};

// 1306786 - Libram of the Wild Sky: "Judgement casts against Beasts reduce the remaining cooldown on Holy Strike by 1.0 sec."
// 1307208 - Totem of The Undergrove: "Shock casts against Undead reduce the remaining cooldown on Stormstrike by 0.5 sec."
class classic_spell_item_relic_on_cast : public SpellScript
{
    static constexpr uint32 SPELL_LIBRAM_WILD_SKY = 1306786;
    static constexpr uint32 SPELL_TOTEM_UNDERGROVE = 1307208;
    static constexpr uint32 SPELL_JUDGEMENT = 20271;

    static constexpr std::array<uint32, 8> HolyStrike = { 679, 678, 1866, 680, 2495, 5569, 10332, 10333 };
    static constexpr std::array<uint32, 1> Stormstrike = { 17364 };

    static void Reduce(Unit* caster, uint32 relic, std::span<uint32 const> spells)
    {
        AuraEffect const* cut = caster->GetAuraEffect(relic, EFFECT_0);
        if (!cut)
            return;

        for (uint32 spellId : spells)
            if (caster->GetSpellHistory()->HasCooldown(spellId))
            {
                caster->GetSpellHistory()->ModifyCooldown(spellId, Milliseconds(cut->GetAmountAsInt()));
                return;   // the ranks share a category
            }
    }

    void HandleCast()
    {
        Unit* target = GetExplTargetUnit();
        if (!target)
            return;

        if (GetSpellInfo()->Id == SPELL_JUDGEMENT)
        {
            if (target->GetCreatureType() == CREATURE_TYPE_BEAST)
                Reduce(GetCaster(), SPELL_LIBRAM_WILD_SKY, HolyStrike);
        }
        else if (target->GetCreatureType() == CREATURE_TYPE_UNDEAD)
            Reduce(GetCaster(), SPELL_TOTEM_UNDERGROVE, Stormstrike);
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_item_relic_on_cast::HandleCast);
    }
};

// 1306433 - Steadfast Libram: "Increases the Block Value of your shield by 30% while Holy Shield is active." 1306749 is the block value for as
// long as Holy Shield lasts; bound to the ranks of Holy Shield.
class classic_spell_item_steadfast_libram : public AuraScript
{
    static constexpr uint32 SPELL_LIBRAM_EQUIP = 1306433;
    static constexpr uint32 SPELL_STEADFAST = 1306749;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STEADFAST });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (!target->HasAura(SPELL_LIBRAM_EQUIP))
            return;

        target->CastSpell(target, SPELL_STEADFAST, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        if (Aura* steadfast = target->GetAura(SPELL_STEADFAST, target->GetGUID()))
        {
            steadfast->SetMaxDuration(GetMaxDuration());
            steadfast->SetDuration(GetMaxDuration());
        }
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(SPELL_STEADFAST, GetTarget()->GetGUID());
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_steadfast_libram::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_steadfast_libram::HandleRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

namespace
{
// The nearest corpse within range that the check accepts; living enemies never count.
template <typename Check>
Creature* FindNearestCorpse(Unit const* caster, float range, Check&& check)
{
    std::vector<Creature*> corpses;
    caster->GetCreatureListWithOptionsInGrid(corpses, range, { .IsAlive = FindCreatureAliveState::Dead });
    std::erase_if(corpses, [&](Creature const* corpse) { return !check(corpse); });
    auto nearest = std::min_element(corpses.begin(), corpses.end(), [caster](Creature const* left, Creature const* right)
    {
        return caster->GetExactDistSq(left) < caster->GetExactDistSq(right);
    });
    return nearest != corpses.end() ? *nearest : nullptr;
}
}

// 1298497 - Restore Essence (Spectral Essence): "Releases the spirit from an Undead corpse within 10 yds, laying it to rest and restoring
// 933 Health."
// 1322303 - Corpse Chopper: "Chop nearby Humanoid or Undead corpse in two, restoring 150 Health, 150 Mana, and 15 Rage."
// The rows are a bare dummy on an enemy area; the restoring spell is only named in the tooltip.
class classic_spell_item_use_corpse : public SpellScript
{
    static constexpr uint32 SPELL_RESTORE_ESSENCE = 1298497;
    static constexpr uint32 SPELL_RESTORE_ESSENCE_HEAL = 1298498;
    static constexpr uint32 SPELL_CORPSE_CHOPPER_RESTORE = 1322305;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_RESTORE_ESSENCE_HEAL, SPELL_CORPSE_CHOPPER_RESTORE });
    }

    SpellCastResult CheckCorpse()
    {
        bool const undeadOnly = GetSpellInfo()->Id == SPELL_RESTORE_ESSENCE;
        float const range = GetEffectInfo(EFFECT_0).CalcRadius(GetCaster()).Max;
        Creature const* corpse = FindNearestCorpse(GetCaster(), range, [undeadOnly](Creature const* creature)
        {
            return creature->GetCreatureType() == CREATURE_TYPE_UNDEAD || (!undeadOnly && creature->GetCreatureType() == CREATURE_TYPE_HUMANOID);
        });
        return corpse ? SPELL_CAST_OK : SPELL_FAILED_NO_EDIBLE_CORPSES;
    }

    void ClearTargets(std::list<WorldObject*>& targets)
    {
        targets.clear();   // the corpse was found in the cast check; no living enemy may be touched
    }

    void HandleCast()
    {
        GetCaster()->CastSpell(GetCaster(), GetSpellInfo()->Id == SPELL_RESTORE_ESSENCE ? SPELL_RESTORE_ESSENCE_HEAL : SPELL_CORPSE_CHOPPER_RESTORE,
            CastSpellExtraArgs(TRIGGERED_FULL_MASK).SetTriggeringSpell(GetSpell()));
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_use_corpse::CheckCorpse);
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_item_use_corpse::ClearTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        AfterCast += SpellCastFn(classic_spell_item_use_corpse::HandleCast);
    }
};

// 1271485 - Loot-A-Rang: "Retrieves the loot from a nearby corpse." Opens the nearest corpse with loot for the player, within the 30 yards the
// server lets a corpse be looted from.
class classic_spell_item_loot_a_rang : public SpellScript
{
    static constexpr float LOOT_RANGE = 30.0f;

    Creature* FindCorpse() const
    {
        Player const* player = GetCaster()->ToPlayer();
        return FindNearestCorpse(player, LOOT_RANGE, [player](Creature const* creature) { return player->isAllowedToLoot(creature); });
    }

    SpellCastResult CheckCorpse()
    {
        if (!GetCaster()->IsPlayer())
            return SPELL_FAILED_BAD_TARGETS;

        return FindCorpse() ? SPELL_CAST_OK : SPELL_FAILED_BAD_TARGETS;
    }

    void ClearTargets(std::list<WorldObject*>& targets)
    {
        targets.clear();
    }

    void HandleCast()
    {
        if (Creature* corpse = FindCorpse())
            if (Loot* loot = corpse->GetLootForPlayer(GetCaster()->ToPlayer()))
                GetCaster()->ToPlayer()->SendLoot(*loot);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_loot_a_rang::CheckCorpse);
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_item_loot_a_rang::ClearTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENTRY);
        AfterCast += SpellCastFn(classic_spell_item_loot_a_rang::HandleCast);
    }
};

// 1271049 - Gliding on Air (Ultralight Goblin Glider): the item casts a dummy, the glide itself is 1271020.
class classic_spell_item_goblin_glider : public SpellScript
{
    static constexpr uint32 SPELL_GLIDING_ON_AIR = 1271020;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_GLIDING_ON_AIR });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        GetHitUnit()->CastSpell(GetHitUnit(), SPELL_GLIDING_ON_AIR, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_goblin_glider::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1270941 - Gnomish Poultryizer: "Turns the target into a chicken for 15 sec. Well, that is assuming the transmogrification polarity has not been
// reversed..." 1270942 is the chicken, 1270944 the reversed one (a stronger enemy), 1270943 turns the user into the chicken. Live's odds are
// not known; 80 % success is what the older Poultryizer has (spell_item_poultryizer), the rest is split evenly.
class classic_spell_item_forever_poultryizer : public SpellScript
{
    static constexpr uint32 SPELL_POULTRYIZED = 1270942;
    static constexpr uint32 SPELL_POULTRYIZED_SELF = 1270943;
    static constexpr uint32 SPELL_POULTRYIZED_REVERSED = 1270944;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_POULTRYIZED, SPELL_POULTRYIZED_SELF, SPELL_POULTRYIZED_REVERSED });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        uint32 const roll = urand(1, 100);
        if (roll <= 80 || ClassicEngineering::IsFailurePrevented(caster))
            caster->CastSpell(GetHitUnit(), SPELL_POULTRYIZED, TRIGGERED_FULL_MASK);
        else if (roll <= 90)
            caster->CastSpell(GetHitUnit(), SPELL_POULTRYIZED_REVERSED, TRIGGERED_FULL_MASK);
        else
            caster->CastSpell(caster, SPELL_POULTRYIZED_SELF, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_forever_poultryizer::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1271266 - Stealth Field (Stealthman 52): "Cloaks the user in a stealth field for up to 1 min. Cannot be used in combat. The field lasts for up
// to 6 sec after moving." The 6 seconds are effect 3; 1271280 (Stealthman Tracker) is on the user until the first step.
class classic_spell_item_stealthman : public AuraScript
{
    static constexpr uint32 SPELL_STEALTHMAN_TRACKER = 1271280;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ SPELL_STEALTHMAN_TRACKER }) && ValidateSpellEffect({ { spellInfo->Id, EFFECT_3 } });
    }

    static void Watch(Unit* unit, Position start, uint32 spellId, int32 leftAfterMoving)
    {
        unit->m_Events.AddEventAtOffset([unit, start, spellId, leftAfterMoving]
        {
            Aura* field = unit->GetAura(spellId);
            if (!field)
                return;

            if (unit->GetExactDist(start) <= 0.5f)
                return Watch(unit, start, spellId, leftAfterMoving);

            unit->RemoveAurasDueToSpell(SPELL_STEALTHMAN_TRACKER);
            if (field->GetDuration() > leftAfterMoving)
                field->SetDuration(leftAfterMoving);
        }, 250ms);
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Watch(GetTarget(), GetTarget()->GetPosition(), GetId(), GetEffectInfo(EFFECT_3).CalcValueAsInt());
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->RemoveAurasDueToSpell(SPELL_STEALTHMAN_TRACKER);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_stealthman::HandleApply, EFFECT_0, SPELL_AURA_MOD_STEALTH, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_stealthman::HandleRemove, EFFECT_0, SPELL_AURA_MOD_STEALTH, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1269339 - Mount Hyjal Transporter: "transports you to Kaylaena's Workshop on Mount Hyjal. Technical problems have a high chance to occur with
// this mad combination of goblin and gnomish engineering." The rows hold no place, so the player arrives in front of Kaylaena Springwhisper
// (249235). Half the time the arrival goes wrong the way it does for Gadgetzan (23448: evil twin or polymorph), as that transporter does.
class classic_spell_item_hyjal_transporter : public SpellScript
{
    static constexpr uint32 SPELL_TRANSPORTER_ARRIVAL_BACKFIRE = 23448;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TRANSPORTER_ARRIVAL_BACKFIRE });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetHitPlayer();
        if (!player)
            return;

        if (ClassicEngineering::RollFailure(player, 50.0f))
            player->CastSpell(player, SPELL_TRANSPORTER_ARRIVAL_BACKFIRE, TRIGGERED_FULL_MASK);
        player->TeleportTo(WorldLocation(MAP_KALIMDOR, 4881.5f, -3016.2f, 1190.4f, 1.03f), TELE_TO_SPELL);
    }

    static constexpr uint32 MAP_KALIMDOR = 1;

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_hyjal_transporter::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1312670 - Crumbling Hearthstone: "Returns you to Orgrimmar / Stormwind. Single-use." The places are those of the mage teleports.
class classic_spell_item_crumbling_hearthstone : public SpellScript
{
    static constexpr uint32 SPELL_TELEPORT_STORMWIND = 3561;
    static constexpr uint32 SPELL_TELEPORT_ORGRIMMAR = 3567;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TELEPORT_STORMWIND, SPELL_TELEPORT_ORGRIMMAR });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetHitPlayer();
        if (!player)
            return;

        player->CastSpell(player, player->GetTeam() == HORDE ? SPELL_TELEPORT_ORGRIMMAR : SPELL_TELEPORT_STORMWIND, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_crumbling_hearthstone::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 13279 - Gnomish Death Ray (the burst): "Deals 2 times as much damage to Gnomes." The factor is effect 1 of the item's spell 13278.
class classic_spell_item_death_ray_versus_gnomes : public SpellScript
{
    static constexpr uint32 SPELL_GNOMISH_DEATH_RAY = 13278;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_GNOMISH_DEATH_RAY, EFFECT_1 } });
    }

    void CalcDamage(SpellEffectInfo const& /*effectInfo*/, Unit const* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod) const
    {
        if (victim->GetRace() == RACE_GNOME)
            pctMod *= float(sSpellMgr->AssertSpellInfo(SPELL_GNOMISH_DEATH_RAY, DIFFICULTY_NONE)->GetEffect(EFFECT_1).CalcValueAsInt());
    }

    void Register() override
    {
        SpellScript::CalcDamage += SpellCalcDamageFn(classic_spell_item_death_ray_versus_gnomes::CalcDamage);
    }
};

// 17448 - Testament of Hope: "Restores 616 health. Can only be used at 15% health."
class classic_spell_item_testament_of_hope : public SpellScript
{
    SpellCastResult CheckHealth()
    {
        return GetCaster()->GetHealthPct() <= float(GetEffectInfo(EFFECT_1).CalcValueAsInt()) ? SPELL_CAST_OK : SPELL_FAILED_CANT_DO_THAT_RIGHT_NOW;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_testament_of_hope::CheckHealth);
    }
};

// 363881 - Diamond Flask: "Restores health over 5 sec. If finished, gain 20 Strength for 1 min."
class classic_spell_item_diamond_flask : public AuraScript
{
    static constexpr uint32 SPELL_DIAMOND_FLASK_STRENGTH = 1318070;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_DIAMOND_FLASK_STRENGTH });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() == AURA_REMOVE_BY_EXPIRE)
            GetTarget()->CastSpell(GetTarget(), SPELL_DIAMOND_FLASK_STRENGTH, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_item_diamond_flask::HandleRemove, EFFECT_0, SPELL_AURA_PERIODIC_HEAL, AURA_EFFECT_HANDLE_REAL);
    }
};

// 17768 - Wolfshead Helm: "You gain ... an additional 5 Energy from activating Shifting Power." The Rage half is a spell mod; the Energy half is a
// dummy (effect 1). Bound to Shifting Power 1322605.
class classic_spell_item_wolfshead_helm : public SpellScript
{
    static constexpr uint32 SPELL_WOLFSHEAD_HELM = 17768;

    void HandleEnergize(SpellEffIndex /*effIndex*/)
    {
        if (AuraEffect const* helm = GetCaster()->GetAuraEffect(SPELL_WOLFSHEAD_HELM, EFFECT_1))
            SetEffectValue(GetEffectValue() + helm->GetAmountAsInt());
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_wolfshead_helm::HandleEnergize, EFFECT_0, SPELL_EFFECT_ENERGIZE);
    }
};

// 27853 - Idol of Rejuvenation: "Increases the initial healing of Regrowth by 5% when cast on a target affected by your Rejuvenation." Bound to the
// ranks of Regrowth.
class classic_spell_item_idol_of_rejuvenation : public SpellScript
{
    static constexpr uint32 SPELL_IDOL_OF_REJUVENATION = 27853;

    void CalcHealing(SpellEffectInfo const& /*effectInfo*/, Unit const* victim, int32& /*healing*/, int32& /*flatMod*/, float& pctMod) const
    {
        AuraEffect const* idol = GetCaster()->GetAuraEffect(SPELL_IDOL_OF_REJUVENATION, EFFECT_0);
        if (idol && victim->GetAuraEffect(SPELL_AURA_PERIODIC_HEAL, SPELLFAMILY_DRUID, flag128(0x10), GetCaster()->GetGUID()))
            AddPct(pctMod, idol->GetAmountAsInt());
    }

    void Register() override
    {
        SpellScript::CalcHealing += SpellCalcHealingFn(classic_spell_item_idol_of_rejuvenation::CalcHealing);
    }
};

// 28847 - Healing Touch Refund (Idol of Longevity): "Gain up to 25 mana each time you cast Healing Touch." Never more than the cast took.
class classic_spell_item_idol_of_longevity : public AuraScript
{
    static constexpr uint32 SPELL_HEALING_TOUCH_REFUND = 28848;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_HEALING_TOUCH_REFUND, EFFECT_0 } });
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Spell const* healingTouch = eventInfo.GetProcSpell();
        if (!healingTouch)
            return;

        int32 const cost = healingTouch->GetPowerTypeCostAmount(POWER_MANA).value_or(0);
        int32 const refund = std::min(cost, sSpellMgr->AssertSpellInfo(SPELL_HEALING_TOUCH_REFUND, DIFFICULTY_NONE)->GetEffect(EFFECT_0).CalcValueAsInt());
        if (refund > 0)
            GetTarget()->CastSpell(GetTarget(), SPELL_HEALING_TOUCH_REFUND, CastSpellExtraArgs(aurEff).AddSpellBP0(refund));
    }

    void Register() override
    {
        OnEffectProc += AuraEffectProcFn(classic_spell_item_idol_of_longevity::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 24389 - Chaos Fire (Fire Ruby): "Refreshes the cooldown of Fire Ward and causes Fire damage absorbed by it to increase the damage of your next
// Fire Blast cast within 1 min by 50% of the damage absorbed." Effect 0 is the Fire Blast bonus (starts at 0), effect 1 the 50 %.
namespace
{
constexpr uint32 SPELL_FIRE_RUBY_CHAOS_FIRE = 24389;
constexpr std::array<uint32, 5> FireWardRanks = { 543, 8457, 8458, 10223, 10225 };
}

class classic_spell_item_fire_ruby : public SpellScript
{
    void HandleCast()
    {
        for (uint32 spellId : FireWardRanks)
            if (GetCaster()->GetSpellHistory()->HasCooldown(spellId))
                GetCaster()->GetSpellHistory()->ResetCooldown(spellId, true);
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_item_fire_ruby::HandleCast);
    }
};

// 543, 8457, 8458, 10223, 10225 - Fire Ward: what it absorbs feeds the Fire Ruby.
class classic_spell_item_fire_ruby_fire_ward : public AuraScript
{
    void AfterAbsorb(AuraEffect* /*aurEff*/, DamageInfo& /*dmgInfo*/, uint32& absorbAmount)
    {
        Unit* target = GetTarget();
        AuraEffect const* share = target->GetAuraEffect(SPELL_FIRE_RUBY_CHAOS_FIRE, EFFECT_1);
        if (AuraEffect* bonus = target->GetAuraEffect(SPELL_FIRE_RUBY_CHAOS_FIRE, EFFECT_0); bonus && share)
            bonus->ChangeAmount(bonus->GetAmountAsInt() + CalculatePct(int32(absorbAmount), share->GetAmountAsInt()));
    }

    void Register() override
    {
        AfterEffectAbsorb += AuraEffectAbsorbFn(classic_spell_item_fire_ruby_fire_ward::AfterAbsorb, EFFECT_0);
    }
};

// 17712 - Lifestone: "Restores $s1 Health, increased by 1% for each 1% of your Health missing."
class classic_spell_item_lifestone : public SpellScript
{
    void CalcHealing(SpellEffectInfo const& /*effectInfo*/, Unit const* victim, int32& /*healing*/, int32& /*flatMod*/, float& pctMod) const
    {
        AddPct(pctMod, 100.0f - victim->GetHealthPct());
    }

    void Register() override
    {
        SpellScript::CalcHealing += SpellCalcHealingFn(classic_spell_item_lifestone::CalcHealing);
    }
};

// 24352 - Devilsaur Eye: "Your next melee or ranged attack within 10 sec will Root the target. The duration of this effect is doubled if the
// target was moving. Only works against Beasts."
class classic_spell_item_devilsaur_eye : public AuraScript
{
    static constexpr uint32 SPELL_DEVILSAUR_GLARE_ROOT = 1300493;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_DEVILSAUR_GLARE_ROOT });
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        DamageInfo const* damageInfo = eventInfo.GetDamageInfo();
        Unit const* target = eventInfo.GetActionTarget();
        return damageInfo && damageInfo->GetDamage() && target && target->GetCreatureType() == CREATURE_TYPE_BEAST;
    }

    void HandleProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        PreventDefaultAction();
        Unit* target = eventInfo.GetActionTarget();
        CastSpellExtraArgs args(aurEff);
        if (target->isMoving())
            args.AddSpellMod(SPELLVALUE_DURATION, sSpellMgr->AssertSpellInfo(SPELL_DEVILSAUR_GLARE_ROOT, DIFFICULTY_NONE)->GetDuration() * 2);
        GetTarget()->CastSpell(target, SPELL_DEVILSAUR_GLARE_ROOT, args);
        Remove();
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(classic_spell_item_devilsaur_eye::CheckProc);
        OnEffectProc += AuraEffectProcFn(classic_spell_item_devilsaur_eye::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1315878 - Flamebreak Talisman: "Increase your agility by 33. If there is an elemental nearby, gain an additional 33." The client gives no
// distance; 30 yards is ours.
class classic_spell_item_flamebreak_talisman : public AuraScript
{
    static constexpr float ELEMENTAL_RANGE = 30.0f;

    void CalcExtraAgility(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        Unit const* owner = GetUnitOwner();
        if (!owner)
            return;

        std::vector<Creature*> creatures;
        owner->GetCreatureListWithOptionsInGrid(creatures, ELEMENTAL_RANGE, { .IsAlive = FindCreatureAliveState::Alive });
        if (std::ranges::none_of(creatures, [](Creature const* creature) { return creature->GetCreatureType() == CREATURE_TYPE_ELEMENTAL; }))
            amount = 0;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(classic_spell_item_flamebreak_talisman::CalcExtraAgility, EFFECT_1, SPELL_AURA_MOD_STAT);
    }
};

// 17308 - Hurd Smasher: "Knocks target silly for 2 sec. Orcs and Ogres are stunned for 2 times as long."
class classic_spell_item_hurd_smasher : public AuraScript
{
    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (!(sSpellMgr->GetClassicVersusGroups(GetTarget()) & (ClassicVersusBonus::GROUP_ORC | ClassicVersusBonus::GROUP_OGRE)))
            return;

        int32 const duration = GetMaxDuration() * GetSpellInfo()->GetEffect(EFFECT_1).CalcValueAsInt();
        SetMaxDuration(duration);
        SetDuration(duration);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_hurd_smasher::HandleApply, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1244863 - 1244867, 1231578 - Discolored Healing Potions: "you also suffer 75% of that amount over time. The symptoms of this effect can
// manifest as either a 6 sec poison or a 12 sec disease."
class classic_spell_item_discolored_healing_potion : public SpellScript
{
    static constexpr uint32 SPELL_RAPID_POISON = 1231579;
    static constexpr uint32 SPELL_FOUL_DISEASE = 1231580;

    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ SPELL_RAPID_POISON, SPELL_FOUL_DISEASE }) && ValidateSpellEffect({ { spellInfo->Id, EFFECT_1 } });
    }

    void HandleSymptoms()
    {
        uint32 const symptom = roll_chance(50) ? SPELL_RAPID_POISON : SPELL_FOUL_DISEASE;
        SpellInfo const* symptomInfo = sSpellMgr->AssertSpellInfo(symptom, DIFFICULTY_NONE);
        int32 const ticks = std::max<int32>(1, symptomInfo->GetDuration() / std::max<int32>(1, symptomInfo->GetEffect(EFFECT_0).ApplyAuraPeriod));
        int32 const damage = CalculatePct(GetHitHeal(), GetEffectInfo(EFFECT_1).CalcValueAsInt()) / ticks;
        if (damage > 0)
            GetCaster()->CastSpell(GetCaster(), symptom, CastSpellExtraArgs(TRIGGERED_FULL_MASK).AddSpellBP0(damage));
    }

    void Register() override
    {
        AfterHit += SpellHitFn(classic_spell_item_discolored_healing_potion::HandleSymptoms);
    }
};

// 13006 - Gnomish Shrink Ray: "Shrinks the target reducing their attack power by 250. Thats what it usually does anyway....."
// The backfires are Classic's (cMaNGOS): everyone in the party or everyone who attacks the user grows or shrinks, 3% each.
class classic_spell_item_forever_shrink_ray : public SpellScript
{
    static constexpr uint32 SPELL_SHRINK_RAY = 13003;
    static constexpr uint32 SPELL_GROW = 13004;
    static constexpr uint32 SPELL_SHRINK = 13010;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_SHRINK_RAY, SPELL_GROW, SPELL_SHRINK });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        uint32 roll = urand(0, 99);
        if (roll < 12 && ClassicEngineering::IsFailurePrevented(caster))
            roll = 99;

        if (roll < 6)
        {
            std::list<Unit*> party;
            caster->GetPartyMembers(party);
            for (Unit* member : party)
                member->CastSpell(member, roll < 3 ? SPELL_GROW : SPELL_SHRINK, TRIGGERED_FULL_MASK);
        }
        else if (roll < 12)
        {
            std::vector<Unit*> attackers(caster->getAttackers().begin(), caster->getAttackers().end());
            for (Unit* attacker : attackers)
                attacker->CastSpell(attacker, roll < 9 ? SPELL_GROW : SPELL_SHRINK, TRIGGERED_FULL_MASK);
        }
        else
            caster->CastSpell(GetHitUnit(), SPELL_SHRINK_RAY, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_forever_shrink_ray::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 11826 - Electromagnetic Gigaflux Reactivator: "Channels a bolt of lightning and hurls it towards all enemies in front of the caster." The
// barrier (11841) is the spell's own second effect.
class classic_spell_item_gigaflux_reactivator : public SpellScript
{
    static constexpr uint32 SPELL_FORKED_LIGHTNING = 11828;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_FORKED_LIGHTNING });
    }

    void HandleAfterCast()
    {
        GetCaster()->CastSpell(GetCaster(), SPELL_FORKED_LIGHTNING, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        AfterCast += SpellCastFn(classic_spell_item_gigaflux_reactivator::HandleAfterCast);
    }
};

// 8892 - Goblin Rocket Boots: "They are prone to explode however, so use with caution." 13141 - Gnomish Rocket Boots: "Gyrostabilizers are
// known to be unstable". The 1.60 rows hold no failure, so it is rolled once per use and strikes at a random second while the boots run; ending
// the effect early avoids it. Chances:
//  - Goblin Rocket Boots 30 % (Wowhead's Classic engineering guide; Warcraft Wiki: "after only two or three goes")
//  - Gnomish Rocket Boots 18 % (VMaNGOS: 1 % on each of the 20 seconds, marked there as not confirmed)
class classic_spell_item_rocket_boots_malfunction : public AuraScript
{
    static constexpr uint32 SPELL_GOBLIN_ROCKET_BOOTS = 8892;
    static constexpr uint32 SPELL_GNOMISH_ROCKET_BOOTS = 13141;
    static constexpr uint32 SPELL_GOBLIN_ROCKET_BOOTS_EXPLODE = 8893;
    static constexpr uint32 SPELL_GNOMISH_ROCKET_BOOTS_CONFUSE = 13158;
    static constexpr uint32 ITEM_GOBLIN_ROCKET_BOOTS = 7189;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_GOBLIN_ROCKET_BOOTS_EXPLODE, SPELL_GNOMISH_ROCKET_BOOTS_CONFUSE });
    }

    static void Malfunction(Player* player, uint32 deviceSpell, ObjectGuid itemGuid)
    {
        if (!player->IsAlive() || !player->HasAura(deviceSpell))
            return;

        switch (deviceSpell)
        {
            case SPELL_GOBLIN_ROCKET_BOOTS:
                // the boots are gone, the explosion leaves Scorched Rocket Boots (7190)
                player->RemoveAurasDueToSpell(deviceSpell);
                if (Item* boots = player->GetItemByGuid(itemGuid))
                    if (boots->GetEntry() == ITEM_GOBLIN_ROCKET_BOOTS)
                        player->DestroyItem(boots->GetBagSlot(), boots->GetSlot(), true);
                player->CastSpell(player, SPELL_GOBLIN_ROCKET_BOOTS_EXPLODE, TRIGGERED_FULL_MASK);
                break;
            case SPELL_GNOMISH_ROCKET_BOOTS:
                // the speed stays, which is what makes the 5 seconds dangerous
                player->CastSpell(player, SPELL_GNOMISH_ROCKET_BOOTS_CONFUSE, TRIGGERED_FULL_MASK);
                break;
            default:
                break;
        }
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Player* player = GetTarget()->ToPlayer();
        if (!player)
            return;

        if (!ClassicEngineering::RollFailure(player, GetId() == SPELL_GOBLIN_ROCKET_BOOTS ? 30.0f : 18.0f))
            return;

        int32 const lastSecond = std::max(GetMaxDuration() / IN_MILLISECONDS - 1, 1);
        player->m_Events.AddEventAtOffset([player, deviceSpell = GetId(), itemGuid = GetAura()->GetCastItemGUID()]
        {
            Malfunction(player, deviceSpell, itemGuid);
        }, Seconds(irand(1, lastSecond)));
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_item_rocket_boots_malfunction::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 1225951 - SAF-T Teleport, 1225982 - SAF-T Nitro Boosts: the item's spell only starts the tinker's own spell.
class classic_spell_item_tinker : public SpellScript
{
    static constexpr uint32 SPELL_ITEM_TELEPORT = 1225951;
    static constexpr uint32 SPELL_TINKER_TELEPORT = 1225960;
    static constexpr uint32 SPELL_TINKER_NITRO_BOOSTS = 1225987;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_TINKER_TELEPORT, SPELL_TINKER_NITRO_BOOSTS });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        GetCaster()->CastSpell(GetCaster(), GetSpellInfo()->Id == SPELL_ITEM_TELEPORT ? SPELL_TINKER_TELEPORT : SPELL_TINKER_NITRO_BOOSTS, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_tinker::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 1225960 - Tinker: Teleport: "Teleport forward 20 yds." The distance is the number of effect 1; the leap itself has no radius.
class classic_spell_item_tinker_teleport : public SpellScript
{
    void SetDest(SpellDestination& dest)
    {
        Position pos = GetCaster()->GetPosition();
        GetCaster()->MovePositionToFirstCollision(pos, float(GetEffectInfo(EFFECT_1).CalcValueAsInt()), 0.0f);
        dest.Relocate(pos);
    }

    void Register() override
    {
        OnDestinationTargetSelect += SpellDestinationTargetSelectFn(classic_spell_item_tinker_teleport::SetDest, EFFECT_0, TARGET_DEST_CASTER_FRONT_LEAP);
    }
};

// 1226001 - EZ-Thro Magnetic Displacer: "Disrupt a magnetic field between you and your nearby enemy target, knocking you both away. Can only
// affect targets up to 2 levels higher than you. Targets can only be affected by this effect once every 2 min."
class classic_spell_item_magnetic_displacer : public SpellScript
{
    static constexpr uint32 SPELL_MAGNETIC_DISPLACEMENT = 1226007;
    static constexpr uint32 SPELL_KNOCK_TARGET = 1226013;
    static constexpr uint32 SPELL_DEMAGNETIZED = 1226045;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellEffect({ { SPELL_MAGNETIC_DISPLACEMENT, EFFECT_0 }, { SPELL_KNOCK_TARGET, EFFECT_0 } }) && ValidateSpellInfo({ SPELL_DEMAGNETIZED });
    }

    SpellCastResult CheckTarget()
    {
        Unit const* target = GetExplTargetUnit();
        if (!target)
            return SPELL_FAILED_BAD_TARGETS;

        int32 const levels = sSpellMgr->AssertSpellInfo(SPELL_MAGNETIC_DISPLACEMENT, DIFFICULTY_NONE)->GetEffect(EFFECT_0).CalcValueAsInt();
        if (int32(target->GetLevel()) > int32(GetCaster()->GetLevel()) + levels)
            return SPELL_FAILED_HIGHLEVEL;

        return target->HasAura(SPELL_DEMAGNETIZED) ? SPELL_FAILED_TARGET_AURASTATE : SPELL_CAST_OK;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();

        // the user's half of the client data (1226022) is a knock back from a point towards the target, with the same speeds
        SpellEffectInfo const& knock = sSpellMgr->AssertSpellInfo(SPELL_KNOCK_TARGET, DIFFICULTY_NONE)->GetEffect(EFFECT_0);
        Position const origin = target->GetPosition();
        caster->CastSpell(target, SPELL_KNOCK_TARGET, TRIGGERED_FULL_MASK);
        caster->CastSpell(target, SPELL_DEMAGNETIZED, TRIGGERED_FULL_MASK);
        caster->KnockbackFrom(origin, knock.MiscValue * 0.1f, knock.CalcValueAsInt() * 0.1f);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_magnetic_displacer::CheckTarget);
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_magnetic_displacer::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 26656 - Black Qiraji Resonating Crystal: "Summons and dismisses a rideable Qiraji battle tank." 25863 is the mount for the Temple of
// Ahn'Qiraj (it works inside), 26655 the one for everywhere else.
class classic_spell_item_black_qiraji_crystal : public SpellScript
{
    static constexpr uint32 SPELL_BATTLE_TANK_TEMPLE = 25863;
    static constexpr uint32 SPELL_BATTLE_TANK = 26655;
    static constexpr uint32 MAP_TEMPLE_OF_AHN_QIRAJ = 531;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_BATTLE_TANK_TEMPLE, SPELL_BATTLE_TANK });
    }

    static bool IsRiding(Unit const* caster)
    {
        return caster->HasAura(SPELL_BATTLE_TANK_TEMPLE) || caster->HasAura(SPELL_BATTLE_TANK);
    }

    SpellCastResult CheckMount()
    {
        Unit const* caster = GetCaster();
        if (IsRiding(caster))
            return SPELL_CAST_OK;
        if (caster->IsInCombat())
            return SPELL_FAILED_AFFECTING_COMBAT;
        // the mount itself is cast as triggered, which skips the core's own indoor and battleground start area test
        Player const* player = caster->ToPlayer();
        if (player && caster->GetMapId() != MAP_TEMPLE_OF_AHN_QIRAJ && player->IsMountRestrictedHere(true))
            return SPELL_FAILED_ONLY_OUTDOORS;
        return SPELL_CAST_OK;
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        if (IsRiding(caster))
        {
            caster->RemoveAurasDueToSpell(SPELL_BATTLE_TANK_TEMPLE);
            caster->RemoveAurasDueToSpell(SPELL_BATTLE_TANK);
            return;
        }

        caster->CastSpell(caster, caster->GetMapId() == MAP_TEMPLE_OF_AHN_QIRAJ ? SPELL_BATTLE_TANK_TEMPLE : SPELL_BATTLE_TANK, TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_item_black_qiraji_crystal::CheckMount);
        OnEffectHitTarget += SpellEffectFn(classic_spell_item_black_qiraji_crystal::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

void AddSC_classic_item_effects()
{
    using classic_spell_item_fingerbreaker_stamp = classic_spell_item_periodic_conditional_aura<EFFECT_0, 1318084>;
    using classic_spell_item_legwraps_of_gathering_flame = classic_spell_item_periodic_conditional_aura<EFFECT_2, 1309243>;

    RegisterSpellScript(classic_spell_item_area_buff);
    RegisterSpellScript(classic_spell_item_sanctified_orb);
    RegisterSpellScript(classic_spell_item_area_damage);
    RegisterSpellScript(classic_spell_item_area_heal);
    RegisterSpellAndAuraScriptPair(classic_spell_item_mirage_mirror, classic_spell_item_mirage_mirror_aura);
    RegisterSpellScript(classic_spell_item_conditional_aura);
    RegisterSpellScript(classic_spell_item_fingerbreaker_stamp);
    RegisterSpellScript(classic_spell_item_legwraps_of_gathering_flame);
    RegisterSpellScript(classic_spell_item_natural_flask);
    RegisterSpellScript(classic_spell_item_slitherwrap_girdle);
    RegisterSpellScript(classic_spell_item_torturing_poker);
    RegisterSpellScript(classic_spell_item_rumination);
    RegisterSpellScript(classic_spell_item_bulwark_of_lost_seasons);
    RegisterSpellScript(classic_spell_item_bolts_charged_eyeball);
    RegisterSpellScript(classic_spell_item_everlook_delivery_bot);
    RegisterSpellScript(classic_spell_item_roar_of_the_crowd);
    RegisterSpellScript(classic_spell_item_riftbite);
    RegisterSpellScript(classic_spell_item_blackhands_breadth);
    RegisterSpellScript(classic_spell_item_emblem_of_slamming);
    RegisterSpellScript(classic_spell_item_relic_on_hit);
    RegisterSpellScript(classic_spell_item_relic_on_cast);
    RegisterSpellScript(classic_spell_item_steadfast_libram);
    RegisterSpellScript(classic_spell_item_use_corpse);
    RegisterSpellScript(classic_spell_item_loot_a_rang);
    RegisterSpellScript(classic_spell_item_goblin_glider);
    RegisterSpellScript(classic_spell_item_forever_poultryizer);
    RegisterSpellScript(classic_spell_item_stealthman);
    RegisterSpellScript(classic_spell_item_hyjal_transporter);
    RegisterSpellScript(classic_spell_item_crumbling_hearthstone);
    RegisterSpellScript(classic_spell_item_death_ray_versus_gnomes);
    RegisterSpellScript(classic_spell_item_testament_of_hope);
    RegisterSpellScript(classic_spell_item_diamond_flask);
    RegisterSpellScript(classic_spell_item_wolfshead_helm);
    RegisterSpellScript(classic_spell_item_idol_of_rejuvenation);
    RegisterSpellScript(classic_spell_item_idol_of_longevity);
    RegisterSpellScript(classic_spell_item_fire_ruby);
    RegisterSpellScript(classic_spell_item_fire_ruby_fire_ward);
    RegisterSpellScript(classic_spell_item_lifestone);
    RegisterSpellScript(classic_spell_item_devilsaur_eye);
    RegisterSpellScript(classic_spell_item_flamebreak_talisman);
    RegisterSpellScript(classic_spell_item_hurd_smasher);
    RegisterSpellScript(classic_spell_item_discolored_healing_potion);
    RegisterSpellScript(classic_spell_item_forever_shrink_ray);
    RegisterSpellScript(classic_spell_item_gigaflux_reactivator);
    RegisterSpellScript(classic_spell_item_rocket_boots_malfunction);
    RegisterSpellScript(classic_spell_item_tinker);
    RegisterSpellScript(classic_spell_item_tinker_teleport);
    RegisterSpellScript(classic_spell_item_magnetic_displacer);
    RegisterSpellScript(classic_spell_item_black_qiraji_crystal);
}
