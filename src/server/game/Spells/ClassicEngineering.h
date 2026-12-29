// Classic 1.60 (WoW Forever): the gnome racial Engineering Specialization (20593) "reduces the rate of engineering devices failing or
// backfiring when you use them by 20%". The aura is a dummy that carries the 20. Read as a share of the failures, so a device that fails half
// the time fails 40 % of the time for a gnome. Scripts of devices ask it only after they have rolled a failure.
#pragma once

#include "Random.h"
#include "SpellAuraEffects.h"
#include "Unit.h"

namespace ClassicEngineering
{
    inline constexpr uint32 SPELL_ENGINEERING_SPECIALIZATION = 20593;

    // true when the user's racial saves a device that was about to fail
    inline bool IsFailurePrevented(Unit const* user)
    {
        AuraEffect const* racial = user ? user->GetAuraEffect(SPELL_ENGINEERING_SPECIALIZATION, EFFECT_0) : nullptr;
        return racial && roll_chance(racial->GetAmount());
    }

    inline bool RollFailure(Unit const* user, float chance)
    {
        return roll_chance(chance) && !IsFailurePrevented(user);
    }
}
