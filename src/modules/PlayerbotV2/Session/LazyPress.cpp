// See LazyPress.h.

#include "LazyPress.h"

#include "GameTime.h"
#include "Pet.h"
#include "PlayerbotAPI.h"
#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"

#include <functional>

namespace Playerbot::LazyPress {

namespace {
constexpr uint32 kTellGapMs = 3000;
TellThrottle s_tell(kTellGapMs);
}

int32 Pct(int64 value, int64 max)
{
    return max > 0 ? int32(value * 100 / max) : 100;
}

char const* SpellText(uint32 id)
{
    SpellInfo const* info = sSpellMgr->GetSpellInfo(id, DIFFICULTY_NONE);
    char const* name = info && info->SpellName ? (*info->SpellName)[sWorld->GetDefaultDbcLocale()] : nullptr;
    return name && *name ? name : "spell";
}

int AttackersWithin(Player const* p, float range)
{
    int n = 0;
    for (Unit const* attacker : p->getAttackers())
        if (attacker->IsAlive() && p->GetDistance(attacker) <= range)
            ++n;
    return n;
}

void PetAssist(API& api, Player const* p, Unit const* target)
{
    Pet* pet = p->GetPet();
    if (target && pet && pet->IsAlive() && p->IsInCombat() && pet->GetVictim() != target)
        api.pet_attack(target->GetGUID());
}

uint64 UnitKey(ObjectGuid guid)
{
    return guid.IsEmpty() ? 0 : uint64(std::hash<ObjectGuid>()(guid)) | 1;
}

After AfterRefusal(Result r)
{
    switch (r)
    {
        case Result::Ok:
        case Result::NotReady:
        case Result::Locked:
        case Result::OutOfRange:
            return After::Stop;
        default:
            return After::Block;
    }
}

bool MayTell(Player const* p)
{
    return s_tell.Allow(p->GetGUID().GetCounter(), GameTime::GetGameTimeMS());
}

} // namespace Playerbot::LazyPress
