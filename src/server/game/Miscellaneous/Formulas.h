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

#ifndef TRINITY_FORMULAS_H
#define TRINITY_FORMULAS_H

#include "Creature.h"
#include "GameTables.h"
#include "Map.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"
#include "World.h"
#include <algorithm>
#include <cmath>

namespace Trinity
{
    inline uint32 GetExpansionForLevel(uint32 level)
    {
        if (level < 30)
            return EXPANSION_CLASSIC;
        else if (level < 35)
            return EXPANSION_CATACLYSM;
        else if (level < 40)
            return EXPANSION_WARLORDS_OF_DRAENOR;
        else if (level < 45)
            return EXPANSION_BATTLE_FOR_AZEROTH;
        else if (level < 50)
            return EXPANSION_MISTS_OF_PANDARIA;
        else if (level < 60)
            return EXPANSION_SHADOWLANDS;
        else if (level < 70)
            return EXPANSION_DRAGONFLIGHT;
        else if (level < 80)
            return EXPANSION_THE_WAR_WITHIN;
        else
            return CURRENT_EXPANSION;
    }

    namespace Honor
    {
        inline float hk_honor_at_level_f(uint8 level, float multiplier = 1.0f)
        {
            // Classic 1.60: the honor of one kill of a player of the same level, as the official realm pays it (live: 15 at level 60,
            // 6 at 36, 5 at 35 for a solo kill; battleground bonus honor there comes in steps of 15 at level 60).
            float honor = multiplier * std::max(0.0f, -0.53177f + 0.59357f * std::exp((level + 23.54042f) / 26.07859f));
            sScriptMgr->OnHonorCalculation(honor, level, multiplier);
            return honor;
        }

        inline uint32 hk_honor_at_level(uint8 level, float multiplier = 1.0f)
        {
            return uint32(ceil(hk_honor_at_level_f(level, multiplier)));
        }
    } // namespace Trinity::Honor

    namespace XP
    {
        // Classic 1.60 (vanilla, VMaNGOS Formulas.h): gray at level 5 and below, L - 5 - L / 10 up to 39, then L - 1 - L / 5
        // (level 60: 47 and below is gray)
        inline uint8 GetGrayLevel(uint8 pl_level)
        {
            uint8 level;

            if (pl_level <= 5)
                level = 0;
            else if (pl_level <= 39)
                level = pl_level - 5 - pl_level / 10;
            else
                level = pl_level - 1 - pl_level / 5;

            sScriptMgr->OnGrayLevelCalculation(level, pl_level);
            return level;
        }

        inline XPColorChar GetColorCode(uint8 pl_level, uint8 mob_level)
        {
            XPColorChar color;

            if (mob_level >= pl_level + 5)
                color = XP_RED;
            else if (mob_level >= pl_level + 3)
                color = XP_ORANGE;
            else if (mob_level >= pl_level - 2)
                color = XP_YELLOW;
            else if (mob_level > GetGrayLevel(pl_level))
                color = XP_GREEN;
            else
                color = XP_GRAY;

            sScriptMgr->OnColorCodeCalculation(color, pl_level, mob_level);
            return color;
        }

        inline uint8 GetZeroDifference(uint8 pl_level)
        {
            uint8 diff;

            if (pl_level < 8)                               // Classic 1.60 (vanilla): 5 below level 8 (retail: below 4)
                diff = 5;
            else if (pl_level < 10)
                diff = 6;
            else if (pl_level < 12)
                diff = 7;
            else if (pl_level < 16)
                diff = 8;
            else if (pl_level < 20)
                diff = 9;
            else if (pl_level < 30)
                diff = 11;
            else if (pl_level < 40)
                diff = 12;
            else if (pl_level < 45)
                diff = 13;
            else if (pl_level < 50)
                diff = 14;
            else if (pl_level < 55)
                diff = 15;
            else if (pl_level < 60)
                diff = 16;
            else
                diff = 17;

            sScriptMgr->OnZeroDifferenceCalculation(diff, pl_level);
            return diff;
        }

        inline uint32 BaseGain(uint8 pl_level, uint8 mob_level)
        {
            uint32 baseGain;

            // Classic 1.60 (vanilla, VMaNGOS Formulas.h): mobs of the player's level or higher give the player's base (5 * level + 45)
            // * (1 + 0.05 * diff, at most 4); lower mobs give (ZD + mob - player) / ZD of the player's base.
            // Classic.ForeverKillXp (default on): lower mobs give it of the LOWER MOB's own base instead, as live Forever does (13,700
            // live open-world kills in EG Link, builds 70205-71619, all match it; first reported by the Azeroth project).
            float const playerBase = pl_level * 5.0f + 45.0f;
            float const lowerMobBase = sWorld->getBoolConfig(CONFIG_CLASSIC_FOREVER_KILL_XP) ? mob_level * 5.0f + 45.0f : playerBase;
            if (mob_level >= pl_level)
            {
                uint8 nLevelDiff = mob_level - pl_level;
                if (nLevelDiff > 4)
                    nLevelDiff = 4;

                baseGain = uint32(round(playerBase * (1 + 0.05f * nLevelDiff)));
            }
            else
            {
                uint8 gray_level = GetGrayLevel(pl_level);
                if (mob_level > gray_level)
                {
                    uint8 ZD = GetZeroDifference(pl_level);
                    baseGain = uint32(round(lowerMobBase * (ZD + mob_level - pl_level) / float(ZD)));
                }
                else
                    baseGain = 0;
            }

            if (sWorld->getIntConfig(CONFIG_MIN_CREATURE_SCALED_XP_RATIO) && pl_level != mob_level)
            {
                // Use mob level instead of player level to avoid overscaling on gain in a min is enforced
                uint32 baseGainMin = BaseGain(pl_level, pl_level) * sWorld->getIntConfig(CONFIG_MIN_CREATURE_SCALED_XP_RATIO) / 100;
                baseGain = std::max(baseGainMin, baseGain);
            }

            sScriptMgr->OnBaseGainCalculation(baseGain, pl_level, mob_level);
            return baseGain;
        }

        // Classic 1.60 (WoW Forever hotfixes of November 13 and 14 2026): nobody in a party gets kill experience in a 5 player dungeon
        // while its highest level member is more than 12 levels above the enemy, so a level 60 can't carry low characters through a
        // dungeon for experience (a level 60 still blocks a level 47 enemy, not a level 48 one). Open world and raids are not affected.
        inline constexpr uint8 DungeonCarryLevelGap = 12;

        inline constexpr bool BlocksDungeonCarry(uint8 maxPartyLevel, uint8 victimLevel)
        {
            return maxPartyLevel > victimLevel + DungeonCarryLevelGap;
        }

        inline uint32 Gain(Player* player, Unit* u, bool isBattleGround = false)
        {
            Creature* creature = u->ToCreature();
            uint32 gain = 0;

            if (!creature || creature->CanGiveExperience())
            {
                float xpMod = 1.0f;

                gain = BaseGain(player->GetLevel(), u->GetLevelForTarget(player));

                if (gain && creature)
                {
                    // Classic 1.60: no retail "lower expansion creature" 10% xp rule: every vanilla creature is expansion 0,
                    // so it cut all kill xp from level 30 on

                    if (creature->IsElite())
                    {
                        // Classic 1.60 (vanilla, VMaNGOS): elites give 2.5x in 5 player dungeons, 2x elsewhere (raids included)
                        if (u->GetMap()->IsNonRaidDungeon())
                            xpMod *= 2.5f;
                        else
                            xpMod *= 2.0f;
                    }

                    // Classic 1.60: kill experience in 5 player dungeons (Rate.XP.DungeonKill), as a share of the Classic Era value
                    // this formula gives. Blizzard (Kaivax, November 10 2026): the November 8 hotfix "took dungeon kill XP from 40%
                    // of the values in Classic Era to 60%", so the default is 0.6
                    if (u->GetMap()->IsNonRaidDungeon())
                        xpMod *= sWorld->getRate(RATE_XP_DUNGEON_KILL);

                    xpMod *= creature->GetCreatureTemplate()->ModExperience;
                }

                xpMod *= isBattleGround ? sWorld->getRate(RATE_XP_BG_KILL) : sWorld->getRate(RATE_XP_KILL);
                // if players dealt less than 50% of the damage and were credited anyway (due to CREATURE_FLAG_EXTRA_NO_PLAYER_DAMAGE_REQ),
                // scale XP gained appropriately (linear scaling). The requirement is half the health at its last reset; when the
                // maximum health dropped below that since (a health buff that faded), the share went past 1, xpMod turned negative
                // and the negative gain became a huge unsigned number, enough to level a character straight to the cap on one kill.
                // A share of more than all of the damage means the players did none of it.
                if (creature && creature->m_PlayerDamageReq && creature->GetMaxHealth())
                    xpMod *= 1.0f - std::min(1.0f, 2.0f * float(creature->m_PlayerDamageReq) / float(creature->GetMaxHealth()));

                gain = uint32(gain * xpMod);
            }

            sScriptMgr->OnGainCalculation(gain, player, u);
            return gain;
        }

        inline float xp_in_group_rate(uint32 count, bool isRaid)
        {
            float rate;

            if (isRaid)
            {
                // FIXME: Must apply decrease modifiers depending on raid size.
                // set to < 1 to, so client will display raid related strings
                rate = 0.99f;
            }
            else
            {
                // Classic 1.60 (WoW Forever): live sends 1.1 for two members in reward range, 1.2 for three, 1.3 for four and 1.4 for
                // five (SMSG_LOG_XP_GAIN GroupBonus against the SMSG_PARTY_UPDATE member count, 4,000+ kills in 26 captures,
                // 71139-71427). The Wrath table gave a pair no bonus and three 1.166.
                switch (count)
                {
                    case 0:
                    case 1:
                        rate = 1.0f;
                        break;
                    case 2:
                        rate = 1.1f;
                        break;
                    case 3:
                        rate = 1.2f;
                        break;
                    case 4:
                        rate = 1.3f;
                        break;
                    case 5:
                    default:
                        rate = 1.4f;
                }
            }

            sScriptMgr->OnGroupRateCalculation(rate, count, isRaid);
            return rate;
        }

        // Bots.XP.DisableGroupPenalty: the party a member's kill XP share is counted against (member count for the group rate and
        // level sum the share is divided by) when bots are left out of it: the real players in reward range plus the member itself.
        // A real player then gets what the party without its bots would give, a bot what it would get as the only bot among them.
        struct GroupShareBase
        {
            uint32 Count;
            uint32 SumLevel;
        };

        inline constexpr GroupShareBase GroupShareWithoutBots(uint32 count, uint32 sumLevel, uint32 botCount, uint32 botSumLevel,
            bool memberIsBot, uint8 memberLevel)
        {
            GroupShareBase base{ count - botCount, sumLevel - botSumLevel };
            if (memberIsBot)
            {
                ++base.Count;
                base.SumLevel += memberLevel;
            }
            // a member outside the count (a dead one, not the killer) with no real player in range: counted as alone
            if (!base.Count || !base.SumLevel)
                base = { 1, memberLevel };
            return base;
        }
    } // namespace Trinity::XP

    namespace Currency
    {
        inline uint32 ConquestRatingCalculator(uint32 rate)
        {
            if (rate <= 1500)
                return 1350; // Default conquest points
            else if (rate > 3000)
                rate = 3000;

            // http://www.arenajunkies.com/topic/179536-conquest-point-cap-vs-personal-rating-chart/page__st__60#entry3085246
            return uint32(1.4326 * ((1511.26 / (1 + 1639.28 / exp(0.00412 * rate))) + 850.15));
        }

        inline uint32 BgConquestRatingCalculator(uint32 rate)
        {
            // WowWiki: Battleground ratings receive a bonus of 22.2% to the cap they generate
            return uint32((ConquestRatingCalculator(rate) * 1.222f) + 0.5f);
        }
    } // namespace Trinity::Currency
} // namespace Trinity

#endif
