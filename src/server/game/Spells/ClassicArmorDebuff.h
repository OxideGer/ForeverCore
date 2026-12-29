// Which armor debuff stays when a second one lands on the target (Classic 1.60, WoW Forever). Live decides a few pairs by the spell and not by the
// amount (wowsims/forever, MIT, docs/evidence EV-0147 and EV-0256, read from combat logs): Faerie Fire and Curse of Recklessness take the place of
// Puncture Armor, Armor Shatter and a Dust Cloud that is no stronger; the two weapon debuffs do not land while one of those three is up; the druid's
// Faerie Fire takes the place of the Dazzling Longsword's; Expose Armor takes the place of any number of Sunder Armor stacks and keeps them off.
// Spells are named by their first rank where the client chains the ranks. Pure logic, no server types.
#pragma once

#include "Define.h"

namespace ClassicArmorDebuff
{
    enum class Landing : uint8
    {
        NoRule,                                                 // no rule of its own: the stacking groups decide
        Replaces,                                               // the landing debuff removes the one that is up
        Refused                                                 // the one that is up keeps the landing debuff off
    };

    constexpr bool IsFaerieFire(uint32 spellId)
    {
        return spellId == 770 || spellId == 778 || spellId == 9749 || spellId == 9907;
    }

    constexpr bool IsCurseOfRecklessness(uint32 spellId)
    {
        return spellId == 704 || spellId == 7658 || spellId == 7659 || spellId == 11717;
    }

    // Puncture Armor (Bashguuder, Rivenspike, Vibroblade) and Armor Shatter (Annihilator)
    constexpr bool IsWeaponDebuff(uint32 spellId)
    {
        return spellId == 17315 || spellId == 16928;
    }

    constexpr Landing OnLanding(uint32 landing, uint32 existing, bool landingIsWeaker)
    {
        constexpr uint32 SUNDER_ARMOR = 7386;
        constexpr uint32 EXPOSE_ARMOR = 8647;
        constexpr uint32 DUST_CLOUD = 1265899;
        constexpr uint32 DAZZLING_LONGSWORD_FAERIE_FIRE = 13752;

        if (IsFaerieFire(landing) || IsCurseOfRecklessness(landing))
        {
            if (IsWeaponDebuff(existing) || (existing == DUST_CLOUD && !landingIsWeaker))
                return Landing::Replaces;

            if (existing == DAZZLING_LONGSWORD_FAERIE_FIRE && IsFaerieFire(landing))
                return Landing::Replaces;
        }

        if (landing == EXPOSE_ARMOR && existing == SUNDER_ARMOR)
            return Landing::Replaces;

        if (landing == SUNDER_ARMOR && existing == EXPOSE_ARMOR)
            return Landing::Refused;

        if (IsWeaponDebuff(landing) && (IsFaerieFire(existing) || IsCurseOfRecklessness(existing) || existing == DUST_CLOUD))
            return Landing::Refused;

        return Landing::NoRule;
    }
}
