// The live-game helpers the lazy key (LazyKey.cpp) and the lazy lock (LazyLock.cpp) share: percentages, spell names for the replies,
// the enemies on the player, the pet joining the fight, what a refused cast means for the press, and the reply throttle. The
// refused-spell list itself is Combat/LazyPress.h. World thread only.
#pragma once

#include "Combat/LazyPress.h"
#include "Define.h"
#include "ObjectGuid.h"

class Player;
class Unit;

namespace Playerbot {

class API;
enum class Result : uint8;

namespace LazyPress {

int32 Pct(int64 value, int64 max);

// The spell's name in the realm's default language, or "spell".
char const* SpellText(uint32 id);

// Living enemies attacking the player within `range` yards.
int AttackersWithin(Player const* p, float range);

// The pet attacks what the player fights (in combat only; the order costs no global cooldown).
void PetAssist(API& api, Player const* p, Unit const* target);

// A unit as a key for a target-bound block (0 for none).
uint64 UnitKey(ObjectGuid guid);

// What a cast that did not go out means for the press.
enum class After : uint8
{
    Stop,    // cooldown, global cooldown, a cast going, moving, stunned, out of range: the next press tries again
    Block,   // refused (no mana, no proc, wrong stance or weapon, immune target...): leave it out and pick again
};
After AfterRefusal(Result r);

// A reply to the player now (one every 3 seconds at most).
bool MayTell(Player const* p);

} // namespace LazyPress
} // namespace Playerbot
