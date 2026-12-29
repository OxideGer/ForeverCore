// Diminishing returns categories of Classic 1.60 (WoW Forever). The client data names the category of every spell that has one, in
// SpellCategories.db2, column DiminishType, one bit a category. Its members read:
//   1     roots: Entangling Roots, Frost Nova, Entrapment, Web
//   4     controlled stuns: Hammer of Justice, Cheap Shot, Bash, Pounce, Charge and Intercept Stun, grenades, War Stomp
//   8     charms: Mind Control, Subjugate Demon, the Gnomish Mind Control Cap
//   16    incapacitating effects, one category for all of them: Polymorph, Sap, Gouge, Freezing Trap, Hibernate, Scatter Shot, Repentance,
//         Shackle Undead, Banish, Chastise
//   32    fears, one category for all of them: Fear, Howl of Terror, Seduction, Psychic Scream, Intimidating Shout, Turn Undead, Scare Beast
//   64    silences: Silence, Silenced - Kick, Counterspell - Silenced
//   128   Kidney Shot and Between the Eyes
//   512   stuns off a chance on hit: Impact, Blackout, Pyroclasm, Improved Concussive Shot, Seal of Justice
//   1024  roots off a chance on hit: Counterattack since the launch hotfixes
// A spell with none has no diminishing returns: Blind, Disarm, Riposte, Death Coil, Frost Shock, Spell Lock. Bits 2 (knockbacks) and 256
// (Distract) have no duration to shorten here. Pure logic, no server types.
#pragma once

#include "SharedDefines.h"

namespace ClassicDiminish
{
    constexpr DiminishingGroup GroupOf(uint32 spellId, int32 diminishType)
    {
        switch (spellId)
        {
            // Launch notes of 3 Nov 2026: roots off a chance on hit now obey diminishing returns. The first client data still has no type
            // for these three, which the notes name beside Entrapment and Counterattack.
            case 12494:                                         // Frostbite
            case 19229:                                         // Improved Wing Clip
            case 23694:                                         // Improved Hamstring
                return DIMINISHING_TRIGGER_ROOT;
            default:
                break;
        }

        switch (diminishType)
        {
            case 1:
                return DIMINISHING_ROOT;
            case 4:
                return DIMINISHING_STUN;
            case 8:
                return DIMINISHING_CHARM;
            case 16:
                return DIMINISHING_INCAPACITATE;
            case 32:
                return DIMINISHING_FEAR;
            case 64:
                return DIMINISHING_SILENCE;
            case 128:
                return DIMINISHING_KIDNEY_SHOT;
            case 512:
                return DIMINISHING_TRIGGER_STUN;
            case 1024:
                return DIMINISHING_TRIGGER_ROOT;
            default:
                return DIMINISHING_NONE;
        }
    }
}
