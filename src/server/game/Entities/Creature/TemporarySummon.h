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

#ifndef TRINITYCORE_TEMPSUMMON_H
#define TRINITYCORE_TEMPSUMMON_H

#include "Creature.h"

enum PetEntry
{
    // Warlock pets
    PET_IMP             = 416,
    PET_FEL_HUNTER      = 691,
    PET_VOID_WALKER     = 1860,
    PET_SUCCUBUS        = 1863,
    PET_DOOMGUARD       = 18540,
    PET_FELGUARD        = 30146,
    PET_INCUBUS         = 185317,   // WoW Forever: Summon Incubus 713 summons 185317 (client DB2), the Sayaad as the Succubus

    // Death Knight pets
    PET_GHOUL           = 26125,

    // Shaman pet
    PET_SPIRIT_WOLF     = 29264,

    // Classic 1.60 (WoW Forever) hunter talent Summon Hawk: the hawk the dive leaves for 18 s
    PET_HUNTER_HAWK     = 264850
};

// Classic 1.60 (WoW Forever) Summon Hawk: the hunter talents that reach the hawk as they reach the tamed pet (wowsims/forever, MIT,
// docs/evidence EV-0073, EV-0074). The hawk carries no Tamed Pet Passive for their spell modifiers to land on, so the hawk code reads them
// off the hunter.
enum HunterHawkTalents : uint32
{
    SPELL_HUNTER_HAWK_FEROCITY          = 19598,    // "+$s1% crit for your pets", 2/4/6/8/10 by rank
    SPELL_HUNTER_HAWK_UNLEASHED_FURY    = 19616,    // "Increases the damage done by your pets and hawks by $s1%", 3/6/9/12/15 by rank
    SPELL_HUNTER_HAWK_FOCUSED_FIRE      = 1223755   // "all damage you and your pet deal +$s1% while your pet is active", 1/2 by rank
};

// The hawk swing in the live logs was read only off hunters with Unleashed Fury 5/5 and Focused Fire 2/2 (EV-0073): the roll and the attack
// power a point of damage per second below are those log numbers with the two talents taken out, and the talents then go on top for the
// hunter who has them.
constexpr float HUNTER_HAWK_LOG_TALENT_MULTIPLIER = 1.15f * 1.02f;

// The hawk's share of its hunter's attack power, the attack power a point of damage per second takes (112 in the logs since the hotfix of
// 4 December 2026, EV-0073) and the seconds its swing counts for, whatever its haste
constexpr float HUNTER_HAWK_ATTACK_POWER_SHARE = 0.8f;
constexpr float HUNTER_HAWK_ATTACK_POWER_PER_DPS = 112.0f * HUNTER_HAWK_LOG_TALENT_MULTIPLIER;
constexpr float HUNTER_HAWK_SWING_SECONDS = 2.5f;

// The vanilla SPELL_EFFECT_SUMMON_DEMON as the 1.60 client carries it: an uncontrolled demon at the warlock's side
constexpr uint32 SUMMON_PROPERTIES_INFERNAL = 6632;     // Inferno 1122
constexpr uint32 SUMMON_PROPERTIES_DOOMGUARD = 6875;    // Ritual of Doom Effect 18541, Bane of Doom Effect 18662

struct SummonPropertiesEntry;

class TC_GAME_API TempSummon : public Creature
{
    public:
        explicit TempSummon(SummonPropertiesEntry const* properties, WorldObject* owner, bool isWorldObject);
        virtual ~TempSummon();
        void Update(uint32 diff) override;
        virtual void InitStats(WorldObject* summoner, Milliseconds duration);
        virtual void InitSummon(WorldObject* summoner);
        void UpdateObjectVisibilityOnCreate() override;
        void UpdateObjectVisibilityOnDestroy() override;
        virtual void UnSummon(uint32 msTime = 0);
        void RemoveFromWorld() override;
        void SetTempSummonType(TempSummonType type);
        void SaveToDB(uint32 /*mapid*/, std::vector<Difficulty> const& /*spawnDifficulties*/) override { }
        WorldObject* GetSummoner() const;
        Unit* GetSummonerUnit() const;
        Creature* GetSummonerCreatureBase() const;
        GameObject* GetSummonerGameObject() const;
        ObjectGuid GetSummonerGUID() const { return m_summonerGUID; }
        TempSummonType GetSummonType() const { return m_type; }
        Milliseconds GetTimer() const { return m_timer; }
        void RefreshTimer() { m_timer = m_lifetime; }
        void ModifyTimer(Milliseconds mod) { m_timer += mod; m_lifetime += mod; }
        Optional<uint32> GetCreatureIdVisibleToSummoner() const { return m_creatureIdVisibleToSummoner; }
        Optional<uint32> GetDisplayIdVisibleToSummoner() const { return m_displayIdVisibleToSummoner; }
        bool CanFollowOwner() const { return m_canFollowOwner; }
        void SetCanFollowOwner(bool can) { m_canFollowOwner = can; }

        bool IsDismissedOnFlyingMount() const { return !HasFlag(CREATURE_STATIC_FLAG_5_DONT_DISMISS_ON_FLYING_MOUNT); }
        void SetDontDismissOnFlyingMount(bool dontDismissOnFlyingMount) { _staticFlags.ApplyFlag(CREATURE_STATIC_FLAG_5_DONT_DISMISS_ON_FLYING_MOUNT, dontDismissOnFlyingMount); }

        bool IsAutoResummoned() const { return !HasFlag(CREATURE_STATIC_FLAG_6_DO_NOT_AUTO_RESUMMON_THIS_COMPANION_CREATURE); }
        void SetDontAutoResummon(bool dontAutoResummon) { _staticFlags.ApplyFlag(CREATURE_STATIC_FLAG_6_DO_NOT_AUTO_RESUMMON_THIS_COMPANION_CREATURE, dontAutoResummon); }

        SummonPropertiesEntry const* const m_Properties;

        std::string GetDebugInfo() const override;

    protected:
        std::ptrdiff_t FindUsableTotemSlot(Unit const* summoner) const;

    private:
        bool IsSharingTotemSlotWith(ObjectGuid objectGuid) const;
        TempSummonType m_type;
        Milliseconds m_timer;
        Milliseconds m_lifetime;
        ObjectGuid m_summonerGUID;
        Optional<uint32> m_creatureIdVisibleToSummoner;
        Optional<uint32> m_displayIdVisibleToSummoner;
        bool m_canFollowOwner;
};

class TC_GAME_API Minion : public TempSummon
{
    public:
        Minion(SummonPropertiesEntry const* properties, Unit* owner, bool isWorldObject);
        void InitStats(WorldObject* summoner, Milliseconds duration) override;
        void RemoveFromWorld() override;
        void setDeathState(DeathState s) override;
        Unit* GetOwner() const { return m_owner; }
        float GetFollowAngle() const override { return m_followAngle; }
        void SetFollowAngle(float angle) { m_followAngle = angle; }

        // Warlock pets
        bool IsPetImp() const { return GetEntry() == PET_IMP; }
        bool IsPetFelhunter() const { return GetEntry() == PET_FEL_HUNTER; }
        bool IsPetVoidwalker() const { return GetEntry() == PET_VOID_WALKER; }
        bool IsPetSayaad() const { return GetEntry() == PET_SUCCUBUS || GetEntry() == PET_INCUBUS; }
        bool IsPetDoomguard() const { return GetEntry() == PET_DOOMGUARD; }
        bool IsPetFelguard() const { return GetEntry() == PET_FELGUARD; }
        bool IsWarlockPet() const { return IsPetImp() || IsPetFelhunter() || IsPetVoidwalker() || IsPetSayaad() || IsPetDoomguard() || IsPetFelguard(); }

        // Death Knight pets
        bool IsPetGhoul() const { return GetEntry() == PET_GHOUL; } // Ghoul may be guardian or pet

        // Shaman pet
        bool IsSpiritWolf() const { return GetEntry() == PET_SPIRIT_WOLF; } // Spirit wolf from feral spirits
        bool IsHunterHawk() const { return GetEntry() == PET_HUNTER_HAWK; } // Classic 1.60 Summon Hawk

        bool IsGuardianPet() const;

        std::string GetDebugInfo() const override;
    protected:
        Unit* const m_owner;
        float m_followAngle;
};

class TC_GAME_API Guardian : public Minion
{
    public:
        Guardian(SummonPropertiesEntry const* properties, Unit* owner, bool isWorldObject);
        void InitStats(WorldObject* summoner, Milliseconds duration) override;
        bool InitStatsForLevel(uint8 level);
        void InitSummon(WorldObject* summoner) override;

        bool UpdateStats(Stats stat) override;
        bool UpdateAllStats() override;
        void UpdateResistances(uint32 school) override;
        void UpdateArmor() override;
        void UpdateMaxHealth() override;
        void UpdateMaxPower(Powers power) override;
        void UpdateAttackPowerAndDamage(bool ranged = false) override;
        void UpdateDamagePhysical(WeaponAttackType attType) override;

        int32 GetBonusDamage() const { return m_bonusSpellDamage; }
        float GetBonusStatFromOwner(Stats stat) const { return m_statFromOwner[stat]; }
        void SetBonusDamage(int32 damage);
        void UpdateHunterHawkAttackTime();
        std::string GetDebugInfo() const override;
    protected:
        void InitForeverPetWeapon(uint8 petlevel);

        int32   m_bonusSpellDamage;
        float   m_statFromOwner[MAX_STATS];
};

class TC_GAME_API Puppet : public Minion
{
    public:
        Puppet(SummonPropertiesEntry const* properties, Unit* owner);
        void InitStats(WorldObject* summoner, Milliseconds duration) override;
        void InitSummon(WorldObject* summoner) override;
        void Update(uint32 time) override;
};

#endif
