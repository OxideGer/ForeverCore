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

#include "Session.h"
#include "Game/BotLink.h"
#include "Game/Hazards.h"
#include "Game/Mover.h"
#include "Rules/BehaviorTree.h"
#include "Rules/SpellNeeds.h"

#include "LazyKeyGame.h"
#include "LazyKeyPress.h"

#include "Creature.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Loot.h"
#include "LootPackets.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Pet.h"
#include "Player.h"
#include "QuestPackets.h"
#include "Spell.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WorldSession.h"

#include <algorithm>

namespace SelfBot
{
namespace
{
    constexpr uint32 kRefusedMs      = 5000;
    constexpr uint32 kPullMs         = 5000;
    constexpr float  kSegment        = 6.0f;        // yards walked before the player can take over
    constexpr float  kAssistRange    = 40.0f;
    constexpr float  kSupportRange   = 30.0f;
    constexpr int32  kBackupKickMs   = 700;

    int32 Pct(int64 value, int64 max) { return max > 0 ? int32(value * 100 / max) : 100; }
    int32 HealthPct(Unit const* unit) { return Pct(unit->GetHealth(), unit->GetMaxHealth()); }

    bool Later(uint32 now, uint32 when) { return int32(now - when) >= 0; }

    struct Tick
    {
        Player* player;
        Session& session;
        Config const& config;
        uint32 now;
        Settings const& set;
        Build build;
        RoleChoice role;
        Unit* target;
        std::vector<Circle> zones;
        bool standing;          // neither the player nor the module moves the character
        bool drive;
        bool mayFace;           // Facing is on and the player has let go of the keys
    };

    template <class F>
    void ForGroup(Player const* player, F&& visit)      // the others, in the world on the same map
    {
        if (Group const* group = player->GetGroup())
            for (GroupReference const& ref : group->GetMembers())
                if (Player* member = ref.GetSource(); member && member != player && member->IsInWorld() && member->GetMap() == player->GetMap())
                    visit(member);
    }

    bool CanAttack(Player const* player, Unit const* unit)
    {
        return unit && unit->IsAlive() && unit->IsInWorld() && player->IsValidAttackTarget(unit);
    }

    bool FightsUs(Player const* player, Unit const* enemy)
    {
        if (enemy->IsInCombatWith(player))
            return true;
        if (Pet const* pet = player->GetPet(); pet && enemy->IsInCombatWith(pet))
            return true;
        bool fights = false;
        ForGroup(player, [&](Player const* member) { fights = fights || enemy->IsInCombatWith(member); });
        return fights;
    }

    // The selection wins, also when it is an enemy nobody fights yet: then nothing is attacked.
    Unit* ChooseTarget(Player* player, Session const& session, RoleChoice role, uint32 now)
    {
        Settings const& set = session.settings;
        if (!set.Has(Combat))
            return nullptr;
        Unit* const victim = player->GetVictim();
        if (Unit* selected = player->GetSelectedUnit(); CanAttack(player, selected))
        {
            if (selected == victim || selected->GetGUID() == session.pull)
                return selected;
            return set.Has(Engage) && FightsUs(player, selected) && !selected->HasBreakableByDamageCrowdControlAura() ? selected : nullptr;
        }
        if (!set.Has(Targeting))
            return nullptr;
        if (CanAttack(player, victim))
            return victim;

        Unit* best = nullptr;
        auto const consider = [&](Unit* enemy)
        {
            if (CanAttack(player, enemy) && player->IsWithinDistInMap(enemy, kAssistRange) && player->IsWithinLOSInMap(enemy)
                && !enemy->HasBreakableByDamageCrowdControlAura() && (!best || enemy->GetHealth() < best->GetHealth()))
                best = enemy;
        };
        // A tank picks up what is on the others first, but not while the player runs somewhere else.
        if (role == RoleChoice::Tank && !session.hands.PlayerSteers(now) && set.Has(Aggro | Engage))
            ForGroup(player, [&](Player const* member) { for (Unit* enemy : member->getAttackers()) consider(enemy); });
        if (!best)
            for (Unit* enemy : player->getAttackers())
                consider(enemy);
        return best;
    }

    bool PlaysInMelee(uint8 cls, int tree, RoleChoice role)
    {
        switch (cls)
        {
            case CLASS_WARRIOR: case CLASS_ROGUE: return true;
            case CLASS_PALADIN: return role != RoleChoice::Healer;
            case CLASS_SHAMAN:  return tree == 2 && role != RoleChoice::Healer;
            case CLASS_DRUID:   return tree == 2 && role != RoleChoice::Healer;
            default:            return false;
        }
    }

    // ------------------------------------------------------------------------------------------------------------------- raid plan

    bool CanKick(uint8 cls)
    {
        return cls == CLASS_WARRIOR || cls == CLASS_ROGUE || cls == CLASS_SHAMAN || cls == CLASS_MAGE;
    }

    // The member who interrupts first: the lowest guid among those who can, near the player. Everybody works out the same one.
    Player const* LeadKicker(Player const* player)
    {
        Player const* lead = CanKick(player->GetClass()) ? player : nullptr;
        ForGroup(player, [&](Player const* member)
        {
            if (member->IsAlive() && CanKick(member->GetClass()) && player->IsWithinDistInMap(member, kSupportRange)
                && (!lead || member->GetGUID() < lead->GetGUID()))
                lead = member;
        });
        return lead;
    }

    bool IsHealer(Player const* player)
    {
        return LazyKeyModule::RoleOfSpec(player->GetClass(), LazyKeyModule::EffectiveSpecId(player)) == LazyKeyModule::SpecRole::Healer;
    }

    // The raid subgroups this healer looks after (a bit per subgroup), dealt out in turn among the healers; 0 = no share-out.
    uint32 HealGroups(Player const* player)
    {
        Group const* group = player->GetGroup();
        if (!group || !group->isRaidGroup())
            return 0;
        std::vector<ObjectGuid> healers = { player->GetGUID() };
        std::vector<uint8> subgroups = { player->GetSubGroup() };
        ForGroup(player, [&](Player const* member)
        {
            if (IsHealer(member))
                healers.push_back(member->GetGUID());
            if (std::ranges::find(subgroups, member->GetSubGroup()) == subgroups.end())
                subgroups.push_back(member->GetSubGroup());
        });
        if (healers.size() < 2)
            return 0;
        std::ranges::sort(healers);
        std::ranges::sort(subgroups);
        size_t const me = size_t(std::ranges::find(healers, player->GetGUID()) - healers.begin());
        uint32 mask = 0;
        for (size_t i = 0; i < std::max(subgroups.size(), healers.size()); ++i)
            if (i % healers.size() == me)
                mask |= 1u << subgroups[i % subgroups.size()];
        return mask;
    }

    // -------------------------------------------------------------------------------------------------------------------- routine

    LazyKeyModule::PressOptions OptionsFor(Tick const& t)
    {
        Player const* const player = t.player;
        uint32 const features = t.set.features;
        bool const tank = t.role == RoleChoice::Tank;

        LazyKeyModule::PressOptions o;
        o.role = tank ? "tank" : t.role == RoleChoice::Healer ? "heal" : "dps";
        o.ownTarget = true;
        o.target = t.target;
        o.tree = t.build.tree;
        o.allow = [features, tank](uint32 spell) { return Allowed(features, spell, tank); };
        o.autoAttack = t.set.Has(Combat | AutoAttack);
        o.pet = t.set.Has(PetControl);
        o.face = t.mayFace;
        o.trinkets = false;                 // one rule for every class, UseTrinket
        o.interrupt = t.set.Has(Interrupt);
        o.fitHealRank = t.set.Has(ManaManagement);
        o.dotsOnly = DotsOnly(t.set.style, player->GetClass(), t.build);
        if (t.set.plan || t.set.mode == Mode::Raid)
            if (Player const* lead = LeadKicker(player); lead && lead != player)
                o.interruptLastMs = kBackupKickMs;

        bool const raid = player->GetGroup() && player->GetGroup()->isRaidGroup();
        uint32 const others = raid ? HealRaid : HealGroup;
        uint32 const groups = t.set.plan ? HealGroups(player) : 0;
        o.mayHeal = [player, features, others, groups](Player const* member)
        {
            if (!(features & SelfBot::Heal))
                return false;
            if (member == player)
                return (features & HealSelf) != 0;
            return (features & others) && (!groups || (groups & (1u << member->GetSubGroup())) || HealthPct(member) <= 35);
        };
        return o;
    }

    // The player's own rotation, when there is one for this tree. True = it acted, or nothing else may (its "fill" is off).
    bool PlayOwn(Tick& t, Unit* target)
    {
        Rotation const& own = t.session.rotation;
        if (!own.PlaysTree(t.build.tree))
            return false;
        LazyKeyModule::PressOptions const o = OptionsFor(t);
        OwnRotation::Orders orders;
        orders.target = target;
        orders.features = t.set.features;
        orders.tank = t.role == RoleChoice::Tank;
        orders.face = t.mayFace;
        orders.fitHealRank = o.fitHealRank;
        orders.startMelee = PlaysInMelee(t.player->GetClass(), t.build.tree, t.role);
        orders.interruptLastMs = o.interruptLastMs;
        orders.mayHeal = o.mayHeal;
        return OwnRotation::Play(t.player, own, t.session.memory, orders, t.now) || !own.fill;
    }

    void Press(Player* player, LazyKeyModule::PressOptions const& options)
    {
        if (player->GetClass() == CLASS_WARLOCK)
            LazyKeyModule::LazyLockPress(player, options);
        else
            LazyKeyModule::LazyKeyPress(player, options);
    }

    bool SomebodyHurt(Tick const& t, int32 below)
    {
        LazyKeyModule::PressOptions const o = OptionsFor(t);
        auto const hurt = [&](Player const* member) { return member->IsAlive() && o.mayHeal(member) && HealthPct(member) < below; };
        bool found = hurt(t.player);
        ForGroup(t.player, [&](Player const* member) { found = found || (t.player->IsWithinDistInMap(member, kAssistRange) && hurt(member)); });
        return found;
    }

    bool HealOnly(Tick& t)
    {
        if (t.player->IsInCombat() && PlayOwn(t, nullptr))
            return true;
        if (!SomebodyHurt(t, 85))
            return false;
        LazyKeyModule::PressOptions o = OptionsFor(t);
        o.target = nullptr;
        Press(t.player, o);
        return true;
    }

    // Alone and nearly dead, a paladin, priest, shaman or druid of a damage or tank build heals itself. Not out of an animal form.
    bool RescueSelf(Tick& t)
    {
        LazyKeyModule::PressOptions o = OptionsFor(t);
        o.role = "heal";
        o.target = nullptr;
        o.allow = [features = t.set.features](uint32 spell) { return NeedsOf(spell, false) == uint32(SelfBot::Heal) && Allowed(features, spell, false); };
        o.mayHeal = [player = t.player](Player const* member) { return member == player; };
        Press(t.player, o);
        return t.player->IsNonMeleeSpellCast(false, false, true);
    }

    bool Fight(Tick& t)
    {
        if (t.mayFace && t.standing && !t.player->isInFront(t.target) && !t.player->IsNonMeleeSpellCast(false))
            t.player->SetFacingToObject(t.target);
        if (PlayOwn(t, t.target))
            return true;
        Press(t.player, OptionsFor(t));
        return true;
    }

    // Buffs, the pet and mana (Life Tap, Evocation) between fights. No stances or forms: those come with the fight. Mana only while
    // standing: a step would break the channel and waste its long cooldown.
    bool Upkeep(Tick& t)
    {
        t.session.nextUpkeepMs = t.now + 1500;
        LazyKeyModule::PressOptions o = OptionsFor(t);
        o.target = nullptr;
        o.allow = [features = t.set.features, standing = t.standing](uint32 spell)
        {
            uint32 const needs = NeedsOf(spell, false);
            return (needs == AutoBuff || needs == PetControl || (needs == ManaManagement && standing)) && Allowed(features, spell, false);
        };
        Press(t.player, o);
        return false;
    }

    bool UseTrinket(Tick& t)
    {
        for (uint8 slot : { EQUIPMENT_SLOT_TRINKET1, EQUIPMENT_SLOT_TRINKET2 })
        {
            uint32 const spellId = LazyKeyModule::EquippedOnUseSpell(t.player, slot);
            SpellInfo const* info = spellId ? sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE) : nullptr;
            // Self-buffs only: no enemy to pick, no teleport or summon.
            if (!info || !info->IsPositive() || !info->HasEffect(SPELL_EFFECT_APPLY_AURA) || (info->GetExplicitTargetMask() & TARGET_FLAG_UNIT_ENEMY))
                continue;
            if (LazyKeyModule::IsEquippedItemReady(t.player, slot))
                LazyKeyModule::UseEquippedItem(t.player, slot);
        }
        return false;       // costs no global cooldown: the rotation goes on in the same tick
    }

    // -------------------------------------------------------------------------------------------------------------------- support

    bool CastSupport(Tick& t, uint32 spell, Unit* on)
    {
        if (auto it = t.session.refused.find(spell); it != t.session.refused.end() && !Later(t.now, it->second))
            return false;
        if (!t.player->HasSpell(LazyKeyModule::HighestKnownRank(t.player, spell)) || !LazyKeyModule::IsReady(t.player, spell))
            return false;
        LazyKeyModule::CastOptions how;
        how.face = t.mayFace;
        LazyKeyModule::CastOutcome const outcome = LazyKeyModule::CastSpell(t.player, spell, on, how);
        if (outcome == LazyKeyModule::CastOutcome::Cast)
            return true;
        t.session.refused[spell] = t.now + kRefusedMs;
        return false;
    }

    struct Cure { uint8 cls; uint32 spell; uint32 types; };
    constexpr uint32 kMagic = 1u << DISPEL_MAGIC, kCurse = 1u << DISPEL_CURSE, kDisease = 1u << DISPEL_DISEASE, kPoison = 1u << DISPEL_POISON;
    constexpr Cure kCures[] =
    {
        { CLASS_PALADIN, 4987, kMagic | kDisease | kPoison },   // Cleanse
        { CLASS_PALADIN, 1152, kDisease | kPoison },            // Purify
        { CLASS_PRIEST,  527,  kMagic },                        // Dispel Magic
        { CLASS_PRIEST,  552,  kDisease },                      // Abolish Disease
        { CLASS_PRIEST,  528,  kDisease },                      // Cure Disease
        { CLASS_SHAMAN,  526,  kPoison },                       // Cure Poison
        { CLASS_SHAMAN,  2870, kDisease },                      // Cure Disease
        { CLASS_DRUID,   2893, kPoison },                       // Abolish Poison
        { CLASS_DRUID,   8946, kPoison },                       // Cure Poison
        { CLASS_DRUID,   2782, kCurse },                        // Remove Curse
        { CLASS_MAGE,    475,  kCurse },                        // Remove Lesser Curse
    };

    bool CureSomebody(Tick& t)
    {
        uint32 const wanted = (t.set.Has(Dispel) ? kMagic : 0) | (t.set.Has(Cleanse) ? kCurse | kDisease | kPoison : 0);
        std::vector<Player*> members = { t.player };
        ForGroup(t.player, [&](Player* member)
        {
            if (member->IsAlive() && t.player->IsWithinDistInMap(member, kSupportRange) && t.player->IsWithinLOSInMap(member))
                members.push_back(member);
        });
        for (Cure const& cure : kCures)
        {
            if (cure.cls != t.player->GetClass() || !(cure.types & wanted) || !t.player->HasSpell(LazyKeyModule::HighestKnownRank(t.player, cure.spell)))
                continue;
            for (Player* member : members)
            {
                DispelChargesList found;
                member->GetDispellableAuraList(t.player, cure.types & wanted, found);
                // Abolish Poison and Abolish Disease go on working: not a second one on top.
                if (!found.empty() && !member->HasAura(LazyKeyModule::HighestKnownRank(t.player, cure.spell)) && CastSupport(t, cure.spell, member))
                    return true;
            }
        }
        return false;
    }

    bool ResurrectSelected(Tick& t)
    {
        Unit* selected = t.player->GetSelectedUnit();
        Player* dead = selected ? selected->ToPlayer() : nullptr;
        if (!dead || dead->IsAlive() || dead->IsResurrectRequested() || !t.player->IsInSameGroupWith(dead) && !t.player->IsInSameRaidWith(dead))
            return false;
        uint32 const spell = t.player->GetClass() == CLASS_PRIEST ? 2006 : t.player->GetClass() == CLASS_PALADIN ? 7328
                           : t.player->GetClass() == CLASS_SHAMAN ? 2008 : 0;
        return spell && CastSupport(t, spell, dead);
    }

    // -------------------------------------------------------------------------------------------------------------------- comfort

    // The strongest usable item of the subclass whose spell passes the test.
    template <class Test>
    Item* BestItem(Player const* player, uint32 subclass, Test&& fits)
    {
        Item* best = nullptr;
        player->ForEachItem(ItemSearchLocation::Inventory, [&](Item* item)
        {
            ItemTemplate const* data = item->GetTemplate();
            if (data->GetClass() != ITEM_CLASS_CONSUMABLE || data->GetSubClass() != subclass || item->GetBonding() == BIND_QUEST)
                return ItemSearchCallbackResult::Continue;
            uint32 const spell = LazyKeyModule::OnUseSpell(item);
            SpellInfo const* info = spell ? sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE) : nullptr;
            if (info && fits(info) && player->CanUseItem(item) == EQUIP_ERR_OK && LazyKeyModule::IsItemReady(player, item)
                && (!best || data->GetBaseRequiredLevel() > best->GetTemplate()->GetBaseRequiredLevel()))
                best = item;
            return ItemSearchCallbackResult::Continue;
        });
        return best;
    }

    bool DrinkPotion(Tick& t)
    {
        bool const health = HealthPct(t.player) < 25;
        bool const mana = t.player->GetMaxPower(POWER_MANA) > 0 && t.player->GetPowerType() == POWER_MANA
            && Pct(t.player->GetPower(POWER_MANA), t.player->GetMaxPower(POWER_MANA)) < 12;
        if (!health && !mana)
            return false;
        t.session.nextComfortMs = t.now + 1500;
        Item* potion = BestItem(t.player, ITEM_SUBCLASS_POTION, [&](SpellInfo const* info)
        {
            return health ? info->HasEffect(SPELL_EFFECT_HEAL) : info->HasEffect(SPELL_EFFECT_ENERGIZE);
        });
        return potion && LazyKeyModule::UseItem(t.player, potion) == LazyKeyModule::CastOutcome::Cast;
    }

    bool Eating(Player const* player) { return player->IsSitState() && player->HasAuraType(SPELL_AURA_MOD_REGEN); }
    bool Drinking(Player const* player) { return player->IsSitState() && player->HasAuraType(SPELL_AURA_MOD_POWER_REGEN); }

    bool EatAndDrink(Tick& t)
    {
        bool const usesMana = t.player->GetMaxPower(POWER_MANA) > 0;
        bool const hungry = HealthPct(t.player) < 70 && !Eating(t.player);
        bool const thirsty = usesMana && Pct(t.player->GetPower(POWER_MANA), t.player->GetMaxPower(POWER_MANA)) < 60 && !Drinking(t.player);
        if (!hungry && !thirsty)
            return false;
        t.session.nextComfortMs = t.now + 1500;
        // Food with a buff costs something: ordinary quality only.
        Item* item = BestItem(t.player, ITEM_SUBCLASS_FOOD_DRINK, [&](SpellInfo const* info)
        {
            return info->HasAura(hungry ? SPELL_AURA_MOD_REGEN : SPELL_AURA_MOD_POWER_REGEN);
        });
        if (!item || item->GetQuality() > ITEM_QUALITY_NORMAL)
            return false;
        return LazyKeyModule::UseItem(t.player, item) == LazyKeyModule::CastOutcome::Cast;
    }

    // Once per selection, the way the client's right-click asks for it.
    bool OpenSelected(Tick& t)
    {
        Unit* selected = t.player->GetSelectedUnit();
        Creature* creature = selected ? selected->ToCreature() : nullptr;
        if (!creature || creature->GetGUID() == t.session.opened || !t.player->GetLootGUID().IsEmpty()
            || !t.player->IsWithinDistInMap(creature, INTERACTION_DISTANCE))
            return false;
        WorldSession* session = t.player->GetSession();
        if (!creature->IsAlive())
        {
            Loot const* loot = t.set.Has(LootWindow) ? creature->GetLootForPlayer(t.player) : nullptr;
            if (!loot || loot->isLooted())
                return false;
            t.session.opened = creature->GetGUID();
            WorldPackets::Loot::LootUnit request{ WorldPacket(CMSG_LOOT_UNIT) };
            request.Unit = creature->GetGUID();
            session->HandleLootOpcode(request);
            return true;
        }
        if (!t.set.Has(Npc) || !t.player->GetNPCIfCanInteractWith(creature->GetGUID(), UNIT_NPC_FLAG_QUESTGIVER, UNIT_NPC_FLAG_2_NONE))
            return false;
        t.session.opened = creature->GetGUID();
        WorldPackets::Quest::QuestGiverHello request{ WorldPacket(CMSG_QUEST_GIVER_HELLO) };
        request.QuestGiverGUID = creature->GetGUID();
        session->HandleQuestgiverHelloOpcode(request);
        return true;
    }

    // ------------------------------------------------------------------------------------------------------------------- movement

    bool LeaveHazard(Tick& t)
    {
        Spot const here{ t.player->GetPositionX(), t.player->GetPositionY() };
        Spot const anchor = t.target ? Spot{ t.target->GetPositionX(), t.target->GetPositionY() } : here;
        float const reach = t.drive ? 20.0f : 5.0f;
        int tries = 0;
        for (Spot const& exit : Exits(t.zones, here, anchor, reach))
        {
            if (++tries > 6)        // each try is a path search
                break;
            if (Mover::StepOut(t.player, exit, kSegment))
                return true;
        }
        return false;
    }

    bool Approach(Tick& t)
    {
        bool const melee = PlaysInMelee(t.player->GetClass(), t.build.tree, t.role);
        float const distance = t.player->GetDistance(t.target);
        float stop = 0.0f;
        if (melee)
        {
            if (t.player->IsWithinMeleeRange(t.target))
                return false;
            stop = std::max(1.0f, t.player->GetMeleeRange(t.target) * 0.7f);
        }
        else
        {
            if (!t.drive || (distance <= 28.0f && t.player->IsWithinLOSInMap(t.target)))
                return false;
            stop = distance > 28.0f ? 25.0f : std::max(5.0f, distance - 5.0f);
        }
        float const beyond = t.player->GetExactDist2d(t.target) - stop;
        if (t.drive ? distance > kAssistRange : (beyond > 3.5f || t.target != t.player->GetSelectedUnit()))
            return false;
        // Never into a ring the character would have to leave again.
        if (t.set.Has(Avoidance))
        {
            float const share = beyond / std::max(0.1f, t.player->GetExactDist2d(t.target));
            Spot const end{ t.player->GetPositionX() + (t.target->GetPositionX() - t.player->GetPositionX()) * share,
                            t.player->GetPositionY() + (t.target->GetPositionY() - t.player->GetPositionY()) * share };
            if (InAny(t.zones, end, 0.5f))
                return false;
        }
        return Mover::StepTo(t.player, t.target->GetPositionX(), t.target->GetPositionY(), t.target->GetPositionZ(), t.drive ? kSegment : 3.0f, stop);
    }

    // ---------------------------------------------------------------------------------------------------------------------- tree

    std::vector<Branch<Tick>> const& Tree()
    {
        auto const mayStep = [](Tick const& t)
        {
            return t.set.Has(Move) && t.standing && t.session.hands.MayWalk(t.now) && Mover::CanWalk(t.player);
        };
        static std::vector<Branch<Tick>> const tree =
        {
            { "avoiding", [=](Tick& t) { return t.set.Has(Avoidance) && mayStep(t) && !t.zones.empty(); }, LeaveHazard },
            { "potion", [](Tick& t) { return t.set.Has(AutoPotion) && t.player->IsInCombat() && Later(t.now, t.session.nextComfortMs); }, DrinkPotion },
            { "rescue", [](Tick& t)
                {
                    return t.role != RoleChoice::Healer && t.player->IsInCombat() && !t.player->GetGroup() && t.set.Has(SelfBot::Heal | HealSelf)
                        && LazyKey::CanHeal(t.player->GetClass()) && HealthPct(t.player) <= 35 && t.player->GetShapeshiftForm() == FORM_NONE
                        && !t.player->isMoving();
                }, RescueSelf },
            { "curing", [](Tick& t)
                {
                    return (t.set.features & (Dispel | Cleanse)) && !t.player->IsNonMeleeSpellCast(false)
                        && !(t.role == RoleChoice::Healer && SomebodyHurt(t, 40));
                }, CureSomebody },
            { "closing", [=](Tick& t) { return t.target && mayStep(t) && !t.player->IsNonMeleeSpellCast(false); }, Approach },
            { "trinket", [](Tick& t) { return t.target && t.set.Has(Trinkets) && t.player->IsInCombat() && HealthPct(t.target) >= 50; }, UseTrinket },
            { "fighting", [](Tick& t) { return t.target != nullptr; }, Fight },
            { "healing", [](Tick& t) { return t.role == RoleChoice::Healer && t.set.Has(SelfBot::Heal); }, HealOnly },
            { "resurrecting", [](Tick& t) { return t.set.Has(Resurrect) && t.standing && !t.player->IsInCombat() && !t.player->IsNonMeleeSpellCast(false); },
                ResurrectSelected },
            { "opening", [](Tick& t) { return (t.set.features & (LootWindow | Npc)) && t.standing && !t.player->IsInCombat() && !t.player->IsNonMeleeSpellCast(false); },
                OpenSelected },
            { "resting", [](Tick& t)
                {
                    return t.set.Has(AutoRecovery) && t.standing && !t.player->IsInCombat() && !t.player->IsNonMeleeSpellCast(false)
                        && Later(t.now, t.session.nextComfortMs);
                }, EatAndDrink },
            // Whoever sits and eats is left in peace; a buff would make them stand up.
            { "resting", [](Tick& t) { return !t.player->IsInCombat() && !t.player->IsStandState(); }, [](Tick&) { return true; } },
            { "idle", [](Tick& t) { return !t.player->IsInCombat() && !t.player->HasStealthAura() && Later(t.now, t.session.nextUpkeepMs); }, Upkeep },
        };
        return tree;
    }
}

void Session::Start(uint32 now)
{
    active = true;
    goal = "idle";
    nextTickMs = nextUpkeepMs = nextComfortMs = now;
    hands.Start(now);
    pull.Clear();
    opened.Clear();
    refused.clear();
}

void Session::Stop()
{
    active = false;
    goal = "idle";
    pull.Clear();
    settings.EndSession();
}

void Session::SetRotation(std::string name, Rotation own)
{
    rotationName = std::move(name);
    rotation = std::move(own);
    memory = {};
}

int OwnRotationState(Player const* player, Session const& session)
{
    return session.rotation.lines.empty() ? 0 : session.rotation.PlaysTree(BuildOf(player).tree) ? 1 : 2;
}

Build BuildOf(Player const* player)
{
    Build build = ChooseBuild(player->GetClass(), LazyKeyModule::TalentPointsPerTree(player), BotLink::AssignedSpec(player));
    if (build.from == From::Unknown)        // no talents yet, or a layout that cannot be read: LazyKey's signature spells
    {
        build.spec = LazyKeyModule::EffectiveSpecId(player);
        build.tree = TreeOf(player->GetClass(), build.spec);
    }
    return build;
}

RoleChoice RoleOf(Player const* player, Settings const& settings, Build const& build)
{
    ShapeshiftForm const form = player->GetShapeshiftForm();
    return PlayedRole(settings.role, player->GetClass(), build, form == FORM_BEAR_FORM || form == FORM_DIRE_BEAR_FORM);
}

void Decide(Player* player, Session& session, Config const& config, uint32 now)
{
    if (!session.pull.IsEmpty() && Later(now, session.pullUntilMs))
        session.pull.Clear();

    // Watched every tick, also while something else rules the character: the pause after a key press starts with the last one.
    bool const walking = Mover::Walking(player), playerMoves = Mover::PlayerMoves(player);
    session.hands.See(now, playerMoves, walking);

    if (!player->IsAlive() || player->IsMounted() || player->IsInFlight() || player->GetVehicle() || player->IsBeingTeleported()
        || player->HasUnitState(UNIT_STATE_LOST_CONTROL) || player->IsCharmed()
        || (!config.battlegrounds && player->GetMap()->IsBattlegroundOrArena()))
    {
        session.goal = "waiting";
        return;
    }

    Build const build = BuildOf(player);
    RoleChoice const role = RoleOf(player, session.settings, build);
    Tick t{ player, session, config, now, session.settings, build, role, ChooseTarget(player, session, role, now), {},
            !walking && !playerMoves, config.drive && session.settings.steer == Steer::Drive,
            session.settings.Has(Facing) && session.hands.MayTurn(now) };
    if (session.settings.Has(Avoidance | Move))
        t.zones = HazardsNear(player, t.drive ? 40.0f : 25.0f);

    std::string_view const goal = RunFirst(Tree(), t);
    session.goal = goal.empty() ? "idle" : goal;
}

bool RequestPull(Player* player, Session& session, uint32 now)
{
    Unit* enemy = player->GetSelectedUnit();
    if (!session.active || !session.settings.Has(Combat) || player->GetGroup() || player->GetMap()->Instanceable() || !CanAttack(player, enemy)
        || !enemy->IsCreature() || !player->IsWithinMeleeRange(enemy) || !player->isInFront(enemy) || player->isMoving())
        return false;
    session.pull = enemy->GetGUID();
    session.pullUntilMs = now + kPullMs;
    return true;
}

std::string GroupText(Player const* player, Session const& session)
{
    Settings const& set = session.settings;
    Group const* group = player->GetGroup();
    uint32 members = 1, online = 1, alive = player->IsAlive() ? 1 : 0;
    std::string tank = "none", assist = "none";
    if (group)
    {
        members = group->GetMembersCount();
        online = alive = 0;
        for (Group::MemberSlot const& slot : group->GetMemberSlots())
        {
            if (slot.flags & MEMBER_FLAG_MAINTANK)
                tank = slot.name;
            if (slot.flags & MEMBER_FLAG_MAINASSIST)
                assist = slot.name;
            if (Player const* member = ObjectAccessor::FindConnectedPlayer(slot.guid))
            {
                ++online;
                alive += member->IsAlive() ? 1 : 0;
            }
        }
    }
    for (std::string* name : { &tank, &assist })        // the answer is split at blanks
        std::ranges::replace(*name, ' ', '_');

    Player const* const kicker = LeadKicker(player);
    std::string focus;
    if (uint32 const mask = set.plan && RoleOf(player, set, BuildOf(player)) == RoleChoice::Healer ? HealGroups(player) : 0)
        for (uint32 i = 0; i < 8; ++i)
            if (mask & (1u << i))
                focus += (focus.empty() ? "" : ",") + std::to_string(i + 1);

    std::string out = !group ? "group=none" : group->isRaidGroup() ? "group=raid" : "group=party";
    out += " members=" + std::to_string(members) + " online=" + std::to_string(online) + " alive=" + std::to_string(alive)
        + " dead=" + std::to_string(online - alive);
    if (group && group->isRaidGroup())
        out += " subgroup=" + std::to_string(player->GetSubGroup() + 1);
    out += " maintank=" + tank + " mainassist=" + assist;
    out += " mode=" + std::string(kModeNames[size_t(set.mode)]) + " role=" + std::string(kRoleNames[size_t(set.role)]);
    out += set.plan ? " plan=1" : " plan=0";
    out += " kick=" + (kicker ? kicker->GetName() : std::string("-"));
    out += " focus=" + (focus.empty() ? std::string("-") : focus) + " rule=-";
    return out;
}
}
