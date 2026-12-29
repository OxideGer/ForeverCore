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

// Classic 1.60 port of VMaNGOS src/scripts/eastern_kingdoms/swamp_of_sorrows/sunken_temple/sunken_temple.cpp
// (ScriptDev2 / ScriptDev0 lineage, GPL-2)
// Ported: npc_malfurion_stormrage (15362), at_shade_of_eranikus (4016). Quest support: 8733
// Avatar of Hakkar event from the VMaNGOS world DB scripts: npc_shade_of_hakkar (8440), npc_nightmare_suppressor (8497),
// go_eternal_flame (148418-148421)

#include "ScriptMgr.h"
#include "Creature.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "InstanceScript.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "DB2Structure.h"
#include "Map.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include "classic_script_text.h"
#include "classic_sunken_temple.h"

namespace
{
enum ClassicSTQuests
{
    QUEST_ST_THE_CHARGE_OF_DRAGONFLIGHTS = 8555,
    QUEST_ST_ERANIKUS_TYRANT_OF_DREAMS   = 8733
};

enum ClassicSTMalfurion
{
    EMOTE_ST_MALFURION1                 = 11191,
    SAY_ST_MALFURION1                   = 11193,
    SAY_ST_MALFURION2                   = 11194,
    SAY_ST_MALFURION3                   = 11195,
    SAY_ST_MALFURION4                   = 11196,

    SPELL_ST_RESURRECTION_VISUAL        = 20761,

    MAX_ST_MALFURION_TEMPLE_SPEECHES    = 7
};
}

/*######
## npc_malfurion_stormrage
######*/

struct classic_npc_malfurion_stormrage : public ScriptedAI
{
    classic_npc_malfurion_stormrage(Creature* creature) : ScriptedAI(creature), _sayTimer(3000), _speech(0), _inDungeon(false) { }

    void Reset() override { }

    // VMaNGOS did this in the AI constructor
    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();

        _speech = 0;
        _sayTimer = 3000;
        me->RemoveNpcFlag(NPCFlags(UNIT_NPC_FLAG_QUESTGIVER | UNIT_NPC_FLAG_GOSSIP));

        // Prevents interference with Waking Legends
        _inDungeon = me->GetMap()->IsDungeon();

        if (_inDungeon)
        {
            // If in temple, spawn invisible, emote "Walls Tremble"
            me->SetVisible(false);
            ClassicScriptText(EMOTE_ST_MALFURION1, me);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        // We are in Sunken Temple
        if (!_inDungeon || _speech >= MAX_ST_MALFURION_TEMPLE_SPEECHES)
            return;

        if (_sayTimer <= diff)
        {
            switch (_speech)
            {
                case 0:
                    me->SetVisible(true);
                    me->HandleEmoteCommand(EMOTE_ONESHOT_ROAR);
                    // Resurrection visual
                    me->CastSpell(me, SPELL_ST_RESURRECTION_VISUAL, true);
                    _sayTimer = 1500;
                    break;
                case 1:
                    me->HandleEmoteCommand(EMOTE_ONESHOT_BOW);
                    _sayTimer = 2000;
                    break;
                case 2:
                    ClassicScriptText(SAY_ST_MALFURION1, me);
                    _sayTimer = 10000;
                    break;
                case 3:
                    ClassicScriptText(SAY_ST_MALFURION2, me);
                    _sayTimer = 10000;
                    break;
                case 4:
                    ClassicScriptText(SAY_ST_MALFURION3, me);
                    _sayTimer = 8000;
                    break;
                case 5:
                    ClassicScriptText(SAY_ST_MALFURION4, me);
                    _sayTimer = 5000;
                    break;
                case 6:
                    me->SetNpcFlag(NPCFlags(UNIT_NPC_FLAG_QUESTGIVER | UNIT_NPC_FLAG_GOSSIP));
                    break;
                default:
                    break;
            }

            ++_speech;
        }
        else
            _sayTimer -= diff;
    }

private:
    uint32 _sayTimer;
    uint32 _speech;
    bool _inDungeon;
};

/*######
## at_shade_of_eranikus
######*/

// Summon Malfurion trigger (AQ scepter quest)
class classic_at_shade_of_eranikus : public AreaTriggerScript
{
public:
    classic_at_shade_of_eranikus() : AreaTriggerScript("classic_at_shade_of_eranikus") { }

    bool OnTrigger(Player* player, AreaTriggerEntry const* areaTrigger) override
    {
        if (!player || !player->IsAlive() || !areaTrigger)
            return false;

        if (areaTrigger->ID != AREATRIGGER_ST_MALFURION)
            return false;

        // Don't spawn if player did not complete Charge of Dragonflights, or already on/done with Malfurion quest
        if (!player->GetQuestRewardStatus(QUEST_ST_THE_CHARGE_OF_DRAGONFLIGHTS)
            || player->GetQuestStatus(QUEST_ST_ERANIKUS_TYRANT_OF_DREAMS) != QUEST_STATUS_NONE
            || player->GetQuestRewardStatus(QUEST_ST_ERANIKUS_TYRANT_OF_DREAMS))
            return false;

        // Check if Malfurion already spawned
        if (GetClosestCreatureWithEntry(player, NPC_ST_MALFURION, 50.0f))
            return true;

        // Summon for real now
        if (player->SummonCreature(NPC_ST_MALFURION, areaTrigger->Pos.X, areaTrigger->Pos.Y - 15, areaTrigger->Pos.Z, 1.52f, TEMPSUMMON_CORPSE_DESPAWN, 0s))
            return true;

        return false;
    }
};

/*######
## Avatar of Hakkar event
######*/

// VMaNGOS world DB (event_scripts 8502, generic_scripts 850200-850220, creature_ai_events 8440 / 8497, Suppression aura
// 12623 in SpellAuras.cpp). The Egg of Hakkar in the Hakkar room brings out the Shade of Hakkar; Hakkari Minions come
// out of the summoning circles, Hakkari Bloodkeepers carry the blood that puts out the four Eternal Flames, and Nightmare
// Suppressors walk in from the doors to channel Suppression on the Shade: three channels at once end the event. The fourth
// flame turns the Shade into the Avatar of Hakkar. Live (EG Link 71037 / 71139) shows the same: one spawn of entry 8440 that
// becomes the Avatar (8,337 then 19,901 health), Summon Hakkar four times a run, four Bloodkeepers, three Suppressors.
namespace
{
enum ClassicSTAvatarEvent
{
    SPELL_ST_SUMMON_HAKKAR          = 12639,
    SPELL_ST_AVATAR_SUMMONED        = 12948,
    SPELL_ST_SUPPRESSION            = 12623,
    SPELL_ST_SUMMONED_DEMON         = 7741,
    SPELL_ST_LASH                   = 6607,
    SPELL_ST_CURSE_OF_TONGUES       = 12889,
    SPELL_ST_CAUSE_INSANITY         = 12888,

    SAY_ST_SHADE_FIRST_FLAME        = 4543,
    SAY_ST_SHADE_SECOND_FLAME       = 6252,
    SAY_ST_SHADE_THIRD_FLAME        = 6253,
    SAY_ST_SHADE_FOURTH_FLAME       = 4545,
    SAY_ST_SHADE_HAKKAR_LIVES       = 6254,
    SAY_ST_AVATAR_AGGRO             = 4546,
    SAY_ST_SHADE_SUPPRESSED         = 4544,
    EMOTE_ST_SUPPRESSOR_CAST        = 4547,
    SAY_ST_SUPPRESSOR_SPAWN_1       = 4529,  // .. 4532

    SOUND_ST_BRAZIER_1              = 5867,  // .. 5870
    SOUND_ST_AVATAR_AGGRO           = 5871,

    ACTION_ST_SUPPRESSOR_ARRIVED    = 1,

    EVENT_ST_LASH                   = 1,
    EVENT_ST_CURSE_OF_TONGUES,
    EVENT_ST_CAUSE_INSANITY
};

// summoning circles (Evil God Summoning Circle 148998) and the Hakkari Minion spot of each (generic_scripts 850205-850212)
struct ClassicSTSummonCircle
{
    Position Circle;
    Position Minion;
};

ClassicSTSummonCircle const ClassicSTCircles[8] =
{
    { { -467.622f, 290.573f, -90.8275f,  0.523598f }, { -467.630f, 290.649f, -90.7441f, 1.22173f  } }, // A
    { { -456.914f, 286.912f, -90.8275f,  1.09956f  }, { -456.909f, 287.061f, -90.7442f, 0.977384f } }, // B
    { { -451.389f, 272.707f, -90.8275f,  2.49582f  }, { -451.506f, 272.673f, -90.7442f, 3.07178f  } }, // C
    { { -456.843f, 261.305f, -90.8275f,  0.715585f }, { -456.858f, 261.533f, -90.7442f, 0.628319f } }, // D
    { { -467.861f, 257.761f, -90.8275f, -3.12412f  }, { -467.922f, 257.830f, -90.7441f, 3.1765f   } }, // E
    { { -476.698f, 260.680f, -90.8275f, -1.23918f  }, { -476.667f, 260.690f, -90.7441f, 2.61799f  } }, // F
    { { -482.814f, 271.267f, -90.8275f, -0.017452f }, { -482.947f, 271.299f, -90.7441f, 2.79253f  } }, // G
    { { -477.915f, 285.490f, -90.8275f, -1.97222f  }, { -477.820f, 285.663f, -90.7441f, 3.76991f  } }  // H
};

enum ClassicSTCircle : uint8 { CA, CB, CC, CD, CE, CF, CG, CH };

// Hakkari Minions after each flame: seconds after the flame, circle (generic_scripts 850213 / 850215 / 850217)
struct ClassicSTMinionStep
{
    uint32 Seconds;
    uint8 Circle;
};

ClassicSTMinionStep const ClassicSTFlame1Minions[] =
{
    { 46, CD }, { 52, CC }, { 57, CB }, { 62, CG }, { 68, CE }, { 68, CH }, { 68, CF }, { 73, CA }
};

ClassicSTMinionStep const ClassicSTFlame2Minions[] =
{
    { 0, CD }, { 10, CC }, { 26, CF }, { 31, CE }, { 37, CB }, { 37, CG }, { 37, CH }, { 53, CA }, { 63, CD }, { 74, CC }
};

ClassicSTMinionStep const ClassicSTFlame3Minions[] =
{
    { 7, CF }, { 12, CE }, { 18, CB }, { 18, CG }, { 23, CA }, { 28, CH }, { 49, CD }, { 55, CC }, { 65, CF }, { 70, CE }, { 76, CG }
};

// Nightmare Suppressors: spawn by a door, walk to a spot by the Shade (creature_ai_scripts 844004, generic_scripts 850214-850218)
struct ClassicSTSuppressorPath
{
    Position Spawn;
    Position Target;
};

ClassicSTSuppressorPath const ClassicSTSuppressors[3] =
{
    { { -511.953f, 277.613f, -90.7445f, 0.0f }, { -479.385f, 266.634f, -90.5644f, 0.0f } },
    { { -420.937f, 279.458f, -90.7446f, 0.0f }, { -454.664f, 267.629f, -90.7051f, 0.0f } },
    { { -419.751f, 286.416f, -90.7447f, 0.0f }, { -457.903f, 285.800f, -90.6785f, 0.0f } }
};

uint32 const ClassicSTMaxBloodkeepers = 4;   // VMaNGOS unique summon limit within 100 yards
}

struct classic_npc_st_shade_of_hakkar : public ScriptedAI
{
    classic_npc_st_shade_of_hakkar(Creature* creature) : ScriptedAI(creature), _summons(creature), _instance(creature->GetInstanceScript()) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();
        SetShadeImmune(true);

        for (uint8 i = 0; i < 8; ++i)
        {
            Position const& pos = ClassicSTCircles[i].Circle;
            if (GameObject* circle = me->SummonGameObject(GO_ST_EVIL_GOD_SUMMONING_CIRCLE, pos, QuaternionData::fromEulerAnglesZYX(pos.GetOrientation(), 0.0f, 0.0f),
                0s, GO_SUMMON_TIMED_OR_CORPSE_DESPAWN))   // owned: gone with the Shade, or by RemoveAllGameObjects
                _circleGUIDs[i] = circle->GetGUID();
        }

        // 4 seconds in, one Hakkari Minion at every circle
        me->m_Events.AddEventAtOffset([this]()
        {
            for (uint8 i = 0; i < 8; ++i)
                SummonMinion(i);
        }, 4s);

        _bloodkeeperTimer = urand(4000, 5000);
        _suppressorTimer = 60000;
        _suppressionCheckTimer = 3000;
        _eventTimer = 20 * MINUTE * IN_MILLISECONDS;   // VMaNGOS scripted map event 8502 time limit
    }

    void SetShadeImmune(bool apply)
    {
        me->SetReactState(apply ? REACT_PASSIVE : REACT_AGGRESSIVE);
        me->SetImmuneToPC(apply);
        me->SetUninteractible(apply);
    }

    void SummonMinion(uint8 circle)
    {
        me->SummonCreature(NPC_ST_HAKKARI_MINION, ClassicSTCircles[circle].Minion, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 5min);
        if (GameObject* go = ObjectAccessor::GetGameObject(*me, _circleGUIDs[circle]))
            go->SendCustomAnim(1);
    }

    void ScheduleMinions(ClassicSTMinionStep const* steps, size_t count)
    {
        for (size_t i = 0; i < count; ++i)
        {
            uint8 const circle = steps[i].Circle;
            if (!steps[i].Seconds)
                SummonMinion(circle);
            else
                me->m_Events.AddEventAtOffset([this, circle]() { if (!_transformed) SummonMinion(circle); }, Seconds(steps[i].Seconds));
        }
    }

    void JustSummoned(Creature* summon) override
    {
        _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) override
    {
        _summons.Despawn(summon);
    }

    // an Eternal Flame went out: the instance passes the new flame count
    void DoAction(int32 flames) override
    {
        if (_transformed || _failed)
            return;

        switch (flames)
        {
            case 1:
                ClassicScriptText(SAY_ST_SHADE_FIRST_FLAME, me);
                DoCastSelf(SPELL_ST_SUMMON_HAKKAR, true);
                me->PlayDirectSound(SOUND_ST_BRAZIER_1);
                ScheduleMinions(ClassicSTFlame1Minions, std::size(ClassicSTFlame1Minions));
                break;
            case 2:
                ScheduleMinions(ClassicSTFlame2Minions, std::size(ClassicSTFlame2Minions));
                me->m_Events.AddEventAtOffset([this]()
                {
                    me->PlayDirectSound(SOUND_ST_BRAZIER_1 + 1);
                    DoCastSelf(SPELL_ST_SUMMON_HAKKAR, true);
                }, 1s);
                me->m_Events.AddEventAtOffset([this]() { ClassicScriptText(SAY_ST_SHADE_SECOND_FLAME, me); }, 2s);
                break;
            case 3:
                me->PlayDirectSound(SOUND_ST_BRAZIER_1 + 2);
                DoCastSelf(SPELL_ST_SUMMON_HAKKAR, true);
                ClassicScriptText(SAY_ST_SHADE_THIRD_FLAME, me);
                ScheduleMinions(ClassicSTFlame3Minions, std::size(ClassicSTFlame3Minions));
                break;
            case 4:
                BecomeAvatar();
                break;
            default:
                break;
        }
    }

    // generic_scripts 850219
    void BecomeAvatar()
    {
        _transformed = true;
        ClassicScriptText(SAY_ST_SHADE_FOURTH_FLAME, me);
        me->UpdateEntry(NPC_ST_AVATAR_OF_HAKKAR);
        SetShadeImmune(true);   // UpdateEntry took the Avatar's template flags; he is held until he steps out
        DoCastSelf(SPELL_ST_SUMMON_HAKKAR, true);
        me->PlayDirectSound(SOUND_ST_BRAZIER_1 + 3);
        ClassicScriptText(SAY_ST_SHADE_HAKKAR_LIVES, me);
        if (_instance)
            _instance->SetGuidData(NPC_ST_AVATAR_OF_HAKKAR, me->GetGUID());

        me->m_Events.AddEventAtOffset([this]()
        {
            DoCastSelf(SPELL_ST_AVATAR_SUMMONED, true);
            me->RemoveAllGameObjects();   // the summoning circles
            if (_instance)
                _instance->SetData(CLASSIC_ST_TYPE_AVATAR, DONE);
        }, 1s);
        me->m_Events.AddEventAtOffset([this]()
        {
            me->PlayDirectSound(SOUND_ST_AVATAR_AGGRO);
            ClassicScriptText(SAY_ST_AVATAR_AGGRO, me);
        }, 3s);
        me->m_Events.AddEventAtOffset([this]() { SetShadeImmune(false); }, 6s);
    }

    // generic_scripts 850204
    void FailEvent(bool suppressed)
    {
        if (_failed)
            return;

        _failed = true;
        if (suppressed)
            ClassicScriptText(SAY_ST_SHADE_SUPPRESSED, me);

        _summons.DespawnAll();
        me->RemoveAllGameObjects();
        if (_instance)
            _instance->SetData(CLASSIC_ST_TYPE_AVATAR, FAIL);
        me->DespawnOrUnsummon(1s);
    }

    void SummonBloodkeeper()
    {
        uint32 alive = 0;
        for (ObjectGuid const& guid : _summons)
            if (Creature* summon = ObjectAccessor::GetCreature(*me, guid))
                if (summon->GetEntry() == NPC_ST_BLOODKEEPER && summon->IsAlive())
                    ++alive;

        if (alive >= ClassicSTMaxBloodkeepers)
            return;

        // its corpse must last until the blood is looted
        me->SummonCreature(NPC_ST_BLOODKEEPER, ClassicSTCircles[urand(0, 7)].Minion, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 5min);
    }

    void SummonSuppressors()
    {
        for (ClassicSTSuppressorPath const& path : ClassicSTSuppressors)
            me->SummonCreature(NPC_ST_SUPPRESSOR, path.Spawn, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 5min);
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (_instance)
            _instance->SetData(CLASSIC_ST_TYPE_AVATAR_DOORS, 0);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        ScriptedAI::EnterEvadeMode(why);
        // VMaNGOS: the doors open again when the Avatar resets, so a wiped party can come back
        if (_transformed && _instance)
            _instance->SetData(CLASSIC_ST_TYPE_AVATAR_DOORS, 0);
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        // timers of the Avatar's spells as in the Shade of Hakkar SmartAI rows (live casts Lash, Curse of Tongues, Cause Insanity)
        _events.Reset();
        _events.ScheduleEvent(EVENT_ST_LASH, 5s);
        _events.ScheduleEvent(EVENT_ST_CURSE_OF_TONGUES, 6s, 11s);
        _events.ScheduleEvent(EVENT_ST_CAUSE_INSANITY, 13s, 17s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_transformed && !_failed)
        {
            if (_eventTimer <= diff)
            {
                FailEvent(false);
                return;
            }
            _eventTimer -= diff;

            // VMaNGOS 844001: three Suppression channels on him at once and the event is lost
            if (_suppressionCheckTimer <= diff)
            {
                _suppressionCheckTimer = 3000;
                if (me->GetAuraCount(SPELL_ST_SUPPRESSION) >= 3)
                {
                    FailEvent(true);
                    return;
                }
            }
            else
                _suppressionCheckTimer -= diff;

            if (_bloodkeeperTimer <= diff)
            {
                SummonBloodkeeper();
                _bloodkeeperTimer = urand(60000, 110000);
            }
            else
                _bloodkeeperTimer -= diff;

            if (_suppressorTimer <= diff)
            {
                SummonSuppressors();
                _suppressorTimer = urand(60000, 110000);
            }
            else
                _suppressorTimer -= diff;
            return;
        }

        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_ST_LASH:
                    if (me->IsWithinMeleeRange(me->GetVictim()))
                    {
                        DoCastVictim(SPELL_ST_LASH);
                        _events.Repeat(20s, 25s);
                    }
                    else
                        _events.Repeat(1s);
                    break;
                case EVENT_ST_CURSE_OF_TONGUES:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                        DoCast(target, SPELL_ST_CURSE_OF_TONGUES);
                    _events.Repeat(21s, 28s);
                    break;
                case EVENT_ST_CAUSE_INSANITY:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                        DoCast(target, SPELL_ST_CAUSE_INSANITY);
                    _events.Repeat(18s, 24s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    SummonList _summons;
    InstanceScript* _instance;
    EventMap _events;
    ObjectGuid _circleGUIDs[8];
    uint32 _bloodkeeperTimer = 0;
    uint32 _suppressorTimer = 0;
    uint32 _suppressionCheckTimer = 0;
    uint32 _eventTimer = 0;
    bool _transformed = false;
    bool _failed = false;
};

struct classic_npc_st_nightmare_suppressor : public ScriptedAI
{
    classic_npc_st_nightmare_suppressor(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        ScriptedAI::JustAppeared();
        DoCastSelf(SPELL_ST_SUMMONED_DEMON, true);

        // its target spot: the one paired with the door it came from
        _target = ClassicSTSuppressors[0].Target;
        float best = me->GetExactDist2d(ClassicSTSuppressors[0].Spawn);
        for (ClassicSTSuppressorPath const& path : ClassicSTSuppressors)
        {
            float const dist = me->GetExactDist2d(path.Spawn);
            if (dist < best)
            {
                best = dist;
                _target = path.Target;
            }
        }

        me->m_Events.AddEventAtOffset([this]() { ClassicScriptText(SAY_ST_SUPPRESSOR_SPAWN_1 + urand(0, 3), me); }, 1s);
        me->m_Events.AddEventAtOffset([this]() { MoveToShade(); }, 2s);
    }

    void MoveToShade()
    {
        if (!me->IsAlive() || me->IsInCombat())
            return;
        me->SetHomePosition(_target);
        me->GetMotionMaster()->MovePoint(1, _target);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id != 1)
            return;

        ClassicScriptText(EMOTE_ST_SUPPRESSOR_CAST, me);
        DoCastSelf(SPELL_ST_SUPPRESSION);   // channel; its target is the Shade of Hakkar (conditions)
    }

    void JustReachedHome() override
    {
        // after a fight it walks (back) to its spot by the Shade and channels again
        me->m_Events.AddEventAtOffset([this]() { MoveToShade(); }, 1s);
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        UpdateVictim();
    }

private:
    Position _target;
};

// Eternal Flame (148418-148421): put out with Hakkari Blood (lock 520, spell 12253 opens it)
struct classic_go_st_eternal_flame : public GameObjectAI
{
    classic_go_st_eternal_flame(GameObject* go) : GameObjectAI(go), _instance(go->GetInstanceScript()) { }

    bool OnGossipHello(Player* /*player*/) override
    {
        if (!_instance || _instance->GetData(CLASSIC_ST_TYPE_AVATAR) != IN_PROGRESS || me->HasFlag(GO_FLAG_NOT_SELECTABLE))
            return true;

        me->SetFlag(GO_FLAG_NOT_SELECTABLE);
        _instance->SetData(CLASSIC_ST_TYPE_ETERNAL_FLAME, _instance->GetData(CLASSIC_ST_TYPE_ETERNAL_FLAME) + 1);

        // generic_scripts 850220: the flame stays out (VMaNGOS GO_STATE_ACTIVE_ALTERNATIVE, value 2)
        me->m_Events.AddEventAtOffset([go = me]() { go->SetGoState(GO_STATE_DESTROYED); }, 2s);
        return false;
    }

private:
    InstanceScript* _instance;
};

void AddSC_classic_sunken_temple()
{
    RegisterCreatureAI(classic_npc_malfurion_stormrage);
    RegisterCreatureAI(classic_npc_st_shade_of_hakkar);
    RegisterCreatureAI(classic_npc_st_nightmare_suppressor);
    RegisterGameObjectAI(classic_go_st_eternal_flame);
    new classic_at_shade_of_eranikus();
}
