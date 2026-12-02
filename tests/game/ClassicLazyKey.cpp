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

#include "tc_catch2.h"

#include "../../src/modules/PlayerbotV2/Combat/LazyKey.h"

using namespace Playerbot::LazyKey;

namespace
{
// A level 60 character of the class with every spell of its rules known and ready, in combat with a fresh target in melee and in range,
// full mana and energy, 50 rage, no combo points, nobody hurt.
Input Fresh(uint8_t cls, Role role = Role::Dps)
{
    Input in;
    in.cls = cls;
    in.role = role;
    in.known = Spells(cls);
    in.ready = Spells(cls);
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_on_me = true;
    in.target_attacking = true;
    in.rage = 50;
    in.has_healee = true;
    in.healee_is_self = true;
    in.healee_hp_pct = 100;
    return in;
}

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
}

TEST_CASE("Nothing happens while a cast is going", "[ClassicLazyKey]")
{
    Input in = Fresh(kMage);
    in.casting = true;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("A warrior tank goes into Defensive Stance, then taunts a target that hits someone else", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior, Role::Tank);
    in.form = Form::Battle;
    CHECK(Pick(in).spell == Id::DefensiveStance);
    in.form = Form::Defensive;
    in.target_on_me = false;
    CHECK(Pick(in).spell == Id::Taunt);
    in.target_on_me = true;
    CHECK(Pick(in).spell == Id::ShieldBlock);
    Drop(in.ready, Id::ShieldBlock);
    CHECK(Pick(in).spell == Id::Revenge);
}

TEST_CASE("A damage warrior executes, uses procs, then its strike, and dumps rage into Heroic Strike", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior);
    in.form = Form::Battle;
    in.on_self.push_back(Id::BattleShout);
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::Execute);
    in.target_hp_pct = 80;
    CHECK(Pick(in).spell == Id::Overpower);
    in.blocked.push_back(Id::Overpower);              // no dodge to overpower: refused, left out
    CHECK(Pick(in).spell == Id::MortalStrike);
    Drop(in.ready, Id::MortalStrike);
    Drop(in.ready, Id::Bloodthirst);
    Drop(in.ready, Id::Whirlwind);
    in.rage = 70;
    CHECK(Pick(in).spell == Id::HeroicStrike);
    CHECK(OffGlobalCooldown(Id::HeroicStrike));
}

TEST_CASE("A low level warrior keeps Rend up and spends rage on Heroic Strike", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior);
    in.known = { Id::HeroicStrike, Id::Rend, Id::BattleShout, Id::Charge };
    in.ready = in.known;
    in.form = Form::Battle;
    in.on_self.push_back(Id::BattleShout);
    in.rage = 20;
    CHECK(Pick(in).spell == Id::Rend);
    in.on_target.push_back(Id::Rend);
    CHECK(Pick(in).spell == Id::HeroicStrike);
}

TEST_CASE("A paladin seals, judges, and saves Exorcism for undead and demons", "[ClassicLazyKey]")
{
    Input in = Fresh(kPaladin);
    Drop(in.known, Id::SealOfCommand);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.on_self.push_back(Id::SealOfRighteousness);
    CHECK(Pick(in).spell == Id::Judgement);
    in.target_undead_or_demon = true;
    CHECK(Pick(in).spell == Id::Exorcism);
}

TEST_CASE("A hunter starts Auto Shot, marks, stings, and goes to melee strikes up close", "[ClassicLazyKey]")
{
    Input in = Fresh(kHunter);
    in.on_self.push_back(Id::AspectOfTheHawk);
    in.target_in_melee = false;
    in.target_boss = true;
    Drop(in.ready, Id::BestialWrath);
    Drop(in.ready, Id::RapidFire);
    CHECK(Pick(in).spell == Id::AutoShot);
    in.auto_shooting = true;
    CHECK(Pick(in).spell == Id::HuntersMark);
    in.on_target.push_back(Id::HuntersMark);
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.target_in_melee = true;
    CHECK(Pick(in).spell == Id::MongooseBite);
}

TEST_CASE("A rogue keeps Slice and Dice and spends five points on Eviscerate", "[ClassicLazyKey]")
{
    Input in = Fresh(kRogue);
    Drop(in.ready, Id::Riposte);
    Drop(in.ready, Id::AdrenalineRush);
    Drop(in.known, Id::GhostlyStrike);
    Drop(in.known, Id::Hemorrhage);
    Drop(in.ready, Id::ColdBlood);
    CHECK(Pick(in).spell == Id::SinisterStrike);
    in.combo = 2;
    CHECK(Pick(in).spell == Id::SliceAndDice);
    in.on_self.push_back(Id::SliceAndDice);
    in.combo = 5;
    CHECK(Pick(in).spell == Id::Eviscerate);
    in.energy = 20;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("A healer priest shields a dying member, then heals past Weakened Soul, and fights when nobody is hurt", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 30;
    Choice c = Pick(in);
    CHECK(c.spell == Id::PowerWordShield);
    CHECK(c.at == At::Healee);
    in.on_healee.push_back(Id::WeakenedSoul);
    CHECK(Pick(in).spell == Id::FlashHeal);
    in.healee_hp_pct = 80;
    CHECK(Pick(in).spell == Id::Renew);
    in.hurt_count = 3;
    in.party_hurt_count = 3;
    CHECK(Pick(in).spell == Id::PrayerOfHealing);
    in.hurt_count = 0;
    in.party_hurt_count = 0;
    in.healee_hp_pct = 100;
    in.form = Form::None;
    Drop(in.known, Id::Shadowform);
    CHECK(Pick(in).spell == Id::VampiricEmbrace);       // nobody hurt: the healer fights, Vampiric Embrace first on a fresh long fight
}

TEST_CASE("A shaman healer uses Chain Heal on three hurt and Nature's Swiftness in an emergency", "[ClassicLazyKey]")
{
    Input in = Fresh(kShaman, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 60;
    in.hurt_count = 3;
    CHECK(Pick(in).spell == Id::ChainHeal);
    in.hurt_count = 1;
    in.healee_hp_pct = 30;
    CHECK(Pick(in).spell == Id::ShamanSwiftness);
    CHECK(OffGlobalCooldown(Id::ShamanSwiftness));
}

TEST_CASE("A mage novas an enemy in melee, then casts its tree's filler and wands when dry", "[ClassicLazyKey]")
{
    Input in = Fresh(kMage);
    in.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    CHECK(Pick(in).spell == Id::FrostNova);
    in.target_on_me = false;
    in.target_in_melee = false;
    Drop(in.ready, Id::FireBlast);
    in.tree = 3;
    CHECK(Pick(in).spell == Id::Frostbolt);
    in.tree = 2;
    CHECK(Pick(in).spell == Id::Fireball);
    in.mana_pct = 5;
    in.wand = true;
    CHECK(Pick(in).spell == Id::Evocation);              // dry: Evocation first
    Drop(in.ready, Id::Evocation);
    CHECK(Pick(in).spell == Id::Shoot);                  // Evocation on cooldown: the wand
}

TEST_CASE("A druid tank goes into Bear Form and growls; a druid healer leaves Cat Form to heal", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid, Role::Tank);
    CHECK(Pick(in).spell == Id::DireBearForm);
    in.form = Form::Bear;
    in.target_on_me = false;
    CHECK(Pick(in).spell == Id::Growl);

    Input heal = Fresh(kDruid, Role::Heal);
    heal.form = Form::Cat;
    heal.healee_is_self = false;
    heal.healee_hp_pct = 50;
    CHECK(Pick(heal).cancel_form);
    heal.form = Form::None;
    CHECK(Pick(heal).spell == Id::Rejuvenation);
}

TEST_CASE("Out of combat with no target the press keeps the buffs up", "[ClassicLazyKey]")
{
    Input in = Fresh(kShaman);
    in.in_combat = false;
    in.has_target = false;
    CHECK(Pick(in).spell == Id::LightningShield);
    in.on_self.push_back(Id::LightningShield);
    CHECK(Pick(in).spell == Id::WindfuryWeapon);
    in.weapon_imbued = true;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("Specs map onto the three trees, Guardian onto Feral", "[ClassicLazyKey]")
{
    CHECK(TreeOfSpec(kWarrior, 73) == 3);
    CHECK(TreeOfSpec(kMage, 62) == 1);
    CHECK(TreeOfSpec(kDruid, 104) == 2);
    CHECK(TreeOfSpec(kDruid, 105) == 3);
    CHECK(TreeOfSpec(kPriest, 999) == 0);
    CHECK(Spells(9).empty());                           // the warlock has its own rotation
}

TEST_CASE("The wand ends the press, Auto Shot does not", "[ClassicLazyKey]")
{
    // Any spell cast after the wand's Shoot stops it: the press that starts the wand ends there.
    CHECK_FALSE(OffGlobalCooldown(Id::Shoot));
    // Auto Shot runs beside the shots: the press goes on to the next one.
    CHECK(OffGlobalCooldown(Id::AutoShot));
}

TEST_CASE("A druid healer leaves Cat, Bear and Moonkin Form for any heal that is due, and keeps the form when none is", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 80;                              // above the old 70 % line: the HoT was tried in Cat Form and refused
    for (Form form : { Form::Cat, Form::Bear, Form::Moonkin })
    {
        in.form = form;
        Choice const c = Pick(in);
        CHECK(c.cancel_form);
        CHECK(c.spell == 0);
    }
    in.form = Form::None;
    CHECK(Pick(in).spell == Id::Rejuvenation);         // after leaving the form the same press heals

    in.form = Form::Cat;
    in.healee_hp_pct = 100;                             // nobody hurt: the form stays and the druid fights
    Choice const fight = Pick(in);
    CHECK_FALSE(fight.cancel_form);
    CHECK(fight.spell != Id::Rejuvenation);
}

TEST_CASE("Interrupts wait for a spell they can stop", "[ClassicLazyKey]")
{
    Input in = Fresh(kRogue);
    in.energy = 100;
    in.target_casting = true;                           // casting, but nothing can interrupt it
    CHECK(Pick(in).spell != Id::Kick);
    in.target_interruptible = true;
    CHECK(Pick(in).spell == Id::Kick);

    Input mage = Fresh(kMage);
    mage.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    mage.target_on_me = false;
    mage.target_in_melee = false;
    mage.target_casting = true;
    CHECK(Pick(mage).spell != Id::Counterspell);
    mage.target_interruptible = true;
    CHECK(Pick(mage).spell == Id::Counterspell);

    Input paladin = Fresh(kPaladin);
    paladin.target_casting = true;
    CHECK(Pick(paladin).spell != Id::HammerOfJustice);
    paladin.target_interruptible = true;
    CHECK(Pick(paladin).spell == Id::HammerOfJustice);
}

TEST_CASE("Prayer of Healing counts the priest's own party, not the raid", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 70;
    in.on_healee.push_back(Id::Renew);
    in.hurt_count = 6;                                  // six hurt across the raid, one of them in the party
    in.party_hurt_count = 1;
    CHECK(Pick(in).spell != Id::PrayerOfHealing);
    in.party_hurt_count = 3;
    CHECK(Pick(in).spell == Id::PrayerOfHealing);

    Input shaman = Fresh(kShaman, Role::Heal);          // Chain Heal jumps to any of them
    shaman.healee_is_self = false;
    shaman.healee_hp_pct = 70;
    shaman.hurt_count = 3;
    shaman.party_hurt_count = 0;
    CHECK(Pick(shaman).spell == Id::ChainHeal);
}

TEST_CASE("A hunter keeps its own aspect out of a fight and takes Hawk for one", "[ClassicLazyKey]")
{
    Input in = Fresh(kHunter);
    in.in_combat = false;
    in.has_target = false;
    in.on_self.push_back(Id::TrueshotAura);             // Aspect of the Cheetah (not in the list) is up
    CHECK(Pick(in).spell == 0);
    in.has_target = true;
    CHECK(Pick(in).spell == Id::AspectOfTheHawk);
    in.has_target = false;
    in.in_combat = true;
    CHECK(Pick(in).spell == Id::AspectOfTheHawk);
}

TEST_CASE("A hunter in the dead zone spends no press on shots that must fail", "[ClassicLazyKey]")
{
    Input in = Fresh(kHunter);
    in.on_self.push_back(Id::AspectOfTheHawk);
    in.target_in_melee = false;
    in.target_too_close = true;
    CHECK(Pick(in).spell == 0);
    in.target_too_close = false;
    CHECK(Pick(in).spell == Id::AutoShot);
}

TEST_CASE("The dead zone tells the hunter to step back", "[ClassicLazyKey]")
{
    Input in = Fresh(kHunter);
    in.on_self.push_back(Id::AspectOfTheHawk);
    in.target_in_melee = false;
    in.target_too_close = true;
    Choice const c = Pick(in);
    CHECK(c.spell == 0);
    REQUIRE(c.tell != nullptr);
    CHECK(std::string(c.tell) == "Lazy key: too close for shots, step back.");
    in.target_too_close = false;
    CHECK(Pick(in).tell == nullptr);
}

TEST_CASE("A warrior queues Heroic Strike beside the strike on a full rage bar, never in execute range or twice", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior);
    in.form = Form::Battle;
    in.on_self.push_back(Id::BattleShout);
    in.rage = 50;
    CHECK(PickWeave(in).spell == 0);                    // rage for the strike only
    in.rage = 70;
    CHECK(PickWeave(in).spell == Id::HeroicStrike);
    CHECK(Pick(in).spell == Id::Overpower);             // the main spell of the same press
    in.attackers_close = 2;
    CHECK(PickWeave(in).spell == Id::Cleave);
    in.attackers_close = 0;
    in.target_hp_pct = 15;
    CHECK(PickWeave(in).spell == 0);                    // the rage is Execute's
    in.target_hp_pct = 80;
    in.swing_queued = true;
    CHECK(PickWeave(in).spell == 0);                    // already waits for the swing
    in.blocked = { Id::Overpower };
    Drop(in.ready, Id::MortalStrike);
    Drop(in.ready, Id::Bloodthirst);
    Drop(in.ready, Id::Whirlwind);
    CHECK(Pick(in).spell != Id::HeroicStrike);          // nor as the rage dump

    Input tank = Fresh(kWarrior, Role::Tank);
    tank.form = Form::Defensive;
    tank.rage = 45;
    CHECK(PickWeave(tank).spell == 0);
    tank.rage = 55;
    CHECK(PickWeave(tank).spell == Id::HeroicStrike);
}

TEST_CASE("A bear queues Maul on a full rage bar", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid, Role::Tank);
    in.form = Form::Bear;
    in.rage = 30;
    CHECK(PickWeave(in).spell == 0);
    in.rage = 45;
    CHECK(PickWeave(in).spell == Id::Maul);
    in.swing_queued = true;
    CHECK(PickWeave(in).spell == 0);
}

TEST_CASE("Trinkets and the racial go on a fight worth them, not on every fresh mob", "[ClassicLazyKey]")
{
    Input in = Fresh(kRogue);
    in.trinket_ready[0] = in.trinket_ready[1] = true;
    in.racial = 20572;                                  // Blood Fury
    in.known.push_back(in.racial);
    in.ready.push_back(in.racial);
    CHECK_FALSE(WorthCooldown(in));                     // a plain mob at full health
    CHECK(PickWeave(in).trinket == 0);
    CHECK(PickWeave(in).spell == 0);

    in.target_boss = true;
    CHECK(PickWeave(in).trinket == 1);
    in.trinket_ready[0] = false;
    CHECK(PickWeave(in).trinket == 2);
    in.trinket_ready[1] = false;
    CHECK(PickWeave(in).spell == 20572);
    Drop(in.ready, 20572);
    CHECK(PickWeave(in).spell == 0);

    Input elite = Fresh(kMage);
    elite.target_elite = true;
    CHECK(WorthCooldown(elite));
    elite.target_hp_pct = 30;                           // almost dead: not worth minutes of cooldown
    CHECK_FALSE(WorthCooldown(elite));
    elite.attackers_close = 3;                          // three on the mage
    CHECK(WorthCooldown(elite));
}

TEST_CASE("No weave while casting, out of combat or without a target", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior);
    in.rage = 90;
    in.target_boss = true;
    in.trinket_ready[0] = true;
    in.casting = true;
    CHECK(PickWeave(in).trinket == 0);
    in.casting = false;
    in.in_combat = false;
    CHECK(PickWeave(in).trinket == 0);
    in.in_combat = true;
    in.has_target = false;
    CHECK(PickWeave(in).trinket == 0);
    in.has_target = true;
    CHECK(PickWeave(in).trinket == 1);
}

TEST_CASE("Bestial Wrath and Elemental Mastery wait for a fight worth them", "[ClassicLazyKey]")
{
    Input hunter = Fresh(kHunter);
    hunter.on_self.push_back(Id::AspectOfTheHawk);
    hunter.target_in_melee = false;
    hunter.auto_shooting = true;
    hunter.has_pet = true;
    hunter.on_target.push_back(Id::HuntersMark);
    CHECK(Pick(hunter).spell != Id::BestialWrath);      // a plain mob
    hunter.target_elite = true;
    CHECK(Pick(hunter).spell == Id::BestialWrath);

    Input shaman = Fresh(kShaman);
    shaman.target_in_melee = false;
    Drop(shaman.known, Id::Stormstrike);
    CHECK(Pick(shaman).spell != Id::ElementalMastery);
    shaman.target_boss = true;
    CHECK(Pick(shaman).spell == Id::ElementalMastery);
}

TEST_CASE("Spells the server would refuse now (stance, weapon, their own range) are passed over, not tried", "[ClassicLazyKey]")
{
    // A mage at 25 yards: Fire Blast reaches 20, so the press goes on to Frostbolt instead of ending on Fire Blast's refusal.
    Input mage = Fresh(kMage);
    mage.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    mage.target_on_me = false;
    mage.target_in_melee = false;
    mage.tree = 3;
    CHECK(Pick(mage).spell == Id::FireBlast);
    mage.unusable = { Id::FireBlast };
    CHECK(Pick(mage).spell == Id::Frostbolt);

    // Hammer of Justice beyond its 10 yards is no interrupt.
    Input paladin = Fresh(kPaladin);
    paladin.target_interruptible = true;
    paladin.unusable = { Id::HammerOfJustice };
    CHECK(Pick(paladin).spell != Id::HammerOfJustice);

    // Thunder Clap needs Battle Stance: a tank in Defensive Stance goes on to the next threat spell.
    Input tank = Fresh(kWarrior, Role::Tank);
    tank.form = Form::Defensive;
    tank.attackers_close = 2;
    Drop(tank.ready, Id::ShieldBlock);
    Drop(tank.ready, Id::Revenge);
    Drop(tank.ready, Id::ShieldSlam);
    Drop(tank.ready, Id::Bloodthirst);
    CHECK(Pick(tank).spell == Id::ThunderClap);
    tank.unusable = { Id::ThunderClap };
    CHECK(Pick(tank).spell == Id::DemoralizingShout);

    // Backstab without a dagger in the main hand: Sinister Strike.
    Input rogue = Fresh(kRogue);
    rogue.target_behind = true;
    Drop(rogue.ready, Id::Riposte);
    Drop(rogue.ready, Id::AdrenalineRush);
    Drop(rogue.known, Id::GhostlyStrike);
    Drop(rogue.known, Id::Hemorrhage);
    CHECK(Pick(rogue).spell == Id::Backstab);
    rogue.unusable = { Id::Backstab };
    CHECK(Pick(rogue).spell == Id::SinisterStrike);

    // Charge inside its minimum range: no opener.
    Input warrior = Fresh(kWarrior);
    warrior.form = Form::Battle;
    warrior.in_combat = false;
    warrior.target_in_melee = false;
    CHECK(Pick(warrior).spell == Id::Charge);
    warrior.unusable = { Id::Charge };
    CHECK(Pick(warrior).spell != Id::Charge);
}

TEST_CASE("The heal target is the one in most need, not simply the lowest percentage", "[ClassicLazyKey]")
{
    // Anyone at 35 % or less goes first.
    CHECK(HealUrgency(35, false, false, false) > HealUrgency(40, true, true, false));
    // A tank or a member under attack goes before an equal gap, and before a slightly bigger gap out of the fight.
    CHECK(HealUrgency(60, false, true, false) > HealUrgency(60, false, false, false));
    CHECK(HealUrgency(60, true, false, false) > HealUrgency(55, false, false, false));
    // A pet comes behind its owner's group.
    CHECK(HealUrgency(50, false, false, true) < HealUrgency(70, false, false, false));
    // In danger, a pet still goes before a healthy member.
    CHECK(HealUrgency(30, false, false, true) > HealUrgency(60, false, false, false));
}

TEST_CASE("A member taking damage gets the HoT and the heal earlier", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 88;
    CHECK(Pick(in).spell != Id::Renew);                  // out of the fight: 88 % waits
    in.healee_attacked = true;
    CHECK(Pick(in).spell == Id::Renew);                  // under attack: the HoT goes on now
    in.on_healee.push_back(Id::Renew);
    in.healee_hp_pct = 78;
    in.healee_attacked = false;
    CHECK(Pick(in).spell != Id::Heal);                   // out of the fight: 78 % waits for the HoT
    in.healee_is_tank = true;
    Choice const c = Pick(in);
    CHECK(c.spell == Id::Heal);                          // the tank: the heal goes now
    CHECK(c.fit_rank);
}

TEST_CASE("Gap heals ask for the fitting rank, emergency heals do not", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.healee_is_self = false;
    in.on_healee = { Id::Renew, Id::WeakenedSoul };
    in.healee_hp_pct = 45;
    Choice c = Pick(in);
    CHECK(c.spell == Id::GreaterHeal);
    CHECK(c.fit_rank);
    in.healee_hp_pct = 70;
    c = Pick(in);
    CHECK(c.spell == Id::Heal);
    CHECK(c.fit_rank);
    in.healee_hp_pct = 30;
    c = Pick(in);
    CHECK(c.spell == Id::FlashHeal);
    CHECK_FALSE(c.fit_rank);
}

TEST_CASE("A healing priest leaves Shadowform only for a member at half health or less", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.form = Form::Shadow;
    in.on_self.push_back(Id::Shadowform);
    in.healee_is_self = false;
    in.healee_hp_pct = 70;
    Choice c = Pick(in);
    CHECK_FALSE(c.cancel_form);
    CHECK(c.spell != Id::Heal);
    CHECK(c.spell != Id::Renew);
    in.healee_hp_pct = 50;
    c = Pick(in);
    CHECK(c.cancel_form);
    CHECK(c.spell == 0);
    in.form = Form::None;                                // what the press does after leaving the form
    CHECK(Pick(in).spell != 0);
}

TEST_CASE("Multi-Shot and Chain Lightning count the enemies around the target", "[ClassicLazyKey]")
{
    Input hunter = Fresh(kHunter);
    hunter.target_in_melee = false;
    hunter.auto_shooting = true;
    hunter.on_target = { Id::HuntersMark, Id::SerpentSting };
    hunter.ready = { Id::MultiShot, Id::AimedShot, Id::ArcaneShot };
    CHECK(Pick(hunter).spell == Id::AimedShot);          // one enemy: Aimed Shot first
    hunter.enemies_near_target = 3;
    CHECK(Pick(hunter).spell == Id::MultiShot);          // a pack around the target: Multi-Shot first

    Input shaman = Fresh(kShaman);
    shaman.target_in_melee = false;
    Drop(shaman.known, Id::Stormstrike);
    shaman.on_target = { Id::FlameShock };
    shaman.ready = { Id::ChainLightning, Id::LightningBolt };
    CHECK(Pick(shaman).spell == Id::LightningBolt);
    shaman.enemies_near_target = 2;                      // nobody on the shaman, two at the target
    CHECK(Pick(shaman).spell == Id::ChainLightning);
}

TEST_CASE("A rogue opens a long fight's finishers with Rupture", "[ClassicLazyKey]")
{
    Input in = Fresh(kRogue);
    in.combo = 5;
    in.on_self = { Id::SliceAndDice };
    in.ready = { Id::Rupture, Id::Eviscerate };
    CHECK(Pick(in).spell == Id::Eviscerate);             // a normal mob: Eviscerate
    in.target_elite = true;
    CHECK(Pick(in).spell == Id::Rupture);                // an elite: Rupture first
    in.on_target.push_back(Id::Rupture);
    CHECK(Pick(in).spell == Id::Eviscerate);             // Rupture running: Eviscerate
    in.on_target.clear();
    in.target_hp_pct = 30;
    CHECK(Pick(in).spell == Id::Eviscerate);             // nearly dead: no bleed
}

TEST_CASE("A balance druid fights in Moonkin Form after the buffs", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid);
    in.tree = 1;
    CHECK(Pick(in).spell == Id::MoonkinForm);
    in.form = Form::Moonkin;
    CHECK(Pick(in).spell == Id::Moonfire);
    in = Fresh(kDruid);
    in.tree = 1;
    in.in_combat = false;
    in.has_target = false;
    CHECK(Pick(in).spell == Id::MarkOfTheWild);          // the buffs first, in caster form
    in.on_self = { Id::MarkOfTheWild, Id::Thorns };
    CHECK(Pick(in).spell == 0);                          // nothing to fight: no form
}

TEST_CASE("A hunter mends a hurt pet, not while in trouble", "[ClassicLazyKey]")
{
    Input in = Fresh(kHunter);
    in.target_in_melee = false;
    in.on_self = { Id::AspectOfTheHawk };
    in.has_pet = true;
    in.pet_hp_pct = 35;
    Choice const c = Pick(in);
    CHECK(c.spell == Id::MendPet);
    CHECK(c.at == At::Pet);
    in.pet_mending = true;
    CHECK(Pick(in).spell != Id::MendPet);                // already mending
    in.pet_mending = false;
    in.hp_pct = 30;
    CHECK(Pick(in).spell != Id::MendPet);                // the hunter is in trouble
}

TEST_CASE("A mage evocates when dry and nobody is on the mage", "[ClassicLazyKey]")
{
    Input in = Fresh(kMage);
    in.target_in_melee = false;
    in.target_on_me = false;
    in.mana_pct = 10;
    CHECK(Pick(in).spell == Id::Evocation);
    in.target_on_me = true;
    CHECK(Pick(in).spell != Id::Evocation);
    in.target_on_me = false;
    in.mana_pct = 40;
    CHECK(Pick(in).spell != Id::Evocation);
}

TEST_CASE("A shaman sets down one missing totem per press, in a fight worth it", "[ClassicLazyKey]")
{
    Input melee = Fresh(kShaman);
    melee.tree = 2;
    melee.on_target = { Id::FlameShock };
    melee.totem_missing[0] = melee.totem_missing[1] = melee.totem_missing[2] = melee.totem_missing[3] = true;
    CHECK(Pick(melee).spell != Id::WindfuryTotem);       // a normal mob: no totems
    melee.target_elite = true;
    CHECK(Pick(melee).spell == Id::WindfuryTotem);
    melee.totem_missing[3] = false;
    CHECK(Pick(melee).spell == Id::StrengthOfEarthTotem);
    melee.totem_missing[1] = false;
    CHECK(Pick(melee).spell == Id::SearingTotem);
    melee.totem_missing[0] = false;
    CHECK(Pick(melee).spell == Id::Stormstrike);         // water stays the player's: a melee shaman sets no Mana Spring

    Input caster = Fresh(kShaman);
    caster.target_in_melee = false;
    caster.target_on_me = false;
    Drop(caster.known, Id::Stormstrike);
    caster.target_boss = true;
    caster.totem_missing[0] = caster.totem_missing[1] = caster.totem_missing[2] = caster.totem_missing[3] = true;
    CHECK(Pick(caster).spell == Id::ManaSpringTotem);
    caster.totem_missing[2] = false;
    CHECK(Pick(caster).spell != Id::StoneskinTotem);     // nobody on the caster: no Stoneskin
    caster.mana_pct = 20;
    caster.totem_missing[2] = true;
    CHECK(Pick(caster).spell != Id::ManaSpringTotem);    // low mana: no totems
}

// ------------------------------------------------------------------------------------------- per class and role: what was not covered

TEST_CASE("A warrior tank blocks, takes Revenge and Shield Slam, claps two or more, and stands when low", "[ClassicLazyKey]")
{
    Input in = Fresh(kWarrior, Role::Tank);
    in.form = Form::Defensive;
    CHECK(Pick(in).spell == Id::ShieldBlock);            // the target is on the tank
    Drop(in.ready, Id::ShieldBlock);
    CHECK(Pick(in).spell == Id::Revenge);
    Drop(in.ready, Id::Revenge);
    CHECK(Pick(in).spell == Id::ShieldSlam);
    Drop(in.ready, Id::ShieldSlam);
    Drop(in.ready, Id::Bloodthirst);
    in.attackers_close = 2;
    CHECK(Pick(in).spell == Id::ThunderClap);
    in.hp_pct = 20;
    CHECK(Pick(in).spell == Id::LastStand);
}

TEST_CASE("A paladin tank keeps Righteous Fury, Holy Shield and Consecration up, then seals and judges", "[ClassicLazyKey]")
{
    Input in = Fresh(kPaladin, Role::Tank);
    CHECK(Pick(in).spell == Id::RighteousFury);
    in.on_self.push_back(Id::RighteousFury);
    CHECK(Pick(in).spell == Id::HolyShield);
    in.on_self.push_back(Id::HolyShield);
    in.attackers_close = 1;
    CHECK(Pick(in).spell == Id::Consecration);
    Drop(in.ready, Id::Consecration);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);    // a tank seals Righteousness, not Command
    in.on_self.push_back(Id::SealOfRighteousness);
    CHECK(Pick(in).spell == Id::Judgement);
    in.hp_pct = 10;
    CHECK(Pick(in).spell == Id::LayOnHands);
}

TEST_CASE("A paladin healer: Holy Shock close to death, Holy Light in the rank that fits a gap", "[ClassicLazyKey]")
{
    Input in = Fresh(kPaladin, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 30;
    Choice c = Pick(in);
    CHECK(c.spell == Id::HolyShock);
    CHECK(c.at == At::Healee);
    Drop(in.ready, Id::HolyShock);
    CHECK(Pick(in).spell == Id::FlashOfLight);
    in.healee_hp_pct = 70;
    c = Pick(in);
    CHECK(c.spell == Id::HolyLight);
    CHECK(c.fit_rank);
}

TEST_CASE("A healer with nobody hurt fights, but keeps low mana for the next heal", "[ClassicLazyKey]")
{
    Input in = Fresh(kPaladin, Role::Heal);
    in.on_self = { Id::SealOfRighteousness };
    CHECK(Pick(in).spell == Id::Judgement);
    in.mana_pct = 30;
    Choice const c = Pick(in);
    CHECK(c.spell == 0);
    CHECK(std::string(c.why) == "healer: saving mana");
}

TEST_CASE("A rogue opens from stealth, evades when low and waits for energy", "[ClassicLazyKey]")
{
    Input in = Fresh(kRogue);
    in.stealthed = true;
    in.target_behind = true;
    CHECK(Pick(in).spell == Id::Ambush);
    in.target_behind = false;
    CHECK(Pick(in).spell == Id::CheapShot);
    in.stealthed = false;
    in.hp_pct = 30;
    CHECK(Pick(in).spell == Id::Evasion);
    in.hp_pct = 100;
    Drop(in.ready, Id::Riposte);
    in.energy = 20;
    Choice const c = Pick(in);
    CHECK(c.spell == 0);
    CHECK(std::string(c.why) == "waiting for energy");
}

TEST_CASE("A shadow priest takes Shadowform, keeps Vampiric Embrace and Pain up, then blasts and flays", "[ClassicLazyKey]")
{
    Input in = Fresh(kPriest);
    in.target_in_melee = false;
    in.target_on_me = false;
    CHECK(Pick(in).spell == Id::Shadowform);
    in.form = Form::Shadow;
    CHECK(Pick(in).spell == Id::VampiricEmbrace);
    in.on_target = { Id::VampiricEmbrace };
    CHECK(Pick(in).spell == Id::ShadowWordPain);
    in.on_target.push_back(Id::ShadowWordPain);
    CHECK(Pick(in).spell == Id::MindBlast);
    Drop(in.ready, Id::MindBlast);
    CHECK(Pick(in).spell == Id::MindFlay);
    in.mana_pct = 5;
    in.wand = true;
    CHECK(Pick(in).spell == Id::Shoot);
}

TEST_CASE("An enhancement shaman strikes and keeps Flame Shock up in melee", "[ClassicLazyKey]")
{
    Input in = Fresh(kShaman);
    in.tree = 2;
    CHECK(Pick(in).spell == Id::Stormstrike);
    Drop(in.ready, Id::Stormstrike);
    CHECK(Pick(in).spell == Id::FlameShock);
    in.on_target = { Id::FlameShock };
    CHECK(Pick(in).spell == Id::EarthShock);
    in.target_in_melee = false;
    CHECK(Pick(in).spell == 0);                          // out of melee: nothing a melee shaman should cast
}

TEST_CASE("A cat rakes, shreds from behind, claws otherwise and finishes with Rip, then Ferocious Bite", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid);
    in.tree = 2;
    CHECK(Pick(in).spell == Id::CatForm);
    in.form = Form::Cat;
    CHECK(Pick(in).spell == Id::Rake);
    in.on_target = { Id::Rake };
    in.target_behind = true;
    CHECK(Pick(in).spell == Id::Shred);
    in.target_behind = false;
    CHECK(Pick(in).spell == Id::Claw);
    in.combo = 5;
    CHECK(Pick(in).spell == Id::Rip);
    in.on_target.push_back(Id::Rip);
    CHECK(Pick(in).spell == Id::FerociousBite);
}

TEST_CASE("A druid healer saves a dying member with Swiftmend on a HoT, else Nature's Swiftness", "[ClassicLazyKey]")
{
    Input in = Fresh(kDruid, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 30;
    CHECK(Pick(in).spell == Id::DruidSwiftness);         // no HoT for Swiftmend to eat
    in.on_healee = { Id::Rejuvenation };
    CHECK(Pick(in).spell == Id::Swiftmend);
}

TEST_CASE("A refused spell moves the rest of the rotation up", "[ClassicLazyKey]")
{
    Input in = Fresh(kMage);
    in.tree = 3;
    in.target_in_melee = false;
    in.target_on_me = false;
    in.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    Drop(in.ready, Id::FireBlast);
    CHECK(Pick(in).spell == Id::Frostbolt);
    in.blocked.push_back(Id::Frostbolt);
    CHECK(Pick(in).spell == Id::Fireball);
    in.blocked.push_back(Id::Fireball);
    CHECK(Pick(in).spell == 0);                          // no wand: nothing left
}

TEST_CASE("A class without rules (the warlock) gets nothing, and no rule list repeats a spell", "[ClassicLazyKey]")
{
    CHECK(Spells(9).empty());
    CHECK(Pick(Fresh(9)).spell == 0);
    for (uint8_t cls : { kWarrior, kPaladin, kHunter, kRogue, kPriest, kShaman, kMage, kDruid })
    {
        std::vector<uint32_t> ids = Spells(cls);
        std::sort(ids.begin(), ids.end());
        CHECK(std::adjacent_find(ids.begin(), ids.end()) == ids.end());
    }
}
