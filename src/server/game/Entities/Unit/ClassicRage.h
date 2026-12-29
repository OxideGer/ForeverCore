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

#ifndef TRINITY_CLASSIC_RAGE_H
#define TRINITY_CLASSIC_RAGE_H

#include <cstdint>

// Classic 1.60 (vanilla, VMaNGOS conversion): rage from melee damage. A hit gives rage from the damage dealt (plus absorbed); a
// dodge or parry gives it from 75% of the damage the swing would have done. Dual Wield Specialization raises the rage of off-hand
// attacks by a percentage. The damage stays fractional until the rage itself is worked out: rounding it down to whole points
// first threw the talent's bonus away on small hits (3 damage * 1.1 = 3, anything under 10 damage got nothing at all).
namespace ClassicRage
{
    // The damage a melee swing counts for rage. bonusPct: Dual Wield Specialization's off-hand bonus (0 for other swings).
    inline float SwingRageDamage(bool dodgeOrParry, uint32_t cleanDamage, uint32_t damagePlusAbsorb, float bonusPct)
    {
        float damage = dodgeOrParry ? float(cleanDamage) * 0.75f : float(damagePlusAbsorb);
        return damage * (1.0f + bonusPct / 100.0f);
    }

    // The level's rage conversion value: rage = damage / conversion * 7.5 when dealing damage, * 2.5 when taking it.
    inline float Conversion(float level)
    {
        return 0.0091107836f * level * level + 3.225598133f * level + 4.2652911f;
    }

    // Rage points (not tenths) for the damage, before rage auras and the server rate.
    inline float RageFromDamage(float damage, float level, bool attacker)
    {
        return damage / Conversion(level) * (attacker ? 7.5f : 2.5f);
    }

    // Classic.ForeverRage (BUGS-ALL row 558): WoW Forever's rage from dealing melee damage, measured on live (the RageGained of
    // 8,953 warrior swings in SMSG_ATTACKER_STATE_UPDATE, builds 71139-71346). A swing that lands gives rage from the weapon's
    // speed, not the damage: 3.5 per second of speed for one-handers (and unarmed / forms), 4.5 for two-handers, the same at every
    // level and for any damage. A critical hit gives exactly twice that, a glancing blow the normal amount, an off-hand swing half
    // of it (3.5 x the off-hand weapon's speed / 2), and a miss, dodge or parry gives nothing. Rage from damage taken is not in that
    // packet: see ForeverDamageTakenRage below.

    // Rage points for one swing that landed. perSpeed: rage per second of weapon speed for this weapon. bonusPct: Dual Wield
    // Specialization's off-hand bonus (0 for other swings).
    inline float ForeverSwingRage(float weaponSpeedSec, float perSpeed, bool crit, bool offHand, float bonusPct)
    {
        float rage = weaponSpeedSec * perSpeed;
        if (offHand)
            rage *= 0.5f;
        if (crit)
            rage *= 2.0f;
        return rage * (1.0f + bonusPct / 100.0f);
    }

    // WoW Forever, rage from damage taken (combat logs of protection warriors and a bear; wowsims/forever, MIT, docs/evidence EV-0048,
    // EV-0052, EV-0118): 2.5 * (1 - assumed armor) * damage / conversion, at the attacker's level. The game assumes this armor in place
    // of the defender's own, so more armor or a block no longer costs a tank rage.
    inline float ForeverAssumedArmor(float attackerLevel)
    {
        constexpr float ROWS[][2] = { { 38.0f, 0.218f }, { 42.0f, 0.239f }, { 44.0f, 0.31f }, { 46.0f, 0.36f }, { 47.0f, 0.377f },
            { 50.0f, 0.38f }, { 55.0f, 0.381f }, { 59.0f, 0.38f }, { 63.0f, 0.40f } };
        constexpr int COUNT = sizeof(ROWS) / sizeof(ROWS[0]);
        if (attackerLevel <= ROWS[0][0])
            return ROWS[0][1];
        for (int i = 1; i < COUNT; ++i)
            if (attackerLevel <= ROWS[i][0])
                return ROWS[i - 1][1] + (ROWS[i][1] - ROWS[i - 1][1]) * (attackerLevel - ROWS[i - 1][0]) / (ROWS[i][0] - ROWS[i - 1][0]);
        return ROWS[COUNT - 1][1];
    }

    // Rage points for one hit taken. damage: a melee swing before the defender's armor, block and absorbs; a hit of another school or a
    // tick before resists and absorbs; any other physical hit after armor and block. meleeSwing: a physical white swing, everything else
    // gives twice its rage. halfRage: the attacker is a creature that uses mana or energy (0.50 to 0.55 of a rage user's in the logs).
    inline float ForeverDamageTakenRage(float damage, float attackerLevel, bool meleeSwing, bool halfRage)
    {
        return 2.5f * (1.0f - ForeverAssumedArmor(attackerLevel)) * damage / Conversion(attackerLevel) * (meleeSwing ? 1.0f : 2.0f) * (halfRage ? 0.5f : 1.0f);
    }
}

#endif
