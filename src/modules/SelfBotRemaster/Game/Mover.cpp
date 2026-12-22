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

#include "Mover.h"
#include "Map.h"
#include "MotionMaster.h"
#include "MoveSpline.h"
#include "PathGenerator.h"
#include "Player.h"

namespace SelfBot::Mover
{
bool Walking(Player const* player)
{
    return !player->movespline->Finalized();
}

bool PlayerMoves(Player const* player)
{
    return !Walking(player) && (player->isMoving() || player->isTurning() || player->HasUnitMovementFlag(MOVEMENTFLAG_FALLING | MOVEMENTFLAG_FALLING_FAR));
}

bool CanWalk(Player const* player)
{
    return !player->HasUnitState(UNIT_STATE_CONTROLLED | UNIT_STATE_ROOT | UNIT_STATE_JUMPING | UNIT_STATE_CHARGING) && !player->GetVehicle()
        && !player->GetTransport() && !player->IsInWater() && !player->IsFlying() && !player->IsBeingTeleported();
}

bool StepTo(Player* player, float x, float y, float z, float length, float stopShort)
{
    PathGenerator path(player);
    if (!path.CalculatePath(x, y, z) || (path.GetPathType() & (PATHFIND_NOPATH | PATHFIND_INCOMPLETE | PATHFIND_SHORTCUT | PATHFIND_FARFROMPOLY)))
        return false;
    Movement::PointsArray const& points = path.GetPath();
    if (points.size() < 2)
        return false;

    float whole = 0.0f;
    for (size_t i = 1; i < points.size(); ++i)
        whole += (points[i] - points[i - 1]).length();
    float const straight = player->GetExactDist2d(x, y);
    if (whole > straight * 1.4f + 4.0f)
        return false;
    float const goal = std::min(length, whole - stopShort);
    if (goal < 0.5f)
        return false;

    // Along the path up to `goal`, but no further than the first real bend: the segment itself is walked in a straight line.
    G3D::Vector3 end = points[0];
    float walked = 0.0f;
    for (size_t i = 1; i < points.size() && walked < goal; ++i)
    {
        G3D::Vector3 const leg = points[i] - points[i - 1];
        float const legLength = leg.length();
        if (legLength < 0.01f)
            continue;
        G3D::Vector3 const next = points[i - 1] + leg * std::min(1.0f, (goal - walked) / legLength);
        float const reached = walked + std::min(legLength, goal - walked);
        if (i > 1 && (next - points[0]).length() < reached * 0.97f)
            break;
        end = next;
        walked = reached;
    }
    if (walked < 0.5f)
        return false;
    player->GetMotionMaster()->MovePoint(0, end.x, end.y, end.z, false);
    return true;
}

void Halt(Player* player)
{
    if (!Walking(player) || player->HasUnitState(UNIT_STATE_CONTROLLED | UNIT_STATE_CHARGING | UNIT_STATE_JUMPING)
        || player->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
        return;
    player->GetMotionMaster()->Remove(POINT_MOTION_TYPE);
    player->StopMoving();
}

bool StepOut(Player* player, Spot spot, float length)
{
    float const z = player->GetMapHeight(spot.x, spot.y, player->GetPositionZ() + 2.0f);
    if (z <= INVALID_HEIGHT || std::abs(z - player->GetPositionZ()) > 6.0f)
        return false;
    return StepTo(player, spot.x, spot.y, z, length);
}
}
