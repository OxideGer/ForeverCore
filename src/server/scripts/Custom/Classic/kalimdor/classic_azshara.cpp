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

// Classic 1.60 port of VMaNGOS src/scripts/kalimdor/azshara/azshara.cpp (Nostalrius lineage, GPL-2)
// Ported: mob_maws, go_bay_of_storms (The Wrath of Neptulon, 8729: the Arcanite Buoy calls Maws to the Bay of Storms)

#include "ScriptMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "QuaternionData.h"
#include "ScriptedCreature.h"
#include <array>

/*#####
 ## mob_maws
 ######*/

enum Maws
{
    SPELL_DARK_WATER                = 25743,
    SPELL_FRENZY                    = 19812,
    SPELL_RAMPAGE                   = 25744,

    // "The beast returns from whence it came. The wrath of Neptulon has subsided." (broadcast text 11160, sent to the world)
    SAY_MAWS_DEATH                  = 0,

    GO_BAY_OF_STORMS                = 180670,

    FACTION_MAWS_HOSTILE            = 14,

    EVENT_MAWS_RAMPAGE              = 1,
    EVENT_MAWS_FRENZY,
    EVENT_MAWS_DARK_WATER
};

// The lap Maws swims round the bay out of combat. It leaves the buoy calm for its first lap and turns hostile after it.
std::array<Position, 15> const MawsPatrol =
{ {
    { 3525.413330f, -6673.905273f, -20.0f }, // not used: VMaNGOS keeps it as the lap's end point under water
    { 3561.725098f, -6647.203613f, -7.5f },
    { 3569.491211f, -6601.534668f, -7.5f },
    { 3567.581787f, -6601.534668f, -7.5f },
    { 3556.089844f, -6580.337402f, -7.5f },
    { 3535.929199f, -6566.029785f, -7.5f },
    { 3512.707275f, -6560.118164f, -7.5f },
    { 3481.141113f, -6564.093262f, -7.5f },
    { 3471.087158f, -6577.640137f, -7.5f },
    { 3457.589844f, -6601.105957f, -7.5f },
    { 3455.857666f, -6626.840820f, -7.5f },
    { 3464.808838f, -6650.078613f, -7.5f },
    { 3482.844238f, -6667.317383f, -7.5f },
    { 3506.620361f, -6675.020020f, -7.5f },
    { 3525.413330f, -6673.905273f, -7.5f }
} };

uint32 constexpr MAWS_LAST_PATROL_POINT = 14;

Position const BayOfStormsPos = { 3477.38f, -6565.47f, -20.0101f, 1.79769f };

struct classic_mob_maws : public ScriptedAI
{
    classic_mob_maws(Creature* creature) : ScriptedAI(creature), _lastPoint(2), _phaseTwo(false), _sinceDamaged(0) { }

    void JustAppeared() override
    {
        // VMaNGOS event 9542 summons the storm next to Maws for 9000 s; TC event scripts cannot summon an object, so Maws
        // brings it. It is bound to Maws and also goes when Maws dies or is removed.
        if (GameObject* storm = me->SummonGameObject(GO_BAY_OF_STORMS, BayOfStormsPos,
            QuaternionData::fromEulerAnglesZYX(BayOfStormsPos.GetOrientation(), 0.0f, 0.0f), 9000s))
            _stormGUID = storm->GetGUID();

        ResumePatrol();
    }

    void Reset() override
    {
        _events.Reset();
        _phaseTwo = false;
        _sinceDamaged = 0;
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        // Maws goes back to its lap where it left it, not to where it was summoned.
        if (!_EnterEvadeMode(why))
            return;

        Reset();
        ResumePatrol();
    }

    void ResumePatrol()
    {
        me->SetWalk(me->GetFaction() == FACTION_MAWS_HOSTILE);
        me->GetMotionMaster()->MovePoint(_lastPoint, MawsPatrol[_lastPoint]);
    }

    void MovementInform(uint32 type, uint32 pointId) override
    {
        if (type != POINT_MOTION_TYPE || me->IsEngaged())
            return;

        if (pointId < MAWS_LAST_PATROL_POINT)
            _lastPoint = pointId + 1;
        else
        {
            if (me->GetFaction() != FACTION_MAWS_HOSTILE)
                me->SetFaction(FACTION_MAWS_HOSTILE);
            _lastPoint = 1;
        }

        ResumePatrol();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _sinceDamaged = 0;
        _events.ScheduleEvent(EVENT_MAWS_RAMPAGE, 20s, 120s);
        _events.ScheduleEvent(EVENT_MAWS_FRENZY, 25s);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& /*damage*/, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        _sinceDamaged = 0;
    }

    void JustDied(Unit* /*killer*/) override
    {
        DespawnStorm();
        Talk(SAY_MAWS_DEATH);
    }

    void DespawnStorm()
    {
        if (GameObject* storm = ObjectAccessor::GetGameObject(*me, _stormGUID))
            storm->DespawnOrUnsummon();
        _stormGUID.Clear();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        // Kiting Maws round the bay without hurting it ends the fight after 30 seconds (VMaNGOS).
        _sinceDamaged += diff;
        if (_sinceDamaged >= 30 * IN_MILLISECONDS)
        {
            EnterEvadeMode(EvadeReason::Other);
            return;
        }

        if (!_phaseTwo && me->HealthBelowPct(20))
        {
            // Below 20%: Rampage every 12 s, Frenzy every 15 s and Dark Water every 15 s. A pending timer is never pushed later.
            _phaseTwo = true;
            if (_events.GetTimeUntilEvent(EVENT_MAWS_RAMPAGE) > 12s)
                _events.RescheduleEvent(EVENT_MAWS_RAMPAGE, 12s);
            if (_events.GetTimeUntilEvent(EVENT_MAWS_FRENZY) > 15s)
                _events.RescheduleEvent(EVENT_MAWS_FRENZY, 15s);
            _events.ScheduleEvent(EVENT_MAWS_DARK_WATER, 15s);
        }

        _events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_MAWS_RAMPAGE:
                    DoCastVictim(SPELL_RAMPAGE);
                    if (_phaseTwo)
                        _events.Repeat(12s);
                    else
                        _events.Repeat(20s, 120s);
                    break;
                case EVENT_MAWS_FRENZY:
                    DoCastSelf(SPELL_FRENZY);
                    _events.Repeat(_phaseTwo ? 15s : 25s);
                    break;
                case EVENT_MAWS_DARK_WATER:
                    DoCastSelf(SPELL_DARK_WATER);
                    _events.Repeat(15s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    EventMap _events;
    ObjectGuid _stormGUID;
    uint32 _lastPoint;
    bool _phaseTwo;
    uint32 _sinceDamaged;
};

/*#####
 ## go_bay_of_storms
 ######*/

// The lightning over the bay while Maws is out: the object plays its three custom animations in turn, one every 3 to 8 s.
struct classic_go_bay_of_storms : public GameObjectAI
{
    classic_go_bay_of_storms(GameObject* go) : GameObjectAI(go), _animId(0), _animTimer(1000) { }

    void UpdateAI(uint32 diff) override
    {
        if (_animTimer > diff)
        {
            _animTimer -= diff;
            return;
        }

        _animTimer = urand(3000, 8000);
        me->SendCustomAnim(_animId);
        _animId = (_animId + 1) % 3;
    }

private:
    uint32 _animId;
    uint32 _animTimer;
};

void AddSC_classic_azshara()
{
    RegisterCreatureAI(classic_mob_maws);
    RegisterGameObjectAI(classic_go_bay_of_storms);
}
