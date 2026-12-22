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

// SelfBot Remaster: which switches a rotation spell needs. A spell with a switch off is left out before the rotation decides, so the
// list moves on to the next line. Ids are rank 1, the ones LazyKey's lists use.
#pragma once

#include "../../LazyKey/LazyKeyRules.h"
#include "Features.h"

namespace SelfBot {

inline uint32_t NeedsOf(uint32_t spell, bool tank)
{
    using namespace LazyKey::Id;
    switch (spell)
    {
        // ranged auto attacks
        case Shoot: case AutoShot:
            return Combat | AutoAttack;
        case LazyKey::Id::Taunt: case Growl:
            return SelfBot::Combat | SelfBot::Taunt;
        case ShieldBash: case Pummel: case Kick: case Silence: case Counterspell: case Bash: case HammerOfJustice:
            return Interrupt;
        // healing
        case HolyLight: case FlashOfLight: case HolyShock: case PowerWordShield: case Renew: case LesserHeal: case LazyKey::Id::Heal:
        case FlashHeal: case GreaterHeal: case PrayerOfHealing: case HealingWave: case LesserHealingWave: case ChainHeal: case Rejuvenation:
        case HealingTouch: case Regrowth: case Swiftmend:
            return SelfBot::Heal;
        // staying alive
        case LastStand: case ShieldBlock: case DivineShield: case LayOnHands: case Evasion: case PsychicScream: case FrenziedRegeneration:
        case AspectOfTheMonkey: case 6789 /* Death Coil */: case 5782 /* Fear */:
            return AutoDefense;
        case FrostNova: case 5484 /* Howl of Terror */:
            return AutoDefense | Aoe;
        // class buffs
        case BattleShout: case BlessingOfMight: case BlessingOfWisdom: case DevotionAura: case RetributionAura: case HuntersMark:
        case AspectOfTheHawk: case AspectOfTheBeast: case TrueshotAura: case InnerFire: case PowerWordFortitude: case LightningShield:
        case WaterShield: case RockbiterWeapon: case FlametongueWeapon: case WindfuryWeapon: case ArcaneIntellect: case FrostArmor:
        case IceArmor: case MageArmor: case MarkOfTheWild: case Thorns: case 687 /* Demon Skin */: case 706 /* Demon Armor */:
            return AutoBuff;
        // pets
        case CallPet: case RevivePet: case MendPet: case Intimidation: case 688: case 697: case 712: case 691: case 18788: case 19028:
            return PetControl;
        // threat
        case SunderArmor: case RighteousFury:
            return Threat;
        // several enemies
        case ThunderClap: case Consecration: case Swipe:
            return Combat | Aoe | (tank ? uint32_t(AoeAggro) : 0u);
        case Cleave: case Whirlwind: case SweepingStrikes: case MultiShot: case ImmolationTrap: case ChainLightning: case MagmaTotem:
        case FireNova: case ArcaneExplosion: case BlastWave: case ConeOfCold: case 1949 /* Hellfire */:
            return Combat | Aoe;
        case BladeFlurry:
            return Combat | Aoe | Cooldowns;
        // big cooldowns
        case Recklessness: case DeathWish: case RapidFire: case BestialWrath: case AdrenalineRush: case ColdBlood: case Preparation:
        case Combustion: case ArcanePower: case PresenceOfMind: case ColdSnap: case ElementalMastery: case RageOfTheFarseer:
        case DivineFavor: case ShamanSwiftness: case DruidSwiftness: case 20572: case 20554: case 1259821 /* racials */:
            return Cooldowns;
        // mana back
        case Evocation: case Innervate: case ManaTideTotem: case SealOfWisdom: case 1454 /* Life Tap */:
            return ManaManagement;
        // damage over time
        case Rend: case SerpentSting: case Garrote: case Rupture: case ShadowWordPain: case DevouringPlague: case FlameShock:
        case Moonfire: case InsectSwarm: case Rake: case Rip: case 980: case 603: case 172: case 348: case 18265: case 1316697:
            return Combat | DotManagement;
        default:
            return Combat;
    }
}

inline bool Allowed(uint32_t features, uint32_t spell, bool tank)
{
    uint32_t const needs = NeedsOf(spell, tank);
    return (features & needs) == needs;
}

} // namespace SelfBot
