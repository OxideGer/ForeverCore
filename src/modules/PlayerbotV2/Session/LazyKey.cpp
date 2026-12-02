// One-button rotation for every class but the warlock: gathers the facts for LazyKey::Pick (Combat/LazyKey.h) from the live Player and
// casts the answer through the bot API (highest known rank, range / facing / stun / silence gates). World thread only (the command and
// add-on handlers run there).
//
// A spell the server refuses (no mana, no proc, wrong stance or weapon) is taken out of the choice for a while and the press picks
// again, so a missing proc or resource never holds the rotation back (Combat/LazyPress.h; how long depends on why: BlockMsFor). A cast
// that costs no global cooldown (Heroic Strike, Maul, trinket-like cooldowns, Auto Shot) is followed by the next pick in the same press.
// Melee classes start their swing and the pet joins the fight. Shared with the lazy lock: Session/LazyPress.h.
// Before the main spell the press casts its weaves (LazyKey::PickWeave): self-buff trinkets and the race's cooldown on a fight worth
// them, and the queued swing (Heroic Strike, Cleave, Maul) on a full rage bar. Whether a spell costs the global cooldown comes from the
// rules' list and from the realm's spell data (StartRecoveryCategory / StartRecoveryTime).

#include "LazyKey.h"

#include "Api/ClassicSpec.h"
#include "Bot/ClassTables.h"
#include "Bot/SpellFamily.h"
#include "Combat/LazyKey.h"
#include "LazyPress.h"
#include "Cell.h"
#include "CellImpl.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "GameTime.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Pet.h"
#include "PlayerbotAPI.h"
#include "Player.h"
#include "SharedDefines.h"
#include "Spell.h"
#include "SpellAuraDefines.h"
#include "SpellAuraEffects.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"

namespace Playerbot {

namespace {

constexpr float  kSpellRange  = 30.0f;
constexpr float  kShotRange   = 35.0f;   // Auto Shot / Hunter shots
constexpr float  kHealRange   = 40.0f;
constexpr float  kPartyHealRange = 30.0f;   // Prayer of Healing's reach
constexpr float  kShotMinRange = 8.0f;   // Auto Shot's minimum range when its SpellInfo gives none
constexpr float  kCloseRange  = 8.0f;    // an enemy this near is on the player
constexpr float  kSplashRange = 8.0f;    // enemies this near the target: Multi-Shot, Chain Lightning
constexpr float  kTotemRange  = 30.0f;   // a totem farther away no longer reaches the player
constexpr int    kMaxPicks    = 6;
constexpr int    kMaxWeaves   = 3;      // trinket, trinket, racial or swing: what can go beside one main spell

using LazyPress::Pct;
using LazyPress::SpellText;

// How long a refused spell stays out of the choice, by why it was refused.
uint32 BlockMsFor(Result r)
{
    switch (r)
    {
        case Result::NotEnoughResource: return 2000;    // mana, rage, energy, combo points come back quickly
        case Result::InvalidTarget:     return 10000;   // immune, reflecting, gone: held for that unit only (another target lifts it)
        case Result::NotKnown:          return 60000;   // no spell data for this rank here
        default:                        return 3000;    // no proc, wrong stance, form or weapon...
    }
}

// Power in the units the client shows (TC keeps rage x10): the rules compare against "15 rage".
int32 DisplayPower(Player const* p, Powers power)
{
    int32 raw = p->GetPower(power);
    if (PowerTypeEntry const* pt = sDB2Manager.GetPowerTypeEntry(power))
        if (pt->DisplayModifier > 1)
            raw /= pt->DisplayModifier;
    return raw;
}

// Per player: spell id -> left out of the choice until (Combat/LazyPress.h).
LazyPress::BlockStore s_blocked;

LazyKey::Form FormOf(Player const* p)
{
    using LazyKey::Form;
    switch (p->GetShapeshiftForm())
    {
        case FORM_BEAR_FORM:
        case FORM_DIRE_BEAR_FORM:     return Form::Bear;
        case FORM_CAT_FORM:           return Form::Cat;
        case FORM_MOONKIN_FORM:       return Form::Moonkin;
        case FORM_BATTLE_STANCE:      return Form::Battle;
        case FORM_DEFENSIVE_STANCE:   return Form::Defensive;
        case FORM_BERSERKER_STANCE:   return Form::Berserker;
        case FORM_SHADOWFORM:         return Form::Shadow;
        case FORM_STEALTH:            return Form::Stealth;
        default:                      return Form::None;
    }
}

LazyKey::Role RoleOf(Player const* p, std::string const& arg, uint32 spec)
{
    using LazyKey::Role;
    if (arg == "tank")
        return Role::Tank;
    if (arg == "heal" || arg == "healer")
        return Role::Heal;
    if (arg == "dps" || arg == "damage")
        return Role::Dps;
    uint8 const cls = p->GetClass();
    if (IsTankSpec(cls, uint16(spec)))
        return Role::Tank;
    if (IsHealerSpec(cls, uint16(spec)))
        return Role::Heal;
    return Role::Dps;
}

bool HasWand(Player const* p)
{
    Item const* ranged = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_RANGED);
    ItemTemplate const* tmpl = ranged ? ranged->GetTemplate() : nullptr;
    return tmpl && tmpl->GetClass() == ITEM_CLASS_WEAPON && tmpl->GetSubClass() == ITEM_SUBCLASS_WEAPON_WAND;
}

bool MainHandImbued(Player const* p)
{
    Item const* mh = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    return mh && mh->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) != 0;
}

// The spell starts no global cooldown, by the realm's own spell data.
bool NoGlobalCooldown(SpellInfo const* info)
{
    return info && info->StartRecoveryCategory == 0 && info->StartRecoveryTime == 0;
}

// The press goes on after this cast: off the global cooldown by the rules' list (Combat/LazyKey.h) or by the spell data. Never after
// the wand's Shoot, which any later cast would stop again.
bool PressGoesOn(API const& api, uint32 spell)
{
    if (spell == LazyKey::Id::Shoot)
        return false;
    if (LazyKey::OffGlobalCooldown(spell))
        return true;
    return NoGlobalCooldown(sSpellMgr->GetSpellInfo(api.highest_known_rank(spell), DIFFICULTY_NONE));
}

// The server would refuse the spell now, checked the way Spell::CheckCast / CheckItems / CheckRange do before a cast: the stance or
// form (unless an aura lifts the requirement), the weapon the spell needs, and for a spell at the enemy its own minimum and maximum
// range (Spell::CalcMinMaxRange, with CheckRange's tolerance). A druid's form is left to the rules: they change it themselves (and
// leave it to heal). Melee-range spells are left to the rules' own melee check.
bool RuledOut(Player const* p, Unit const* target, SpellInfo const* info, bool druid)
{
    if (!info)
        return false;
    if (!druid && info->CheckShapeshift(p->GetShapeshiftForm()) != SPELL_CAST_OK)
    {
        bool lifted = false;
        for (AuraEffect const* eff : p->GetAuraEffectsByType(SPELL_AURA_MOD_IGNORE_SHAPESHIFT))
            if (eff->IsAffectingSpell(info))
                lifted = true;
        if (!lifted)
            return true;
    }
    if (info->EquippedItemClass >= 0 && !p->HasItemFitToSpellRequirements(info))
        return true;
    if (target && !info->IsPositive() && info->NeedsExplicitUnitTarget() && info->RangeEntry &&
        !(info->RangeEntry->Flags & SPELL_RANGE_MELEE))
    {
        SpellRange const range = Spell::CalcMinMaxRange(p, target, false, info, false);
        float const max = range.Max + std::min(MAX_SPELL_RANGE_TOLERANCE, range.Max * 0.1f);
        float const dist = p->GetExactDist(target);
        if (dist > max || (range.Min > 0.0f && dist < range.Min))
            return true;
    }
    return false;
}

// Expected heal of one rank: its base heal at the caster's level plus the caster's bonus healing times the heal's coefficient (as the
// bots' ClassicHeal::ExpectedHeal does; percentage talents left out, which only tilts towards a slightly bigger rank).
float ExpectedHeal(Player const* p, SpellInfo const* si)
{
    if (!si)
        return 0.0f;
    for (SpellEffectInfo const& eff : si->GetEffects())
    {
        if (!eff.IsEffect(SPELL_EFFECT_HEAL))
            continue;
        float heal = eff.BasePoints;
        if (eff.RealPointsPerLevel != 0.f && si->BaseLevel)
        {
            uint32 lvl = p->GetLevel();
            if (si->MaxLevel && lvl > si->MaxLevel)
                lvl = si->MaxLevel;
            if (lvl > si->BaseLevel)
                heal += eff.RealPointsPerLevel * float(lvl - si->BaseLevel);
        }
        return heal + float(p->SpellBaseHealingBonusDone(si->GetSchoolMask())) * std::max(0.0f, eff.BonusCoefficient);
    }
    return 0.0f;
}

// The smallest known rank of a direct heal that still covers `deficit`, but never one below a third of the top rank's heal (a
// tiny rank costs a global cooldown and a cast for next to nothing). 0: cast the top rank as usual.
uint32 FittingHealRank(Player const* p, uint32 spell, int64 deficit)
{
    std::vector<std::pair<float, uint32>> known;
    for (uint32 rank : SpellFamily::Ranks(spell))
        if (p->HasSpell(rank))
            if (float const heal = ExpectedHeal(p, sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE)); heal > 0.0f)
                known.emplace_back(heal, rank);
    if (known.size() < 2)
        return 0;
    std::sort(known.begin(), known.end());
    float const want = std::max(float(deficit), known.back().first / 3.0f);
    for (auto const& [heal, rank] : known)
        if (heal >= want)
            return rank == known.back().second ? 0 : rank;
    return 0;
}

// Enemies in combat within kSplashRange of the target, the target included: what Multi-Shot and Chain Lightning would hit. Not the
// idle ones next to it: those are no reason to spread the damage.
int EnemiesNearTarget(Player const* p, Unit* target)
{
    std::list<Unit*> near;
    Trinity::AnyUnfriendlyUnitInObjectRangeCheck check(target, p, kSplashRange);
    Trinity::UnitListSearcher<Trinity::AnyUnfriendlyUnitInObjectRangeCheck> searcher(target, near, check);
    Cell::VisitAllObjects(target, searcher, kSplashRange);
    int n = 1;
    for (Unit const* u : near)
    {
        if (u == target || !u->IsAlive() || !u->IsInCombat() || !p->IsValidAttackTarget(u))
            continue;
        if (Creature const* c = u->ToCreature(); c && (c->IsTotem() || c->IsCritter()))
            continue;
        ++n;
    }
    return n;
}

// A shaman's totem slots by element (Fire, Earth, Water, Air: SUMMON_SLOT_TOTEM .. SUMMON_SLOT_TOTEM_4): none of the shaman's alive within
// kTotemRange.
void FillTotemsMissing(Player const* p, LazyKey::Input& in)
{
    for (uint8 i = 0; i < 4; ++i)
    {
        ObjectGuid const guid = p->m_SummonSlot[SUMMON_SLOT_TOTEM + i];
        Creature const* totem = guid.IsEmpty() ? nullptr : ObjectAccessor::GetCreature(*p, guid);
        in.totem_missing[i] = !totem || !totem->IsAlive() || p->GetDistance(totem) > kTotemRange;
    }
}

// Keys of the trinket slots in the refused list, apart from every spell id.
constexpr uint32 kTrinketKey[2] = { 0xFFFFFF01u, 0xFFFFFF02u };
constexpr uint8  kTrinketSlot[2] = { EQUIPMENT_SLOT_TRINKET1, EQUIPMENT_SLOT_TRINKET2 };

// An on-use trinket the press may fire on its own: instant, off the global cooldown, and nothing but auras on the player (a buff or
// a shield). Not a trinket that removes crowd control (a PvP insignia, kept for that), summons, heals, hits or teleports.
bool SelfBuffTrinketReady(Player const* p, uint8 slot)
{
    Item const* item = p->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
    ItemTemplate const* tmpl = item ? item->GetTemplate() : nullptr;
    if (!tmpl)
        return false;
    for (ItemEffectEntry const* eff : tmpl->Effects)
    {
        if (!eff || eff->TriggerType != ITEM_SPELLTRIGGER_ON_USE)
            continue;
        SpellInfo const* info = sSpellMgr->GetSpellInfo(eff->SpellID, DIFFICULTY_NONE);
        if (!info || !info->IsPositive() || !NoGlobalCooldown(info) || (info->CastTimeEntry && info->CastTimeEntry->Base > 0))
            return false;
        bool any = false;
        for (SpellEffectInfo const& e : info->GetEffects())
        {
            if (!e.IsEffect())
                continue;
            if (e.Effect != SPELL_EFFECT_APPLY_AURA || e.TargetA.GetTarget() != TARGET_UNIT_CASTER ||
                e.ApplyAuraName == SPELL_AURA_MOD_SHAPESHIFT || e.ApplyAuraName == SPELL_AURA_MOUNTED)
                return false;
            any = true;
        }
        return any && !p->GetSpellHistory()->HasCooldown(info, item->GetEntry());
    }
    return false;
}

// The race's offensive cooldown the player may use now, off the global cooldown: Berserking, or Blood Fury for a physical damage
// dealer only (the Classic Blood Fury is attack power and halves the healing the orc takes, so never a tank or a healer). 0 = none.
uint32 OffensiveRacial(Player const* p, LazyKey::Input const& in)
{
    static constexpr uint32 kBerserking[] = { 26297, 26296, 20554 };
    static constexpr uint32 kBloodFury[] = { 33697, 20572 };
    for (uint32 id : kBerserking)
        if (p->HasSpell(id))
            return NoGlobalCooldown(sSpellMgr->GetSpellInfo(id, DIFFICULTY_NONE)) ? id : 0;
    bool const physical = in.role == LazyKey::Role::Dps &&
        (in.cls == LazyKey::kWarrior || in.cls == LazyKey::kRogue || in.cls == LazyKey::kHunter || in.cls == LazyKey::kPaladin ||
         (in.cls == LazyKey::kShaman && LazyKey::WantsAutoAttack(in)) || in.form == LazyKey::Form::Cat);
    if (!physical)
        return 0;
    for (uint32 id : kBloodFury)
        if (p->HasSpell(id))
            return NoGlobalCooldown(sSpellMgr->GetSpellInfo(id, DIFFICULTY_NONE)) ? id : 0;
    return 0;
}

} // namespace

std::string LazyKeyPress(Player* p, std::string const& roleArg)
{
    if (!p || !p->IsAlive() || !p->GetMap())
        return {};
    uint8 const cls = p->GetClass();
    std::vector<uint32> const& spells = LazyKey::Spells(cls);
    if (spells.empty())
        return "Lazy key: there is no rotation for your class.";

    API api(p);

    Unit* target = p->GetSelectedUnit();
    bool const valid_target = target && target->IsAlive() && p->IsValidAttackTarget(target);

    uint32 const spec = ::Playerbot::Classic::EffectiveSpecId(p);
    LazyKey::Input in;
    in.cls  = cls;
    in.role = RoleOf(p, roleArg, spec);
    in.form = FormOf(p);
    in.tree = LazyKey::TreeOfSpec(cls, spec);

    // The heal target: the group member in reach (the player included, the members' pets after them) who needs a heal most
    // (HealUrgency: anyone in danger first, then the most missing health, a member under attack and a tank before the rest).
    Unit const* healee = nullptr;
    int32 healee_pct = 100;
    int32 best = -1;
    bool healee_attacked = false, healee_tank = false;
    Group const* group = p->GetGroup();
    auto consider = [&](Unit const* m, Player const* member, bool pet)
    {
        if (!m || !m->IsAlive() || m->GetMap() != p->GetMap())
            return;
        float const dist = m == p ? 0.0f : p->GetDistance(m);
        if (m != p && (dist > kHealRange || !p->IsWithinLOSInMap(m) || !p->IsValidAssistTarget(m)))
            return;
        int32 const pct = Pct(m->GetHealth(), m->GetMaxHealth());
        if (pct < 75 && !pet)
        {
            ++in.hurt_count;
            // Prayer of Healing reaches the caster's own party within 30 yards, not the rest of a raid.
            if (dist <= kPartyHealRange && (m == p || (group && group->SameSubGroup(p, member))))
                ++in.party_hurt_count;
        }
        bool const attacked = !m->getAttackers().empty();
        bool const tank = !pet && member && ((group && (group->GetMemberFlags(member->GetGUID()) & MEMBER_FLAG_MAINTANK)) ||
                                             IsTankSpec(member->GetClass(), uint16(::Playerbot::Classic::EffectiveSpecId(member))));
        int32 const urgency = LazyKey::HealUrgency(pct, attacked, tank, pet);
        if (pct < 100 && urgency > best)
        {
            best = urgency;
            healee = m;
            healee_pct = pct;
            healee_attacked = attacked;
            healee_tank = tank;
        }
    };
    auto consider_member = [&](Player const* m)
    {
        consider(m, m, false);
        if (m && m->GetPet())
            consider(m->GetPet(), m, true);
    };
    consider_member(p);
    if (group)
        for (GroupReference const& ref : group->GetMembers())
            if (Player const* m = ref.GetSource(); m && m != p)
                consider_member(m);

    // A druid changes form by the rules, a healing priest leaves Shadowform by them: their form does not rule a spell out.
    bool const forms_by_rules = cls == CLASS_DRUID || (cls == CLASS_PRIEST && in.role == LazyKey::Role::Heal);
    for (uint32 id : spells)
    {
        uint32 const rank = api.highest_known_rank(id);
        if (p->HasSpell(rank))
        {
            in.known.push_back(id);
            if (RuledOut(p, valid_target ? target : nullptr, sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE), forms_by_rules))
                in.unusable.push_back(id);
        }
        if (api.cast_ready_in_ms(id) == 0)
            in.ready.push_back(id);
        if (p->HasAura(rank))
            in.on_self.push_back(id);
        if (valid_target && target->HasAura(rank, p->GetGUID()))
            in.on_target.push_back(id);
        if (healee && healee->HasAura(rank, p->GetGUID()))
            in.on_healee.push_back(id);
    }
    if (p->HasAura(LazyKey::Id::WeakenedSoul))
        in.on_self.push_back(LazyKey::Id::WeakenedSoul);
    if (healee && healee->HasAura(LazyKey::Id::WeakenedSoul))
        in.on_healee.push_back(LazyKey::Id::WeakenedSoul);

    in.has_healee     = healee != nullptr;
    in.healee_is_self = healee == p;
    in.healee_hp_pct  = healee ? healee_pct : 100;
    in.healee_attacked = healee_attacked;
    in.healee_is_tank = healee_tank;

    in.casting        = p->IsNonMeleeSpellCast(false, false, true);
    in.in_combat      = p->IsInCombat();
    in.has_target     = valid_target;
    in.stealthed      = p->HasStealthAura();
    in.auto_shooting  = p->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL) != nullptr;
    in.wand           = HasWand(p);
    in.has_pet        = p->GetPet() && p->GetPet()->IsAlive();
    if (in.has_pet)
    {
        Pet const* pet = p->GetPet();
        in.pet_hp_pct  = Pct(pet->GetHealth(), pet->GetMaxHealth());
        in.pet_mending = cls == CLASS_HUNTER && pet->HasAura(api.highest_known_rank(LazyKey::Id::MendPet), p->GetGUID());
    }
    if (cls == CLASS_SHAMAN)
        FillTotemsMissing(p, in);
    in.weapon_imbued  = MainHandImbued(p);
    in.swing_queued   = p->GetCurrentSpell(CURRENT_MELEE_SPELL) != nullptr;
    in.level          = int32(p->GetLevel());
    in.hp_pct         = Pct(p->GetHealth(), p->GetMaxHealth());
    in.mana_pct       = Pct(p->GetPower(POWER_MANA), p->GetMaxPower(POWER_MANA));
    in.rage           = DisplayPower(p, POWER_RAGE);
    in.energy         = DisplayPower(p, POWER_ENERGY);
    in.combo          = p->GetPower(POWER_COMBO_POINTS);

    if (valid_target)
    {
        Creature const* c = target->ToCreature();
        float const dist = p->GetDistance(target);
        in.target_in_melee        = p->IsWithinMeleeRange(target);
        in.target_in_range        = dist <= (cls == CLASS_HUNTER ? kShotRange : kSpellRange);
        in.target_behind          = target->isInBackInMap(p, kCloseRange);
        in.target_casting         = target->IsNonMeleeSpellCast(false, false, true);
        {
            // An interrupt only for a spell it can stop (the same test the bots' snapshot uses).
            Spell const* cast = target->GetCurrentSpell(CURRENT_GENERIC_SPELL);
            if (!cast)
                cast = target->GetCurrentSpell(CURRENT_CHANNELED_SPELL);
            in.target_interruptible = cast && cast->GetSpellInfo()->CanBeInterrupted(p, target);
        }
        if (cls == CLASS_HUNTER && !in.target_in_melee)
        {
            SpellInfo const* shot = sSpellMgr->GetSpellInfo(LazyKey::Id::AutoShot, DIFFICULTY_NONE);
            float const min_range = shot && shot->GetMinRange(false) > 0.0f ? shot->GetMinRange(false) : kShotMinRange;
            in.target_too_close = dist < min_range;
        }
        in.target_boss            = (c && (c->IsDungeonBoss() || c->isWorldBoss())) || target->GetMaxHealth() >= 100000;
        in.target_player          = target->IsPlayer();
        in.target_elite           = c && c->IsElite();
        in.target_big             = target->GetMaxHealth() >= 3 * uint64(p->GetMaxHealth());
        in.target_on_me           = target->GetVictim() == p;
        in.target_attacking       = target->GetVictim() != nullptr;
        in.target_undead_or_demon = (target->GetCreatureTypeMask() & CREATURE_TYPEMASK_DEMON_OR_UNDEAD) != 0;
        in.target_hp_pct          = Pct(target->GetHealth(), target->GetMaxHealth());
        if (cls == CLASS_HUNTER || cls == CLASS_SHAMAN)
            in.enemies_near_target = EnemiesNearTarget(p, target);

        // Melee swing and the pet join the fight; neither costs a global cooldown.
        if (LazyKey::WantsAutoAttack(in) && in.target_in_melee && p->GetVictim() != target)
            api.start_attack(target->GetGUID());
        LazyPress::PetAssist(api, p, target);
    }
    in.attackers_close = LazyPress::AttackersWithin(p, kCloseRange);

    // The weaves' cooldowns: the race's offensive one and the self-buff trinkets.
    in.racial = OffensiveRacial(p, in);
    if (in.racial)
    {
        in.known.push_back(in.racial);
        if (api.cast_ready_in_ms(in.racial) == 0)
            in.ready.push_back(in.racial);
    }

    uint32 const now = GameTime::GetGameTimeMS();
    uint64 const me = p->GetGUID().GetCounter();
    // A block held for one unit (an immune target, a healee that phased out) holds while that unit is still the target or the healee.
    uint64 const target_key = LazyPress::UnitKey(valid_target ? target->GetGUID() : ObjectGuid::Empty);
    uint64 const healee_key = LazyPress::UnitKey(healee ? healee->GetGUID() : ObjectGuid::Empty);
    auto refresh_blocked = [&]
    {
        in.blocked.clear();
        s_blocked.ForEachBlocked(me, now, { target_key, healee_key }, [&](uint32 id) { in.blocked.push_back(id); });
    };
    for (int i = 0; i < 2; ++i)
        in.trinket_ready[i] = SelfBuffTrinketReady(p, kTrinketSlot[i]) && !s_blocked.Blocked(me, kTrinketKey[i], now);

    // Where a choice goes: the enemy, the heal target, or the player (a spell that needs a unit) / nothing (stances, auras, areas).
    auto cast_at_of = [&](LazyKey::Choice const& c) -> ObjectGuid
    {
        switch (c.at)
        {
            case LazyKey::At::Target: return valid_target ? target->GetGUID() : ObjectGuid::Empty;
            case LazyKey::At::Healee: return healee ? healee->GetGUID() : p->GetGUID();
            case LazyKey::At::Pet:    return p->GetPetGUID();
            case LazyKey::At::Self:
            default:
            {
                SpellInfo const* info = c.spell ? sSpellMgr->GetSpellInfo(c.spell, DIFFICULTY_NONE) : nullptr;
                return info && info->NeedsExplicitUnitTarget() ? p->GetGUID() : ObjectGuid::Empty;
            }
        }
    };
    auto is_swing = [](uint32 id)
    {
        using namespace LazyKey::Id;
        return id == HeroicStrike || id == Cleave || id == Maul || id == RaptorStrike;
    };

    // Step 1, the weaves: what costs no global cooldown goes out beside the main spell. A weave that does not go out is left out of
    // this press (and, when refused, for a while); it never ends the press.
    for (int w = 0; w < kMaxWeaves; ++w)
    {
        refresh_blocked();
        LazyKey::Choice const weave = LazyKey::PickWeave(in);
        if (!weave.spell && !weave.trinket)
            break;
        uint8 const t = weave.trinket ? uint8(weave.trinket - 1) : 0;
        ObjectGuid const cast_at = weave.trinket ? ObjectGuid::Empty : cast_at_of(weave);
        Result const r = weave.trinket ? api.use_item_by_slot(INVENTORY_SLOT_BAG_0, kTrinketSlot[t]) : api.cast_spell(weave.spell, cast_at);
        Item const* trinket_item = weave.trinket ? p->GetItemByPos(INVENTORY_SLOT_BAG_0, kTrinketSlot[t]) : nullptr;
        TC_LOG_INFO("playerbot.v2", "[lazykey] {}: {} ({}) -> {} rage={} target_hp={}", p->GetName(),
                    trinket_item ? trinket_item->GetTemplate()->GetDefaultLocaleName() : SpellText(api.highest_known_rank(weave.spell)),
                    weave.why, uint32(r), in.rage, in.target_hp_pct);
        if (weave.trinket)
            in.trinket_ready[t] = false;
        else
            in.ready.erase(std::remove(in.ready.begin(), in.ready.end(), weave.spell), in.ready.end());
        if (r == Result::Ok && is_swing(weave.spell))
            in.swing_queued = true;
        if (r != Result::Ok && LazyPress::AfterRefusal(r) == LazyPress::After::Block)
            s_blocked.Block(me, weave.trinket ? kTrinketKey[t] : weave.spell, now, BlockMsFor(r),
                            r == Result::InvalidTarget ? LazyPress::UnitKey(cast_at) : 0);
    }

    // Step 2, the main spell: one cast that costs the global cooldown (and any off-GCD spell the rules put before it).
    std::string refused;
    for (int attempt = 0; attempt < kMaxPicks; ++attempt)
    {
        refresh_blocked();

        LazyKey::Choice const pick = LazyKey::Pick(in);
        if (pick.cancel_form)
        {
            // A druid (or a priest in Shadowform) about to heal: leave the form (no global cooldown) and pick the heal.
            p->RemoveAurasByType(SPELL_AURA_MOD_SHAPESHIFT);
            in.form = LazyKey::Form::None;
            continue;
        }
        if (!pick.spell)
        {
            TC_LOG_DEBUG("playerbot.v2", "[lazykey] {}: nothing ({}) hp={} mana={} rage={} energy={} combo={} target_hp={}", p->GetName(), pick.why,
                         in.hp_pct, in.mana_pct, in.rage, in.energy, in.combo, in.target_hp_pct);
            if (refused.empty() && pick.tell && LazyPress::MayTell(p))
                return pick.tell;
            return refused;
        }

        ObjectGuid const cast_at = cast_at_of(pick);
        // A gap heal in the rank that covers the healee's missing health (the next press heals again if it was not enough).
        uint32 const fitted = pick.fit_rank && healee ? FittingHealRank(p, pick.spell, int64(healee->GetMaxHealth()) - int64(healee->GetHealth())) : 0;
        Result const r = fitted ? api.cast_spell(fitted, cast_at, true) : api.cast_spell(pick.spell, cast_at);
        TC_LOG_INFO("playerbot.v2", "[lazykey] {}: {} ({}) -> {} role={} tree={} hp={} mana={} rage={} energy={} combo={} target_hp={} healee_hp={}",
                    p->GetName(), SpellText(fitted ? fitted : api.highest_known_rank(pick.spell)), pick.why, uint32(r), uint32(in.role), in.tree, in.hp_pct,
                    in.mana_pct, in.rage, in.energy, in.combo, in.target_hp_pct, in.healee_hp_pct);
        if (r == Result::Ok && PressGoesOn(api, pick.spell))
        {
            // No global cooldown spent: the same press goes on to the next spell.
            in.ready.erase(std::remove(in.ready.begin(), in.ready.end(), pick.spell), in.ready.end());
            if (is_swing(pick.spell))
                in.swing_queued = true;
            continue;
        }
        if (r == Result::Ok)
            return refused;
        if (LazyPress::AfterRefusal(r) == LazyPress::After::Stop)
        {
            // Out of range or line of sight: nothing else in the rotation reaches further, so the press ends, and says why.
            if (r == Result::OutOfRange && refused.empty() && LazyPress::MayTell(p))
                return "Lazy key: " + std::string(SpellText(api.highest_known_rank(pick.spell))) + " is out of range or line of sight.";
            return refused;
        }
        // Refused (no mana, no proc, wrong stance or weapon, immune target...): leave it out for a while and pick the next step.
        s_blocked.Block(me, pick.spell, now, BlockMsFor(r), r == Result::InvalidTarget ? LazyPress::UnitKey(cast_at) : 0);
        if (r == Result::NotEnoughResource && cls != CLASS_WARRIOR && cls != CLASS_ROGUE
            && in.form != LazyKey::Form::Bear && in.form != LazyKey::Form::Cat)
            refused = "Lazy key: out of mana or reagents for " + std::string(SpellText(api.highest_known_rank(pick.spell))) + ", skipping it.";
    }
    return refused;
}

} // namespace Playerbot
