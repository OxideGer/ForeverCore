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


// Companions a player wins by an emote: the Wild Chicken of Mount Hyjal (/chicken, then /cheer with the berries), the Excitable
// Slime of the Undercity canals (/dance) and the Musical Gustjumper of Zephras Isle (/sing). Sources: the comments on the live
// quests 96601 and 97583 and the published guides to the Gustjumper; the chances are read off their "10 to 15 emotes" and
// "4 to 40 emotes".

#include "ScriptMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "Random.h"
#include "ScriptedCreature.h"
#include "SharedDefines.h"

enum ClassicCompanionPets
{
    QUEST_CLUCK_CLUCK           = 96601,
    QUEST_WRIGGLE               = 97583,

    SAY_BEFRIENDED              = 0,

    NPC_GUSTJUMPER_SINGER       = 259006,
    NPC_GUSTJUMPER_COMPANION    = 259843,
    ITEM_MUSICAL_GUSTJUMPER     = 268109
};

// A critter that turns friendly and opens its quest once a player has emoted at it often enough
struct classic_befriended_critter : public ScriptedAI
{
    classic_befriended_critter(Creature* creature, uint32 questId, uint32 emote, uint32 turnInEmote, float chance)
        : ScriptedAI(creature), _questId(questId), _emote(emote), _turnInEmote(turnInEmote), _chance(chance), _friendlyTimer(0ms) { }

    void Reset() override
    {
        _friendlyTimer = 0ms;
        me->RemoveNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        me->RestoreFaction();
    }

    void ReceiveEmote(Player* player, uint32 emote) override
    {
        if (!me->IsAlive() || me->IsInCombat() || me->HasNpcFlag(UNIT_NPC_FLAG_QUESTGIVER))
            return;

        Quest const* quest = sObjectMgr->GetQuestTemplate(_questId);
        if (!quest)
            return;

        // The emote for the turn-in always works; the first one takes some patience
        bool const hasQuest = player->GetQuestStatus(_questId) == QUEST_STATUS_COMPLETE;
        if (hasQuest && emote == _turnInEmote)
            Befriend(player);
        else if (emote == _emote && (hasQuest || player->GetQuestStatus(_questId) == QUEST_STATUS_INCOMPLETE || player->CanTakeQuest(quest, false))
            && roll_chance(_chance))
            Befriend(player);
    }

    void OnQuestReward(Player* /*player*/, Quest const* quest, LootItemType /*type*/, uint32 /*opt*/) override
    {
        if (quest->GetQuestId() == _questId)
            _friendlyTimer = 5s;
    }

    void UpdateAI(uint32 diff) override
    {
        if (_friendlyTimer > 0ms)
        {
            _friendlyTimer -= Milliseconds(diff);
            if (_friendlyTimer <= 0ms)
                Reset();
        }

        UpdateVictim();
    }

private:
    void Befriend(Player* player)
    {
        _friendlyTimer = 2min;
        me->PauseMovement(uint32(Milliseconds(_friendlyTimer).count()));
        me->SetFacingToObject(player);
        me->SetFaction(FACTION_FRIENDLY);
        me->SetNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        Talk(SAY_BEFRIENDED, player);
    }

    uint32 _questId;
    uint32 _emote;
    uint32 _turnInEmote;
    float _chance;
    Milliseconds _friendlyTimer;
};

// 265796 - Wild Chicken
struct classic_npc_wild_chicken : public classic_befriended_critter
{
    classic_npc_wild_chicken(Creature* creature)
        : classic_befriended_critter(creature, QUEST_CLUCK_CLUCK, TEXT_EMOTE_CHICKEN, TEXT_EMOTE_CHEER, 8.0f) { }
};

// 269452 - Excitable Slime
struct classic_npc_excitable_slime : public classic_befriended_critter
{
    classic_npc_excitable_slime(Creature* creature)
        : classic_befriended_critter(creature, QUEST_WRIGGLE, TEXT_EMOTE_DANCE, TEXT_EMOTE_DANCE, 5.0f) { }
};

// 654509 - Especially Delicious Berry Bush. Only its map position is known, so it takes its height from the ground.
struct classic_go_delicious_berry_bush : public GameObjectAI
{
    classic_go_delicious_berry_bush(GameObject* go) : GameObjectAI(go) { }

    void InitializeAI() override
    {
        float const ground = me->GetMap()->GetGridHeight(me->GetPhaseShift(), me->GetPositionX(), me->GetPositionY());
        if (ground > INVALID_HEIGHT)
        {
            me->Relocate(me->GetPositionX(), me->GetPositionY(), ground, me->GetOrientation());
            me->RelocateStationaryPosition(me->GetPosition());
            me->UpdateModelPosition();
        }
    }
};

Position const GustjumperLogPosition = { 2279.07f, 1368.57f, 661.365f, 5.35816f };

// 259006 - Musical Gustjumper, one of the frogs singing on the rock: the choir leaves and one frog waits on the log
struct classic_npc_gustjumper_singer : public ScriptedAI
{
    classic_npc_gustjumper_singer(Creature* creature) : ScriptedAI(creature) { }

    void ReceiveEmote(Player* /*player*/, uint32 emote) override
    {
        if (emote != TEXT_EMOTE_SING || !me->IsAlive())
            return;

        me->SummonCreature(NPC_GUSTJUMPER_COMPANION, GustjumperLogPosition, TEMPSUMMON_TIMED_DESPAWN, 1min);

        std::list<Creature*> choir;
        me->GetCreatureListWithEntryInGrid(choir, NPC_GUSTJUMPER_SINGER, 15.0f);
        for (Creature* frog : choir)
            frog->DespawnOrUnsummon(0s, 1min);
    }
};

// 259843 - Musical Gustjumper, the frog on the log
struct classic_npc_gustjumper_companion : public ScriptedAI
{
    classic_npc_gustjumper_companion(Creature* creature) : ScriptedAI(creature) { }

    void OnSpellClick(Unit* clicker, bool /*spellClickHandled*/) override
    {
        Player* player = clicker->ToPlayer();
        if (_taken || !player || !player->IsWithinDistInMap(me, INTERACTION_DISTANCE))
            return;

        // With full bags the frog stays where it is
        if (!player->AddItem(ITEM_MUSICAL_GUSTJUMPER, 1))
            return;

        _taken = true;
        me->DespawnOrUnsummon();
    }

private:
    bool _taken = false;
};

void AddSC_classic_companion_pets()
{
    RegisterCreatureAI(classic_npc_wild_chicken);
    RegisterCreatureAI(classic_npc_excitable_slime);
    RegisterGameObjectAI(classic_go_delicious_berry_bush);
    RegisterCreatureAI(classic_npc_gustjumper_singer);
    RegisterCreatureAI(classic_npc_gustjumper_companion);
}
