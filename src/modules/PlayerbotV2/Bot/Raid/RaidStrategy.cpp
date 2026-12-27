// RaidStrategy.cpp - storage of the player's raid strategies and their side of the raid brain (RaidStrategy.h).

#include "RaidStrategyStore.h"
#include "RaidBrainInternal.h"
#include "../BotRegistry.h"
#include "../../Fleet/BotIdentityRegistry.h"
#include "../../Services.h"
#include "../../Api/ClassicSpec.h"
#include "../../Util/ConfigReader.h"

#include "DatabaseEnv.h"
#include "Group.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "WorldSession.h"

#include <mutex>
#include <shared_mutex>
#include <tuple>

namespace Playerbot::Raid::Strategy {

namespace {

using Key = std::tuple<uint32_t, uint32_t, uint8_t>;   // account, boss, slot

std::shared_mutex g_mtx;
std::map<Key, std::shared_ptr<Strategy const>> g_saved;
std::map<std::pair<uint32_t, uint32_t>, uint8_t> g_active;

} // namespace

void LoadFromDb()
{
    std::map<Key, Strategy> saved;
    std::map<std::pair<uint32_t, uint32_t>, uint8_t> active;
    if (auto rows = CharacterDatabase.Query("SELECT owner_account_id, boss_entry, slot, name, active FROM playerbot_v2_strategy"))
        do
        {
            Field* f = rows->Fetch();
            Key const key{ f[0].GetUInt32(), f[1].GetUInt32(), f[2].GetUInt8() };
            saved[key].name = f[3].GetString();
            if (f[4].GetUInt8())
                active[{ f[0].GetUInt32(), f[1].GetUInt32() }] = f[2].GetUInt8();
        } while (rows->NextRow());
    if (auto rows = CharacterDatabase.Query("SELECT owner_account_id, boss_entry, slot, place, x, y, z, radius FROM playerbot_v2_strategy_place"))
        do
        {
            Field* f = rows->Fetch();
            auto const it = saved.find(Key{ f[0].GetUInt32(), f[1].GetUInt32(), f[2].GetUInt8() });
            if (it == saved.end())
                continue;
            it->second.places[f[3].GetUInt8()] = Place{ f[4].GetFloat(), f[5].GetFloat(), f[6].GetFloat(),
                                                        std::clamp(f[7].GetFloat(), kMinRadius, kMaxRadius) };
        } while (rows->NextRow());
    if (auto rows = CharacterDatabase.Query("SELECT owner_account_id, boss_entry, slot, rule, enabled, phase, trigger_kind, trigger_value, who, "
                                            "raid_group, action, place FROM playerbot_v2_strategy_rule"))
        do
        {
            Field* f = rows->Fetch();
            auto const it = saved.find(Key{ f[0].GetUInt32(), f[1].GetUInt32(), f[2].GetUInt8() });
            // A number a later version wrote is not guessed at: that rule is left out.
            if (it == saved.end() || f[6].GetUInt8() >= uint8_t(Trigger::Count) || f[8].GetUInt8() >= uint8_t(Target::Count) ||
                f[10].GetUInt8() >= uint8_t(Action::Count))
                continue;
            Rule r;
            r.enabled = f[4].GetUInt8() != 0;
            r.phase = f[5].GetUInt8();
            r.trigger = Trigger(f[6].GetUInt8());
            r.value = f[7].GetUInt32();
            r.who = Target(f[8].GetUInt8());
            r.group = f[9].GetUInt8();
            r.action = Action(f[10].GetUInt8());
            r.place = f[11].GetUInt8();
            it->second.rules[f[3].GetUInt8()] = r;
        } while (rows->NextRow());

    std::unique_lock lk(g_mtx);
    g_saved.clear();
    for (auto& [key, s] : saved)
        g_saved[key] = std::make_shared<Strategy const>(std::move(s));
    g_active = std::move(active);
    TC_LOG_INFO("playerbot.v2", "[raid_strategy] {} strategies loaded, {} in use", g_saved.size(), g_active.size());
}

std::shared_ptr<Strategy const> ActiveOf(uint32_t account, uint32_t boss, uint8_t* slot)
{
    if (slot)
        *slot = 0;
    std::shared_lock lk(g_mtx);
    auto const a = g_active.find({ account, boss });
    if (a == g_active.end())
        return nullptr;
    if (slot)
        *slot = a->second;
    auto const s = g_saved.find(Key{ account, boss, a->second });
    return s == g_saved.end() ? nullptr : s->second;
}

Strategy Saved(uint32_t account, uint32_t boss, uint8_t slot)
{
    std::shared_lock lk(g_mtx);
    auto const s = g_saved.find(Key{ account, boss, slot });
    return s == g_saved.end() ? Strategy{} : *s->second;
}

std::vector<uint8_t> SavedSlots(uint32_t account, uint32_t boss)
{
    std::vector<uint8_t> out;
    std::shared_lock lk(g_mtx);
    for (uint8_t slot = 1; slot <= kSlots; ++slot)
        if (auto const s = g_saved.find(Key{ account, boss, slot }); s != g_saved.end() && !s->second->Empty())
            out.push_back(slot);
    return out;
}

void Save(uint32_t account, uint32_t boss, uint8_t slot, Strategy const& s)
{
    bool active = false;
    {
        std::unique_lock lk(g_mtx);
        g_saved[Key{ account, boss, slot }] = std::make_shared<Strategy const>(s);
        auto const a = g_active.find({ account, boss });
        active = a != g_active.end() && a->second == slot;
    }
    std::string name = s.name;
    CharacterDatabase.EscapeString(name);
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    for (char const* table : { "playerbot_v2_strategy", "playerbot_v2_strategy_place", "playerbot_v2_strategy_rule" })
        trans->PAppend("DELETE FROM {} WHERE owner_account_id = {} AND boss_entry = {} AND slot = {}", table, account, boss, uint32_t(slot));
    trans->PAppend("INSERT INTO playerbot_v2_strategy (owner_account_id, boss_entry, slot, name, active) VALUES ({}, {}, {}, '{}', {})",
                   account, boss, uint32_t(slot), name, active ? 1 : 0);
    for (auto const& [n, p] : s.places)
        trans->PAppend("INSERT INTO playerbot_v2_strategy_place (owner_account_id, boss_entry, slot, place, x, y, z, radius) "
                       "VALUES ({}, {}, {}, {}, {:.3f}, {:.3f}, {:.3f}, {:.2f})", account, boss, uint32_t(slot), uint32_t(n), p.x, p.y, p.z, p.radius);
    for (auto const& [n, r] : s.rules)
        trans->PAppend("INSERT INTO playerbot_v2_strategy_rule (owner_account_id, boss_entry, slot, rule, enabled, phase, trigger_kind, "
                       "trigger_value, who, raid_group, action, place) VALUES ({}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {})", account, boss,
                       uint32_t(slot), uint32_t(n), r.enabled ? 1 : 0, uint32_t(r.phase), uint32_t(r.trigger), r.value, uint32_t(r.who),
                       uint32_t(r.group), uint32_t(r.action), uint32_t(r.place));
    CharacterDatabase.CommitTransaction(trans);
}

void SetActive(uint32_t account, uint32_t boss, uint8_t slot)
{
    {
        std::unique_lock lk(g_mtx);
        if (slot)
            g_active[{ account, boss }] = slot;
        else
            g_active.erase({ account, boss });
    }
    // One statement: a strategy that was never saved has no row yet, Save writes it with its active flag.
    CharacterDatabase.PExecute("UPDATE playerbot_v2_strategy SET active = (slot = {}) WHERE owner_account_id = {} AND boss_entry = {}",
                               uint32_t(slot), account, boss);
}

} // namespace Playerbot::Raid::Strategy

namespace Playerbot::Raid::detail {

namespace {

constexpr uint32_t kFightGoneMs = 10000;      // the boss out of the fight this long: the next time he fights is a new pull
constexpr float kOnSpotYd = 3.0f;             // on its spot; a bot further off walks back to the spot itself
constexpr float kStrategyHealReach = 40.0f;
constexpr float kStrategySpellReach = 30.0f;
constexpr uint32_t kPlaceClearMs = 3000;    // a place that was barred is walked to again once it was clear this long
std::unordered_map<uint64_t, uint32_t> g_barredUntil;   // per bot: its place or the way there was barred until then

// On its own spot, or in the middle of the place, where a bot whose spot has no ground stands.
bool OnPlace(StrategySpot const& spot, Player const* p)
{
    return Dist2D(p->GetPositionX(), p->GetPositionY(), spot.x, spot.y) <= kOnSpotYd ||
        Dist2D(p->GetPositionX(), p->GetPositionY(), spot.cx, spot.cy) <= kOnSpotYd;
}

constexpr float kHurtTankPct = 70.0f;

struct Fight
{
    uint32_t boss = 0;
    uint32_t account = 0;
    uint8_t  slot = 0;
    std::shared_ptr<Strategy::Strategy const> strategy;     // null: the boss was pulled without one
    std::map<uint8_t, std::vector<uint64_t>> seats;         // per place: who has which seat (0 = free), so a death moves nobody else
    std::unordered_map<uint64_t, uint8_t> lastRule;         // log only
    uint32_t seenMs = 0;
    uint32_t reportMs = 0;
};
std::unordered_map<uint64_t, Fight> g_fights;               // (group, map) -> the fight; world thread only
std::unordered_map<uint64_t, uint32_t> g_strategyLog;       // per bot: when the last "cannot go" line was written

// The accounts whose strategy may count: the group leader's, then the other real players'. A raid of bots only plays account 0's.
std::vector<uint32_t> StrategyAccounts(Group* group)
{
    std::vector<uint32_t> accounts;
    auto const add = [&accounts](Player const* p)
    {
        if (!p || !p->GetSession() || Services::Lifecycle().is_bot(p->GetGUID().GetCounter()))
            return;
        uint32_t const a = p->GetSession()->GetAccountId();
        if (a && std::find(accounts.begin(), accounts.end(), a) == accounts.end())
            accounts.push_back(a);
    };
    add(ObjectAccessor::FindConnectedPlayer(group->GetLeaderGUID()));
    for (GroupReference const& ref : group->GetMembers())
        add(ref.GetSource());
    if (accounts.empty())
        accounts.push_back(0);
    return accounts;
}

uint32_t SeatOf(std::vector<uint64_t>& seats, uint64_t bot)
{
    auto it = std::find(seats.begin(), seats.end(), bot);
    if (it == seats.end())
        it = std::find(seats.begin(), seats.end(), uint64_t(0));
    if (it == seats.end())
        it = seats.insert(seats.end(), bot);
    *it = bot;
    return uint32_t(it - seats.begin());
}

} // namespace

void LoadStrategy(Plan& plan, Group* group, uint32_t now, std::ostringstream& dump)
{
    if (!Services::Config().raid_strategies_enabled())
    {
        g_fights.clear();
        return;
    }
    std::erase_if(g_fights, [now](auto const& f) { return now - f.second.seenMs > kFightGoneMs; });

    uint64_t const key = (plan.groupLow << 16) ^ uint64_t(plan.mapId);
    auto const bossIn = [&plan](uint32_t entry) -> Unit*
    {
        for (Unit* enemy : plan.enemies)
            if (enemy->GetEntry() == entry)
                return enemy;
        return nullptr;
    };
    auto it = g_fights.find(key);
    Unit* boss = it == g_fights.end() ? nullptr : bossIn(it->second.boss);
    if (it == g_fights.end())
    {
        // The strategy is taken when the boss joins the fight, and with it the fact that there is none: a change counts from the next pull.
        for (uint32_t entry : plan.rules->bosses)
        {
            boss = bossIn(entry);
            if (!boss)
                continue;
            Fight fight;
            fight.boss = entry;
            fight.seenMs = now;
            for (uint32_t account : StrategyAccounts(group))
                if (auto s = Strategy::ActiveOf(account, entry, &fight.slot); s && !s->Empty())
                {
                    fight.strategy = std::move(s);
                    fight.account = account;
                    break;
                }
            if (fight.strategy)
                TC_LOG_INFO("playerbot.v2.raid", "[raid_strategy] {}: the raid plays strategy {} of account {} ({} places, {} rules)",
                    boss->GetName(), fight.slot, fight.account, fight.strategy->places.size(), fight.strategy->rules.size());
            it = g_fights.emplace(key, std::move(fight)).first;
            break;
        }
    }
    if (it == g_fights.end() || !boss)
        return;
    Fight& fight = it->second;
    fight.seenMs = now;
    if (!fight.strategy)
        return;

    Strategy::Strategy const& s = *fight.strategy;
    float const health = boss->GetHealthPct();
    plan.strategyBoss = boss;
    std::map<uint8_t, std::pair<uint32_t, uint32_t>> report;     // place -> bots sent there, bots on their spot
    for (Member const& m : plan.members)
    {
        if (!m.bot)
            continue;
        uint64_t const low = m.p->GetGUID().GetCounter();
        Strategy::Raider const raider{ m.tank, m.p == plan.mainTank, m.healer, m.ranged, uint8_t(m.p->GetSubGroup() + 1) };
        uint8_t const number = Strategy::RuleFor(s, fight.boss, health, raider);
        Strategy::Rule const* rule = number ? &s.rules.at(number) : nullptr;
        for (auto& [place, seats] : fight.seats)
            if (!rule || place != rule->place)
                std::replace(seats.begin(), seats.end(), low, uint64_t(0));
        if (uint8_t& last = fight.lastRule[low]; last != number)
        {
            TC_LOG_INFO("playerbot.v2.raid", "[raid_strategy] {} at {:.0f}%: {} -> {}", boss->GetName(), health, m.p->GetName(),
                rule ? "rule " + std::to_string(number) + " (" + Strategy::DescribeRule(*rule) + ")" : std::string("no rule, the built-in places"));
            last = number;
        }
        if (!rule)
            continue;
        Strategy::Place const& place = s.places.at(rule->place);
        float dx = 0.0f, dy = 0.0f;
        Strategy::SeatOffset(SeatOf(fight.seats[rule->place], low), place.radius, dx, dy);
        StrategySpot const spot{ rule->place, place.x + dx, place.y + dy, place.x, place.y, place.z };
        plan.strategySpots[low] = spot;
        auto& [sent, there] = report[rule->place];
        ++sent;
        there += OnPlace(spot, m.p) ? 1u : 0u;
    }
    std::string places;
    for (auto const& [place, n] : report)
        places += (places.empty() ? "" : ", ") + std::string("place ") + std::to_string(place) + " " + std::to_string(n.second) + "/" + std::to_string(n.first);
    if (!places.empty())
    {
        dump << "  strategy " << uint32_t(fight.slot) << ": " << places << "\n";
        if (now - fight.reportMs >= 5000u)
        {
            fight.reportMs = now;
            TC_LOG_INFO("playerbot.v2.raid", "[raid_strategy] {} at {:.0f}%, on their spot: {}", boss->GetName(), health, places);
        }
    }
}

bool StrategyMove(Plan const& plan, Member const& self, uint32_t now, std::vector<Circle> const& circles, RaidOrder& out)
{
    auto const it = plan.strategySpots.find(self.p->GetGUID().GetCounter());
    if (it == plan.strategySpots.end())
        return false;
    StrategySpot const& spot = it->second;
    Player* bot = self.p;
    Unit* victim = bot->GetVictim();
    // A tank fetches its enemy first and stands on its place once the enemy is on it.
    if (self.tank && victim && victim->GetVictim() != bot)
        return false;

    out.post_enemy = plan.strategyBoss->GetGUID();
    out.player_place = true;
    // The place is the player's word: a melee bot whose target it cannot reach from there waits instead of running after it.
    if (!self.tank && !self.healer && !self.ranged && victim &&
        Dist2D(spot.x, spot.y, victim->GetPositionX(), victim->GetPositionY()) > bot->GetMeleeRange(victim))
        out.hold_melee = true;

    float const off = Dist2D(bot->GetPositionX(), bot->GetPositionY(), spot.x, spot.y);
    if (off <= kOnSpotYd)
    {
        out.at_post = true;
        return true;
    }
    // Barred (danger on the place or the way, no ground): the built-in rules move the bot until the place has been clear for a while. Held where
    // it stood instead, ten raiders stood idle through Onyxia's air phase, off the built-in posts (onyxia_full 2026-12-27).
    uint32_t& barredUntil = g_barredUntil[bot->GetGUID().GetCounter()];
    auto const barred = [&](char const* why)
    {
        barredUntil = now + kPlaceClearMs;
        out.post_enemy = ObjectGuid::Empty;
        out.player_place = false;
        out.hold_melee = false;
        uint32_t& at = g_strategyLog[bot->GetGUID().GetCounter()];
        if (now - at >= 10000u)
        {
            at = now;
            TC_LOG_INFO("playerbot.v2.raid", "[raid_strategy] {} waits {:.0f} y from place {} ({:.0f},{:.0f}): {}", bot->GetName(), off, spot.place,
                spot.x, spot.y, why);
        }
        return false;
    };
    // Not into something deadly.
    if (!circles.empty() && InsideAny(circles, spot.x, spot.y, 1.0f))
        return barred("a hazard lies on it");
    for (Unit* enemy : plan.enemies)
        if (enemy->IsAlive() && !Airborne(enemy) && InAnyLiveCone(*plan.rules, plan, self, enemy, spot.x, spot.y))
            return barred("it lies in a frontal or tail attack");

    if (int32_t(barredUntil - now) > 0 && barredUntil - now <= kPlaceClearMs)
    {
        out.post_enemy = ObjectGuid::Empty;
        out.player_place = false;
        out.hold_melee = false;
        return false;
    }

    Strategy::WalkQuestion q;
    q.yardsOff = off;
    q.healer = self.healer;
    if (self.healer)
        for (Member const& m : plan.members)
            q.hurtTankInReach = q.hurtTankInReach || (m.tank && m.p->GetHealthPct() < kHurtTankPct &&
                bot->IsWithinDistInMap(m.p, kStrategyHealReach) && bot->IsWithinLOSInMap(m.p));
    else if (self.ranged && !self.tank && victim)
        q.targetInReach = victim->IsAlive() && bot->IsWithinDistInMap(victim, kStrategySpellReach) && bot->IsWithinLOSInMap(victim);
    if (!Strategy::WalksNow(q))
    {
        out.at_post = true;
        return true;
    }

    // Nor through a hazard, a frontal or a tail attack on the way: round it, or not at all while there is no way round. The bot fights on
    // meanwhile. Checked against the place alone, the bots walked in and the steps out of danger walked them back, twice a second.
    float z = 0.0f;
    std::vector<Unit*> cones;
    for (Unit* enemy : plan.enemies)
        if (enemy->IsAlive() && !Airborne(enemy) && std::any_of(plan.rules->avoidFrontal.begin(), plan.rules->avoidFrontal.end(),
                [&](AvoidFrontal const& rule) { return rule.enemy == enemy->GetEntry(); }))
            cones.push_back(enemy);
    auto const danger = [&](float x, float y)
    {
        // The bare circle, no margin: a bot just outside the rim would count as standing in it, and the walk in as its way out.
        return InsideAny(circles, x, y, 0.0f) ||
            std::any_of(cones.begin(), cones.end(), [&](Unit* enemy) { return InAnyLiveCone(*plan.rules, plan, self, enemy, x, y); });
    };
    float const bx = bot->GetPositionX(), by = bot->GetPositionY();
    if (!Strategy::WayClear(bx, by, spot.x, spot.y, danger))
    {
        auto const ways = Strategy::WaysRound(bx, by, spot.x, spot.y, danger);
        for (size_t i = 0; i < ways.size() && i < 3; ++i)
            if (Usable(bot, ways[i].first, ways[i].second, spot.z, z, /*urgent*/ false, /*hazard*/ false, /*fixedPlace*/ true))
                return SetMove(out, ways[i].first, ways[i].second, z, "strategy way round");
        return barred("the way there is dangerous");
    }

    // Its own spot, or the middle of the place when there is no ground at the spot.
    if (Usable(bot, spot.x, spot.y, spot.z, z, /*urgent*/ false, /*hazard*/ false, /*fixedPlace*/ true))
        return SetMove(out, spot.x, spot.y, z, "strategy place");
    if (Dist2D(bot->GetPositionX(), bot->GetPositionY(), spot.cx, spot.cy) > kOnSpotYd &&
        Usable(bot, spot.cx, spot.cy, spot.z, z, /*urgent*/ false, /*hazard*/ false, /*fixedPlace*/ true))
        return SetMove(out, spot.cx, spot.cy, z, "strategy place");
    if (OnPlace(spot, bot))
    {
        out.at_post = true;
        return true;
    }
    return barred(UsableWhyName(g_usableWhy));
}

void StrategyTargets(Plan const& plan, std::unordered_map<uint64_t, RaidOrder>& orders)
{
    for (Member const& m : plan.members)
    {
        uint64_t const key = m.p->GetGUID().GetCounter();
        auto const it = plan.strategySpots.find(key);
        auto const order = orders.find(key);
        if (it == plan.strategySpots.end() || order == orders.end() || (!m.ranged && !m.healer) || m.tank)
            continue;
        StrategySpot const& spot = it->second;
        if (!OnPlace(spot, m.p))
            continue;
        RaidOrder& o = order->second;
        // The distances the attack order walks up to (PlayerbotAPI attack: edge to edge), so it has nothing left to walk.
        uint32_t const spec = ::Playerbot::Classic::EffectiveSpecId(m.p);
        float const reach = spec == 258 ? 16.0f : spec == 262 ? 13.0f : 25.0f;   // Shadow, Elemental: their rotation reaches 20 y
        auto const forbidden = [&o](ObjectGuid const& guid)
        {
            return std::find(o.forbidden_targets.begin(), o.forbidden_targets.end(), guid) != o.forbidden_targets.end();
        };
        Unit* best = nullptr;
        for (Unit* enemy : plan.enemies)
        {
            if (!enemy->IsAlive())
                continue;
            if (Dist2D(spot.x, spot.y, enemy->GetPositionX(), enemy->GetPositionY()) > reach + enemy->GetCombatReach() + m.p->GetCombatReach())
                o.forbidden_targets.push_back(enemy->GetGUID());
            else if (!forbidden(enemy->GetGUID()) && enemy->IsInCombat() && (!best || enemy->GetHealthPct() < best->GetHealthPct()))
                best = enemy;
        }
        if (!o.fallback_target.IsEmpty() && forbidden(o.fallback_target))
            o.fallback_target = best ? best->GetGUID() : ObjectGuid::Empty;
    }
}

} // namespace Playerbot::Raid::detail
