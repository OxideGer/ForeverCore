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

#ifndef PROGRESS_TOGETHER_PREREQUISITE_PLAN_H
#define PROGRESS_TOGETHER_PREREQUISITE_PLAN_H

#include <algorithm>
#include <cstdint>
#include <functional>
#include <vector>

// Which earlier quests a member still needs before it can take a quest. No engine types: tested on its own.
namespace ProgressTogether
{
    struct QuestLinks
    {
        int32_t Previous = 0;                    // > 0: must be turned in; < 0: must be in the quest log right now
        std::vector<uint32_t> AnyOf;             // one of these must be turned in (holds a positive Previous too)
        std::vector<uint32_t> AllOfGroup;        // the other quests that count only together with this one
    };

    struct QuestFacts
    {
        std::function<QuestLinks(uint32_t)> Links;
        std::function<bool(uint32_t)> Rewarded;       // the member turned it in
        std::function<bool(uint32_t)> Running;        // the member has it, not complete yet
        std::function<bool(uint32_t)> InLog;          // the member has it in any state
        std::function<bool(uint32_t)> LeaderRewarded; // the leader turned it in: the way the group went
        std::function<bool(uint32_t)> Fits;           // class, race, profession: the member could have done it
    };

    struct PrerequisitePlan
    {
        bool Possible = true;
        std::vector<uint32_t> Finish;            // to be marked as turned in, earliest first
        std::vector<uint32_t> Start;             // to be put into the log, outermost first
    };

    namespace Detail
    {
        inline constexpr int MaxDepth = 100;     // longer than any quest chain, ends a loop in the data

        inline bool Has(std::vector<uint32_t> const& list, uint32_t id) { return std::find(list.begin(), list.end(), id) != list.end(); }

        inline bool Collect(uint32_t quest, QuestFacts const& facts, PrerequisitePlan& plan, std::vector<uint32_t>& open, int depth);

        inline bool Finish(uint32_t quest, QuestFacts const& facts, PrerequisitePlan& plan, std::vector<uint32_t>& open, int depth)
        {
            if (facts.Rewarded(quest) || Has(plan.Finish, quest))
                return true;
            if (!facts.Fits(quest) || Has(plan.Start, quest) || Has(open, quest))
                return false;
            // A quest that hangs on a running one can not be reached by starting that one: it is over once this is done.
            // Its parent may stay as it is, so only the quests before it that have to be turned in are collected.
            open.push_back(quest);
            QuestLinks const links = facts.Links(quest);
            bool const ok = links.Previous < 0 || Collect(quest, facts, plan, open, depth + 1);
            open.pop_back();
            if (ok)
                plan.Finish.push_back(quest);
            return ok;
        }

        // The quest together with those that only count as a set.
        inline bool FinishSet(uint32_t quest, QuestFacts const& facts, PrerequisitePlan& plan, std::vector<uint32_t>& open, int depth)
        {
            if (!Finish(quest, facts, plan, open, depth))
                return false;
            for (uint32_t other : facts.Links(quest).AllOfGroup)
                if (!Finish(other, facts, plan, open, depth))
                    return false;
            return true;
        }

        inline bool Collect(uint32_t quest, QuestFacts const& facts, PrerequisitePlan& plan, std::vector<uint32_t>& open, int depth)
        {
            if (depth > MaxDepth)
                return false;
            QuestLinks const links = facts.Links(quest);

            if (links.Previous > 0)
            {
                if (!FinishSet(uint32_t(links.Previous), facts, plan, open, depth))
                    return false;
            }
            else if (links.Previous < 0)
            {
                uint32_t const parent = uint32_t(-links.Previous);
                if (!facts.Running(parent) && !Has(plan.Start, parent))
                {
                    if (facts.Rewarded(parent) || facts.InLog(parent) || Has(plan.Finish, parent) || Has(open, parent) || !facts.Fits(parent))
                        return false;
                    open.push_back(parent);
                    bool const ok = Collect(parent, facts, plan, open, depth + 1);
                    open.pop_back();
                    if (!ok)
                        return false;
                    plan.Start.push_back(parent);
                }
            }

            if (links.AnyOf.empty())
                return true;

            // The core looks at the first turned-in one: when it belongs to a set, the whole set has to be done.
            for (uint32_t id : links.AnyOf)
                if (facts.Rewarded(id) || Has(plan.Finish, id))
                    return FinishSet(id, facts, plan, open, depth);

            // None yet: one the member is working on, else the one the leader did, else any that fits. A way that ends nowhere is undone.
            std::vector<uint32_t> ways = links.AnyOf;
            auto const rank = [&facts](uint32_t id) { return facts.InLog(id) ? 0 : facts.LeaderRewarded(id) ? 1 : 2; };
            std::stable_sort(ways.begin(), ways.end(), [&rank](uint32_t a, uint32_t b) { return rank(a) < rank(b); });
            for (uint32_t id : ways)
            {
                PrerequisitePlan const before = plan;
                if (FinishSet(id, facts, plan, open, depth))
                    return true;
                plan = before;
            }
            return false;
        }
    }

    inline PrerequisitePlan PlanPrerequisites(uint32_t quest, QuestFacts const& facts)
    {
        PrerequisitePlan plan;
        std::vector<uint32_t> open{ quest };
        if (!Detail::Collect(quest, facts, plan, open, 0))
        {
            plan = PrerequisitePlan();
            plan.Possible = false;
        }
        return plan;
    }
}

#endif
