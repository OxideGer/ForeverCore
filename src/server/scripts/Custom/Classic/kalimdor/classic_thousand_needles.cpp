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

// Classic 1.60 port of VMaNGOS src/scripts/kalimdor/thousand_needles/thousand_needles.cpp (ScriptDev2 lineage, GPL-2)
// Quest support: 1950 (Get the Scoop), 4770 (Homeward Bound), 4904 (Free at Last), 5151 (Hypercapacitor Gizmo), 1150 (Test of Endurance)
// Ported: npc_lakota_windsong, npc_paoka_swiftmountain, npc_plucky_johnson, go_panther_cage, npc_grenka_bloodscreech,
//         event_test_of_endurance

#include "ScriptMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QuestDef.h"
#include "TemporarySummon.h"
#include "ScriptedCreature.h"
#include "ScriptedEscortAI.h"
#include "ScriptedGossip.h"
#include "classic_script_text.h"

/*######
# npc_lakota_windsong
######*/

enum LakotaWindsong
{
    SAY_LAKO_START              = 5926,
    SAY_LAKO_LOOK_OUT           = 5927,
    SAY_LAKO_HERE_COME          = 5928,
    SAY_LAKO_MORE               = 5929,
    SAY_LAKO_END                = 5930,

    QUEST_FREE_AT_LAST          = 4904,
    NPC_GRIM_BANDIT             = 10758,

    ID_AMBUSH_1                 = 0,
    ID_AMBUSH_2                 = 2,
    ID_AMBUSH_3                 = 4,

    // TODO(classic): import VMaNGOS script_waypoint (entry 10646) as waypoint_path with this id (entry * 8), node id = pointid
    PATH_ESCORT_LAKOTA          = 10646 * 8
};

Position const BanditLoc[6] =
{
    { -4905.479492f, -2062.732666f, 84.352f, 0.0f },
    { -4915.201172f, -2073.528320f, 84.733f, 0.0f },
    { -4878.883301f, -1986.947876f, 91.966f, 0.0f },
    { -4877.503906f, -1966.113403f, 91.859f, 0.0f },
    { -4767.985352f, -1873.169189f, 90.192f, 0.0f },
    { -4788.861328f, -1888.007813f, 89.888f, 0.0f }
};

struct classic_npc_lakota_windsong : public EscortAI
{
    classic_npc_lakota_windsong(Creature* creature) : EscortAI(creature) { }

    void Reset() override { }

    // VMaNGOS JustRespawned
    void JustAppeared() override
    {
        me->SetImmuneToNPC(true);
        EscortAI::JustAppeared();
    }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_FREE_AT_LAST)
            return;

        ClassicScriptText(SAY_LAKO_START, me, player);
        me->SetFaction(FACTION_ESCORTEE_H_NEUTRAL_PASSIVE);   // VMaNGOS FACTION_ESCORTEE 33, restored on respawn
        me->SetImmuneToNPC(false);

        LoadPath(PATH_ESCORT_LAKOTA);
        Start(true, player->GetGUID(), quest);
    }

    void WaypointReached(uint32 waypointId, uint32 /*pathId*/) override
    {
        switch (waypointId)
        {
            case 8:
                ClassicScriptText(SAY_LAKO_LOOK_OUT, me);
                DoSpawnBandits(ID_AMBUSH_1);
                break;
            case 14:
                ClassicScriptText(SAY_LAKO_HERE_COME, me);
                DoSpawnBandits(ID_AMBUSH_2);
                break;
            case 21:
                ClassicScriptText(SAY_LAKO_MORE, me);
                DoSpawnBandits(ID_AMBUSH_3);
                break;
            case 45:
                if (Player* player = GetPlayerForEscort())
                {
                    ClassicScriptText(SAY_LAKO_END, me);
                    player->GroupEventHappens(QUEST_FREE_AT_LAST, me);
                }
                break;
        }
    }

    void DoSpawnBandits(uint32 ambushId)
    {
        for (uint32 i = 0; i < 2; ++i)
            me->SummonCreature(NPC_GRIM_BANDIT, BanditLoc[i + ambushId], TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 20s);
    }
};

/*######
# npc_paoka_swiftmountain
######*/

enum PaokaSwiftmountain
{
    SAY_START                   = 5648,
    SAY_WYVERN                  = 5654,
    SAY_COMPLETE                = 5683,

    QUEST_HOMEWARD              = 4770,
    NPC_WYVERN                  = 4107,

    // TODO(classic): import VMaNGOS script_waypoint (entry 10427) as waypoint_path with this id (entry * 8), node id = pointid
    PATH_ESCORT_PAOKA           = 10427 * 8
};

Position const WyvernLoc[3] =
{
    { -4990.606f, -906.057f, -5.343f, 0.0f },
    { -4970.241f, -927.378f, -4.951f, 0.0f },
    { -4985.364f, -952.528f, -5.199f, 0.0f }
};

struct classic_npc_paoka_swiftmountain : public EscortAI
{
    classic_npc_paoka_swiftmountain(Creature* creature) : EscortAI(creature) { }

    void Reset() override { }

    // VMaNGOS JustRespawned
    void JustAppeared() override
    {
        me->SetImmuneToNPC(true);
        EscortAI::JustAppeared();
    }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_HOMEWARD)
            return;

        ClassicScriptText(SAY_START, me, player);
        me->SetFaction(FACTION_ESCORTEE_H_NEUTRAL_ACTIVE);
        me->SetImmuneToNPC(false);

        LoadPath(PATH_ESCORT_PAOKA);
        Start(true, player->GetGUID(), quest);
    }

    void WaypointReached(uint32 waypointId, uint32 /*pathId*/) override
    {
        switch (waypointId)
        {
            case 15:
                ClassicScriptText(SAY_WYVERN, me);
                DoSpawnWyvern();
                break;
            case 26:
                ClassicScriptText(SAY_COMPLETE, me);
                break;
            case 27:
                if (Player* player = GetPlayerForEscort())
                    player->GroupEventHappens(QUEST_HOMEWARD, me);
                break;
        }
    }

    void DoSpawnWyvern()
    {
        for (Position const& pos : WyvernLoc)
            me->SummonCreature(NPC_WYVERN, pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 20s);
    }
};

/*######
# "Plucky" Johnson
######*/

enum PluckyJohnson
{
    FACTION_PLUCKY_FRIENDLY     = 35,
    QUEST_SCOOP                 = 1950,
    SPELL_PLUCKY_HUMAN          = 9192,
    SPELL_PLUCKY_CHICKEN        = 9220,

    GOSSIP_TEXT_PLUCKY_1        = 720,
    GOSSIP_TEXT_PLUCKY_2        = 738
};

#define GOSSIP_ITEM_QUEST   "Please tell me the Phrase.."

struct classic_npc_plucky_johnson : public ScriptedAI
{
    classic_npc_plucky_johnson(Creature* creature) : ScriptedAI(creature)
    {
        _normFaction = creature->GetFaction();
        _resetTimer = 120000;
    }

    void Reset() override
    {
        _resetTimer = 120000;

        if (me->GetFaction() != _normFaction)
            me->SetFaction(_normFaction);

        if (me->HasNpcFlag(UNIT_NPC_FLAG_GOSSIP))
            me->RemoveNpcFlag(UNIT_NPC_FLAG_GOSSIP);

        me->CastSpell(me, SPELL_PLUCKY_CHICKEN, false);
    }

    void ReceiveEmote(Player* player, uint32 textEmote) override
    {
        if (player->GetQuestStatus(QUEST_SCOOP) == QUEST_STATUS_INCOMPLETE)
        {
            if (textEmote == TEXT_EMOTE_BECKON)
            {
                me->SetFaction(FACTION_PLUCKY_FRIENDLY);
                me->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);
                me->CastSpell(me, SPELL_PLUCKY_HUMAN, false);
            }
        }

        if (textEmote == TEXT_EMOTE_CHICKEN)
        {
            if (me->HasNpcFlag(UNIT_NPC_FLAG_GOSSIP))
                return;

            me->SetFaction(FACTION_PLUCKY_FRIENDLY);
            me->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);
            me->CastSpell(me, SPELL_PLUCKY_HUMAN, false);
            me->HandleEmoteCommand(EMOTE_ONESHOT_WAVE);
        }
    }

    bool OnGossipHello(Player* player) override
    {
        // Without The Scoop there is no option to offer: leave it to the core, so the quests that end here (94227) get their window. As
        // a chicken Plucky has only the quest giver flag, and a plain gossip text left nothing to turn them in (PlayDargoon,
        // Sakhwoow/WoWForever 18ef687, GPL-2.0).
        if (player->GetQuestStatus(QUEST_SCOOP) != QUEST_STATUS_INCOMPLETE)
            return false;

        ClearGossipMenuFor(player);
        AddGossipItemFor(player, GossipOptionNpc::None, GOSSIP_ITEM_QUEST, GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF);
        SendGossipMenuFor(player, GOSSIP_TEXT_PLUCKY_1, me->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, uint32 /*menuId*/, uint32 gossipListId) override
    {
        uint32 const action = player->PlayerTalkClass->GetGossipOptionAction(gossipListId);
        ClearGossipMenuFor(player);

        if (action == GOSSIP_ACTION_INFO_DEF)
        {
            SendGossipMenuFor(player, GOSSIP_TEXT_PLUCKY_2, me->GetGUID());
            player->AreaExploredOrEventHappens(QUEST_SCOOP);
        }
        return true;
    }

    void UpdateAI(uint32 diff) override
    {
        if (me->HasNpcFlag(UNIT_NPC_FLAG_GOSSIP))
        {
            if (_resetTimer < diff)
            {
                if (!me->GetVictim())
                    EnterEvadeMode();
                else
                    me->RemoveNpcFlag(UNIT_NPC_FLAG_GOSSIP);

                return;
            }
            else
                _resetTimer -= diff;
        }

        UpdateVictim();
    }

private:
    uint32 _normFaction;
    uint32 _resetTimer;
};

/*#####
# go_panther_cage (quest 5151)
######*/

enum PantherCage
{
    NPC_ENRAGED_PANTHER         = 10992,
    QUEST_HYPERCAPACITOR_GIZMO  = 5151
};

struct classic_go_panther_cage : public GameObjectAI
{
    classic_go_panther_cage(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override
    {
        if (player->GetQuestStatus(QUEST_HYPERCAPACITOR_GIZMO) == QUEST_STATUS_INCOMPLETE)
        {
            if (Creature* panther = me->FindNearestCreature(NPC_ENRAGED_PANTHER, 5.0f, true))
            {
                panther->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE);    // VMaNGOS UNIT_FLAG_SPAWNING
                panther->SetImmuneToPC(false);                        // VMaNGOS UNIT_FLAG_IMMUNE_TO_PLAYER
                panther->AI()->AttackStart(player);
            }
        }

        // Must return false for the cage to open.
        return false;
    }
};

/*#####
# npc_grenka_bloodscreech, event_test_of_endurance (quest 1150)
######*/

// Burning the Harpy Foodstuffs (GO 20447, event 747) calls Grenka: three waves of Screeching Harpies first, then she shows herself
// and attacks the hunter of the quest; she flees once at 15 %.

enum GrenkaBloodscreech
{
    NPC_GRENKA                      = 4490,
    NPC_SCREECHING_HARPY            = 4100,
    EVENT_TEST_OF_ENDURANCE         = 747
};

struct GrenkaSummonSpot
{
    uint32 Entry;
    Position Pos;
};

static GrenkaSummonSpot const GrenkaSummons[] =
{
    { NPC_SCREECHING_HARPY, { -5587.69f, -1571.45f, 11.21f, 6.14f } },   // wave 1

    { NPC_SCREECHING_HARPY, { -5587.69f, -1571.45f, 11.21f, 6.14f } },   // wave 2
    { NPC_SCREECHING_HARPY, { -5589.63f, -1575.89f, 11.75f, 6.02f } },

    { NPC_SCREECHING_HARPY, { -5587.69f, -1571.45f, 11.21f, 6.14f } },   // wave 3, with Grenka
    { NPC_GRENKA,           { -5589.63f, -1575.89f, 11.75f, 6.02f } }
};

struct classic_npc_grenka_bloodscreech : public ScriptedAI
{
    classic_npc_grenka_bloodscreech(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* /*summoner*/) override
    {
        // Hidden and out of reach until the third wave (VMaNGOS UNIT_FLAG_SPAWNING | PACIFIED | IMMUNE_TO_NPC, VISIBILITY_OFF).
        me->SetUnitFlag(UnitFlags(UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_PACIFIED));
        me->SetImmuneToNPC(true);
        me->SetVisible(false);
    }

    void Reset() override
    {
        _hasFled = false;
    }

    void SetGUID(ObjectGuid const& guid, int32 /*id*/) override
    {
        _playerGuid = guid;
    }

    void DoSummon(uint8 index)
    {
        me->SummonCreature(GrenkaSummons[index].Entry, GrenkaSummons[index].Pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 1min);
    }

    void JustSummoned(Creature* summon) override
    {
        summon->SetCanHaveLoot(false); // VMaNGOS clears their loot
        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
            if (player->IsAlive())
                summon->AI()->AttackStart(player);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_wave < 3)
        {
            if (_timer < diff)
            {
                switch (_wave)
                {
                    case 0:
                        DoSummon(0);
                        _timer = 15000;
                        break;
                    case 1:
                        DoSummon(1);
                        DoSummon(2);
                        _timer = 15000;
                        break;
                    case 2:
                        DoSummon(3);
                        me->RemoveUnitFlag(UnitFlags(UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_PACIFIED));
                        me->SetImmuneToNPC(false);
                        me->SetVisible(true);
                        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
                            if (player->IsAlive())
                                AttackStart(player);
                        break;
                }
                ++_wave;
            }
            else
                _timer -= diff;
        }

        if (!UpdateVictim())
            return;

        if (!_hasFled && me->HealthBelowPct(15))
        {
            _hasFled = true;
            me->DoFleeToGetAssistance(); // VMaNGOS DoFlee()
        }
    }

private:
    ObjectGuid _playerGuid;
    uint32 _timer = 5000;
    uint8 _wave = 0;
    bool _hasFled = false;
};

class classic_event_test_of_endurance : public EventScript
{
public:
    classic_event_test_of_endurance() : EventScript("classic_event_test_of_endurance") { }

    void OnTrigger(WorldObject* object, WorldObject* invoker, uint32 /*eventId*/) override
    {
        GameObject* foodstuffs = Object::ToGameObject(object);
        Player* player = Object::ToPlayer(invoker);
        if (!foodstuffs || !player)
            return;

        if (foodstuffs->FindNearestCreature(NPC_GRENKA, 100.0f))
            return;

        GrenkaSummonSpot const& spot = GrenkaSummons[4];
        if (Creature* grenka = foodstuffs->SummonCreature(spot.Entry, spot.Pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 1min))
            grenka->AI()->SetGUID(player->GetGUID(), 0);
    }
};

void AddSC_classic_thousand_needles()
{
    RegisterCreatureAI(classic_npc_lakota_windsong);
    RegisterCreatureAI(classic_npc_paoka_swiftmountain);
    RegisterCreatureAI(classic_npc_plucky_johnson);
    RegisterGameObjectAI(classic_go_panther_cage);
    RegisterCreatureAI(classic_npc_grenka_bloodscreech);
    new classic_event_test_of_endurance();
}
