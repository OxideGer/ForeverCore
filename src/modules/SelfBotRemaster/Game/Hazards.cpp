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

#include "Hazards.h"
#include "AreaTrigger.h"
#include "AreaTriggerTemplate.h"
#include "CellImpl.h"
#include "Creature.h"
#include "DynamicObject.h"
#include "GameObject.h"
#include "GridNotifiersImpl.h"
#include "Player.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

namespace SelfBot
{
namespace
{
    // Script clouds state their search radius, not the visible one (Grobbulus): a wider circle would fill the room.
    constexpr float kTriggerZoneMax = 20.0f;
    // A circle on another floor is no danger.
    constexpr float kLevelHeight = 8.0f;

    SpellInfo const* InfoOf(uint32 spellId) { return spellId ? sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE) : nullptr; }

    // Does it damage whoever stands in it: directly, by a periodic aura, or by a spell such an aura triggers?
    bool Hurts(SpellInfo const* info, int depth = 0)
    {
        if (!info)
            return false;
        for (SpellEffectInfo const& effect : info->GetEffects())
        {
            if (effect.IsEffect(SPELL_EFFECT_SCHOOL_DAMAGE) || effect.IsEffect(SPELL_EFFECT_HEALTH_LEECH) || effect.IsEffect(SPELL_EFFECT_ENVIRONMENTAL_DAMAGE))
                return true;
            if (!effect.IsAura() && !effect.IsAreaAuraEffect())
                continue;
            switch (effect.ApplyAuraName)
            {
                case SPELL_AURA_PERIODIC_DAMAGE:
                case SPELL_AURA_PERIODIC_DAMAGE_PERCENT:
                case SPELL_AURA_PERIODIC_LEECH:
                    return true;
                case SPELL_AURA_PERIODIC_TRIGGER_SPELL:
                case SPELL_AURA_PERIODIC_TRIGGER_SPELL_WITH_VALUE:
                    if (depth < 2 && Hurts(InfoOf(effect.TriggerSpell), depth + 1))
                        return true;
                    break;
                default:
                    break;
            }
        }
        return false;
    }

    float RadiusOf(SpellInfo const* info, WorldObject const* caster)
    {
        float radius = 0.0f;
        if (info)
            for (SpellEffectInfo const& effect : info->GetEffects())
                for (SpellTargetIndex index : { SpellTargetIndex::TargetA, SpellTargetIndex::TargetB })
                    if (effect.IsEffect() && effect.HasRadius(index))
                        radius = std::max(radius, effect.CalcRadius(caster, index).Max);
        return radius;
    }

    // A positive spell or a friendly caster is never a danger; without a caster (a fire on the ground) the spell decides.
    bool Hostile(SpellInfo const* info, Unit const* caster, Player const* player)
    {
        return info && !info->IsPositive() && !(caster && caster->IsFriendlyTo(player));
    }

    float RadiusOf(AreaTrigger const* trigger, Player const* player)
    {
        SpellInfo const* info = InfoOf(trigger->GetSpellId());
        if (!Hostile(info, trigger->GetCaster(), player))
            return 0.0f;
        bool hurts = Hurts(info);
        if (!hurts)
        {
            // The trigger's own actions; one without any is scripted, and hostile is all that is known about it.
            AreaTriggerTemplate const* data = trigger->GetTemplate();
            hurts = !data || data->Actions.empty();
            if (!hurts)
                for (AreaTriggerAction const& action : data->Actions)
                    if ((action.ActionType == AREATRIGGER_ACTION_CAST || action.ActionType == AREATRIGGER_ACTION_ADDAURA)
                        && (action.TargetType == AREATRIGGER_ACTION_USER_ANY || action.TargetType == AREATRIGGER_ACTION_USER_ENEMY)
                        && Hurts(InfoOf(action.Param)))
                        hurts = true;
        }
        return hurts ? trigger->GetMaxSearchRadius() : 0.0f;
    }

    // An invisible creature with a damage aura (void zone, poison cloud). A mob with such an aura is fought, not avoided.
    float RadiusOf(Creature const* creature, Player const* player)
    {
        if (!creature->IsAlive() || (!creature->IsTrigger() && !creature->IsUninteractible()) || creature->IsFriendlyTo(player))
            return 0.0f;
        float radius = 0.0f;
        for (auto const& [spellId, application] : creature->GetAppliedAuras())
        {
            Aura const* aura = application ? application->GetBase() : nullptr;
            if (!aura || aura->GetCasterGUID() != creature->GetGUID())
                continue;
            for (SpellEffectInfo const& effect : aura->GetSpellInfo()->GetEffects())
            {
                if (effect.IsEffect(SPELL_EFFECT_APPLY_AREA_AURA_ENEMY) && Hurts(aura->GetSpellInfo()))
                    radius = std::max(radius, RadiusOf(aura->GetSpellInfo(), creature));
                else if (effect.IsAura(SPELL_AURA_PERIODIC_TRIGGER_SPELL) || effect.IsAura(SPELL_AURA_PERIODIC_TRIGGER_SPELL_WITH_VALUE))
                    if (SpellInfo const* triggered = InfoOf(effect.TriggerSpell); triggered && !triggered->IsPositive() && Hurts(triggered))
                        radius = std::max(radius, RadiusOf(triggered, creature));
            }
        }
        return std::min(radius, kTriggerZoneMax);
    }

    float RadiusOf(GameObject const* object, Player const* player)
    {
        GameObjectTemplate const* data = object->GetGOInfo();
        if (!data || data->type != GAMEOBJECT_TYPE_TRAP || !object->isSpawned())
            return 0.0f;
        SpellInfo const* info = InfoOf(data->trap.spell);
        if (!Hostile(info, object->GetOwner(), player) || !Hurts(info))
            return 0.0f;
        return std::max(float(data->trap.radius), RadiusOf(info, object));
    }
}

std::vector<Circle> HazardsNear(Player const* player, float range)
{
    std::vector<WorldObject*> found;
    Trinity::AllWorldObjectsInRange check(player, range);
    Trinity::WorldObjectListSearcher<Trinity::AllWorldObjectsInRange> searcher(player, found, check,
        GRID_MAP_TYPE_MASK_DYNAMICOBJECT | GRID_MAP_TYPE_MASK_AREATRIGGER | GRID_MAP_TYPE_MASK_CREATURE | GRID_MAP_TYPE_MASK_GAMEOBJECT);
    Cell::VisitAllObjects(player, searcher, range);

    std::vector<Circle> zones;
    for (WorldObject const* object : found)
    {
        if (!object || std::abs(object->GetPositionZ() - player->GetPositionZ()) > kLevelHeight)
            continue;
        float radius = 0.0f;
        if (DynamicObject const* dynamic = object->ToDynObject())
            radius = Hostile(dynamic->GetSpellInfo(), dynamic->GetCaster(), player) && Hurts(dynamic->GetSpellInfo()) ? dynamic->GetRadius() : 0.0f;
        else if (AreaTrigger const* trigger = object->ToAreaTrigger())
            radius = RadiusOf(trigger, player);
        else if (Creature const* creature = object->ToCreature())
            radius = RadiusOf(creature, player);
        else if (GameObject const* gameObject = object->ToGameObject())
            radius = RadiusOf(gameObject, player);
        if (radius > 0.0f)
            zones.push_back({ object->GetPositionX(), object->GetPositionY(), radius });
    }
    return zones;
}
}
