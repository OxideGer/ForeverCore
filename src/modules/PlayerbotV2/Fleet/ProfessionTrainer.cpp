#include "ProfessionTrainer.h"

#include "../Bot/BotRegistry.h"
#include "../Bot/ProfessionTraining.h"
#include "../Services.h"

#include "ConditionMgr.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SharedDefines.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Trainer.h"
#include "WorldSession.h"

#include <algorithm>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace Playerbot::V2::ProfessionTrainer {
namespace {

namespace pt = ::Playerbot::V2::ProfessionTraining;

constexpr std::uint32_t kSlices = 10;         // a bot is looked at once in this many ticks
constexpr std::uint32_t kTeachPerTick = 10;   // bots taught in one tick: the first pass after a start is spread out

struct Lesson { std::uint32_t trainer = 0; Trainer::Spell spell; };

// Blacksmithing, Leatherworking and Engineering specialisations: a choice for life made in a quest, never taken for the bot.
bool IsSpecialisation(std::uint32_t spell)
{
    switch (spell)
    {
        case 9787: case 9788: case 17039: case 17040: case 17041:
        case 10656: case 10658: case 10660:
        case 20219: case 20222:
            return true;
        default:
            return false;
    }
}

// A profession rank, or a spell that teaches one: ranks are given by DueRank, not by the list.
bool RaisesSkill(SpellInfo const* si)
{
    for (SpellEffectInfo const& eff : si->GetEffects())
    {
        if (eff.Effect == SPELL_EFFECT_SKILL)
            return true;
        if (eff.Effect == SPELL_EFFECT_LEARN_SPELL && eff.TriggerSpell)
            if (SpellInfo const* taught = sSpellMgr->GetSpellInfo(eff.TriggerSpell, DIFFICULTY_NONE))
                for (SpellEffectInfo const& t : taught->GetEffects())
                    if (t.Effect == SPELL_EFFECT_SKILL)
                        return true;
    }
    return false;
}

// skill line -> what the profession trainers standing in Kalimdor and the Eastern Kingdoms teach. The trainer tables also hold the
// lists of trainers of later expansions, which stand nowhere here: those are left out by asking for a spawn.
std::unordered_map<std::uint32_t, std::vector<Lesson>> const& Lessons()
{
    static std::unordered_map<std::uint32_t, std::vector<Lesson>> const index = []
    {
        std::unordered_map<std::uint32_t, std::vector<Lesson>> out;
        std::unordered_set<std::uint32_t> standing;
        if (QueryResult r = WorldDatabase.Query("SELECT DISTINCT ct.TrainerID FROM creature_trainer ct JOIN creature c ON c.id = ct.CreatureID "
                "WHERE c.map IN (0, 1)"))
            do standing.insert(r->Fetch()[0].GetUInt32());
            while (r->NextRow());
        std::unordered_set<std::uint32_t> seen;
        for (auto const& [id, trainer] : sObjectMgr->GetTrainers())
        {
            if (trainer.GetType() != Trainer::Type::Tradeskill || !standing.count(id))
                continue;
            for (Trainer::Spell const& s : trainer.GetSpells())
            {
                SpellInfo const* si = sSpellMgr->GetSpellInfo(s.SpellId, DIFFICULTY_NONE);
                std::uint32_t const line = pt::MainLine(s.ReqSkillLine);
                if (!si || !pt::Find(line) || IsSpecialisation(s.SpellId) || RaisesSkill(si))
                    continue;
                out[line].push_back({ id, s });   // once per trainer: each can ask for another level or condition
                seen.insert(s.SpellId);
            }
        }
        TC_LOG_INFO("playerbot.v2", "[profession] {} trainers stand in the world, {} recipes in {} professions", standing.size(), seen.size(), out.size());
        return out;
    }();
    return index;
}

// The bot has the spell, or everything it teaches.
bool Knows(Player const* bot, SpellInfo const* si)
{
    if (bot->HasSpell(si->Id))
        return true;
    bool teaches = false;
    for (SpellEffectInfo const& eff : si->GetEffects())
        if (eff.Effect == SPELL_EFFECT_LEARN_SPELL && eff.TriggerSpell)
        {
            teaches = true;
            if (!bot->HasSpell(eff.TriggerSpell))
                return false;
        }
    return teaches;
}

bool MayLearn(Player* bot, pt::Profession const& p, Lesson const& l)
{
    if (bot->GetLevel() < l.spell.ReqLevel || bot->GetBaseSkillValue(p.skill) < l.spell.ReqSkillRank)
        return false;
    for (std::uint32_t const need : l.spell.ReqAbility)
    {
        if (!need || bot->HasSpell(need))
            continue;
        // a rank asked for by its spell: bots set up at a level have the rank's cap without its spell
        std::uint32_t const rank = pt::RankOf(p, need);
        if (!rank || bot->GetPureMaxSkillValue(p.skill) < rank * pt::kRankPoints)
            return false;
    }
    return bot->IsSpellFitByClassAndRace(l.spell.SpellId)
        && sConditionMgr->IsObjectMeetingTrainerSpellConditions(l.trainer, l.spell.SpellId, bot);
}

// What a pass depends on: level, and value and cap of every profession.
std::uint64_t Signature(Player const* bot)
{
    std::uint64_t h = 1469598103934665603ull ^ bot->GetLevel();
    for (pt::Profession const& p : pt::kProfessions)
        h = (h ^ (std::uint64_t(bot->GetPureSkillValue(p.skill)) << 16 | bot->GetPureMaxSkillValue(p.skill))) * 1099511628211ull;
    return h;
}

std::unordered_map<std::uint64_t, std::uint64_t> g_seen;   // bot -> the signature it was last taught at
std::uint32_t g_slice = 0;

} // namespace

bool Enabled()
{
    return sConfigMgr->GetBoolDefault("Playerbot.Professions.AutoLearn", false, true);
}

std::unordered_map<std::uint32_t, std::uint32_t> TaughtSpells()
{
    std::unordered_map<std::uint32_t, std::uint32_t> out;
    auto const add = [&out](std::uint32_t spell, std::uint32_t rank)
    {
        auto const [it, fresh] = out.try_emplace(spell, rank);
        if (!fresh)
            it->second = std::min(it->second, rank);
    };
    for (auto const& [skill, lessons] : Lessons())
        for (Lesson const& l : lessons)
        {
            add(l.spell.SpellId, l.spell.ReqSkillRank);
            if (SpellInfo const* si = sSpellMgr->GetSpellInfo(l.spell.SpellId, DIFFICULTY_NONE))
                for (SpellEffectInfo const& eff : si->GetEffects())
                    if (eff.Effect == SPELL_EFFECT_LEARN_SPELL && eff.TriggerSpell)
                        add(eff.TriggerSpell, l.spell.ReqSkillRank);
        }
    for (pt::Bandage const& b : pt::kBandages)
        add(b.spell, b.skill);
    return out;
}

std::uint32_t Teach(Player* bot)
{
    if (!bot || !bot->IsInWorld())
        return 0;
    std::uint32_t learned = 0;
    for (pt::Profession const& p : pt::kProfessions)
    {
        if (!bot->GetPureMaxSkillValue(p.skill))
            continue;
        if (std::uint32_t const rank = pt::DueRank(bot->GetPureSkillValue(p.skill), bot->GetPureMaxSkillValue(p.skill), bot->GetLevel()))
        {
            std::uint16_t const cap = std::uint16_t(rank * pt::kRankPoints);
            std::uint32_t const spell = p.ranks[rank - 1];
            if (sSpellMgr->GetSpellInfo(spell, DIFFICULTY_NONE) && !bot->HasSpell(spell))
                bot->LearnSpell(spell, false);
            // the rank's spell raises the cap itself; where it does not (known already, other data), the cap is set
            if (bot->GetPureMaxSkillValue(p.skill) < cap)
                bot->SetSkill(p.skill, std::uint16_t(rank), bot->GetPureSkillValue(p.skill), cap);
            ++learned;
            TC_LOG_INFO("playerbot.v2", "[profession] {} (level {}) takes rank {} of skill {}: {}/{}", bot->GetName(), bot->GetLevel(), rank,
                        p.skill, bot->GetPureSkillValue(p.skill), bot->GetPureMaxSkillValue(p.skill));
        }
        std::uint32_t recipes = 0;
        if (p.skill == 129)
            for (pt::Bandage const& b : pt::kBandages)
                if (bot->GetPureSkillValue(p.skill) >= b.skill && !bot->HasSpell(b.spell) && sSpellMgr->GetSpellInfo(b.spell, DIFFICULTY_NONE))
                {
                    bot->LearnSpell(b.spell, false);
                    recipes += bot->HasSpell(b.spell) ? 1 : 0;
                }
        auto const it = Lessons().find(p.skill);
        if (it == Lessons().end())
            continue;
        for (Lesson const& l : it->second)
        {
            SpellInfo const* si = sSpellMgr->GetSpellInfo(l.spell.SpellId, DIFFICULTY_NONE);
            if (!si || Knows(bot, si) || !MayLearn(bot, p, l))
                continue;
            if (l.spell.IsCastable())
                bot->CastSpell(bot, l.spell.SpellId, true);
            else
                bot->LearnSpell(l.spell.SpellId, false);
            if (Knows(bot, si))
                ++recipes;
        }
        if (recipes)
            TC_LOG_INFO("playerbot.v2", "[profession] {} learns {} recipes of skill {} at {}", bot->GetName(), recipes, p.skill,
                        bot->GetPureSkillValue(p.skill));
        learned += recipes;
    }
    return learned;
}

void Tick()
{
    if (!Enabled())
        return;
    g_slice = (g_slice + 1) % kSlices;
    std::vector<std::uint64_t> due;
    Services::Registry().for_each([&](BotId id, BotRegistryEntry const&)
    {
        if (std::uint64_t(id) % kSlices == g_slice)
            due.push_back(std::uint64_t(id));
    });
    std::uint32_t taught = 0;
    for (std::uint64_t const id : due)
    {
        Player* bot = ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(id));
        if (!bot || !bot->IsInWorld() || !bot->IsAlive() || !bot->GetSession() || !bot->GetSession()->IsBot())
            continue;
        std::uint64_t const now = Signature(bot);
        if (auto const it = g_seen.find(id); it != g_seen.end() && it->second == now)
            continue;
        Teach(bot);
        g_seen[id] = Signature(bot);
        if (++taught >= kTeachPerTick)
            break;
    }
}

} // namespace Playerbot::V2::ProfessionTrainer
