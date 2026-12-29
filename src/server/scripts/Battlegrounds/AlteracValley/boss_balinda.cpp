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

#include "ScriptMgr.h"
#include "ScriptedCreature.h"

// Spells and timers as the official realm's Captain Balinda Stonehearth casts them (live capture 2026-12-11, one whole
// fight): Fireball back to back, Polymorph about every 17 s, Slow, Arcane Explosion about every 9 s, and Dispel Magic on
// herself. She has no Water Elemental and no Ice Block there, and neither has the original Alterac Valley script.
enum Spells
{
    SPELL_FIREBALL                          = 12466,
    SPELL_POLYMORPH                         = 13323,
    SPELL_ARCANE_EXPLOSION                  = 13745,
    SPELL_DISPEL_MAGIC                      = 15090,
    SPELL_SLOW                              = 19137
};

enum Texts
{
    SAY_AGGRO                              = 0,
    SAY_EVADE                              = 1,
    SAY_SALVATION                          = 2,
};

enum Action
{
    ACTION_BUFF_YELL                        = -30001 // shared from Battleground
};

enum Events
{
    EVENT_FIREBALL = 1,
    EVENT_POLYMORPH,
    EVENT_ARCANE_EXPLOSION,
    EVENT_DISPEL_MAGIC,
    EVENT_SLOW,
    EVENT_CHECK_RESET,          // Checks if Balinda is outside of the building.
};

struct boss_balinda : public ScriptedAI
{
    boss_balinda(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        events.Reset();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        Talk(SAY_AGGRO);
        events.ScheduleEvent(EVENT_DISPEL_MAGIC, 1s);
        events.ScheduleEvent(EVENT_FIREBALL, 2s);
        events.ScheduleEvent(EVENT_POLYMORPH, 5s, 6s);
        events.ScheduleEvent(EVENT_SLOW, 6s, 8s);
        events.ScheduleEvent(EVENT_ARCANE_EXPLOSION, 11s, 13s);
        events.ScheduleEvent(EVENT_CHECK_RESET, 5s);
    }

    void DoAction(int32 actionId) override
    {
        if (actionId == ACTION_BUFF_YELL)
            Talk(SAY_AGGRO);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_FIREBALL:
                    DoCastVictim(SPELL_FIREBALL);
                    events.ScheduleEvent(EVENT_FIREBALL, 5s, 6s);
                    break;
                case EVENT_POLYMORPH:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 30.0f, true))
                        DoCast(target, SPELL_POLYMORPH);
                    else
                        DoCastVictim(SPELL_POLYMORPH);
                    events.ScheduleEvent(EVENT_POLYMORPH, 16s, 18s);
                    break;
                case EVENT_SLOW:
                    DoCastVictim(SPELL_SLOW);
                    events.ScheduleEvent(EVENT_SLOW, 15s, 20s);
                    break;
                case EVENT_ARCANE_EXPLOSION:
                    if (me->IsWithinMeleeRange(me->GetVictim()))
                    {
                        DoCastSelf(SPELL_ARCANE_EXPLOSION);
                        events.ScheduleEvent(EVENT_ARCANE_EXPLOSION, 8s, 10s);
                    }
                    else
                        events.ScheduleEvent(EVENT_ARCANE_EXPLOSION, 1s);
                    break;
                case EVENT_DISPEL_MAGIC:
                    DoCastSelf(SPELL_DISPEL_MAGIC);
                    events.ScheduleEvent(EVENT_DISPEL_MAGIC, 5s, 11s);
                    break;
                case EVENT_CHECK_RESET:
                    if (me->GetDistance2d(me->GetHomePosition().GetPositionX(), me->GetHomePosition().GetPositionY()) > 50)
                    {
                        EnterEvadeMode();
                        Talk(SAY_EVADE);
                    }
                    events.ScheduleEvent(EVENT_CHECK_RESET, 5s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    EventMap events;
};

void AddSC_boss_balinda()
{
    RegisterCreatureAI(boss_balinda);
}
