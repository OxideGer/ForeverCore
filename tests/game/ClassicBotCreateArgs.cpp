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

#include "tc_catch2.h"

#include "../../src/modules/PlayerbotV2/Commands/BotCreateArgs.h"

#include <map>

using namespace Playerbot::V2::BotCreateArgs;

TEST_CASE("Bot create: the comma form is told apart from the older form", "[botcreateargs]")
{
    CHECK(IsCommaForm("Max,Mustermann,human,paladin,male"));
    CHECK_FALSE(IsCommaForm("Max human paladin 0"));
    CHECK_FALSE(IsCommaForm(""));
}

TEST_CASE("Bot create: name, surname, race, class, gender and appearance values", "[botcreateargs]")
{
    CreateParse const p = ParseCreate("Max,Mustermann,human,paladin,male,1,2,1,3,1,1,2,5");
    REQUIRE(p.error == CreateError::None);
    CHECK(p.spec.name == "Max");
    CHECK(p.spec.surname == "Mustermann");
    CHECK(p.spec.race == "human");
    CHECK(p.spec.cls == "paladin");
    CHECK(p.spec.gender == 0);
    CHECK(p.spec.customization == std::vector<uint32_t>{ 1, 2, 1, 3, 1, 1, 2, 5 });
}

TEST_CASE("Bot create: blanks, quotes, empty surname, rolled values", "[botcreateargs]")
{
    CreateParse p = ParseCreate(" \"Max\" , \"von Mustermann\" ,human , paladin, female ,1,,0,4,0,");
    REQUIRE(p.error == CreateError::None);
    CHECK(p.spec.name == "Max");
    CHECK(p.spec.surname == "von Mustermann");
    CHECK(p.spec.gender == 1);
    CHECK(p.spec.customization == std::vector<uint32_t>{ 1, 0, 0, 4 });   // trailing rolled values dropped

    p = ParseCreate("Max,,human,paladin,f");
    REQUIRE(p.error == CreateError::None);
    CHECK(p.spec.surname.empty());
    CHECK(p.spec.customization.empty());
}

TEST_CASE("Bot create: what the comma form refuses", "[botcreateargs]")
{
    CHECK(ParseCreate("Max,Mustermann,human,paladin").error == CreateError::TooFewFields);
    CHECK(ParseCreate(",Mustermann,human,paladin,male").error == CreateError::MissingName);
    CHECK(ParseCreate("Max,Mustermann,,paladin,male").error == CreateError::MissingRace);
    CHECK(ParseCreate("Max,Mustermann,human,,male").error == CreateError::MissingClass);
    CHECK(ParseCreate("Max,Mustermann,human,paladin,x").error == CreateError::BadGender);
    CHECK(ParseCreate("Max,Mustermann,human,paladin,2").error == CreateError::BadGender);
    CHECK(ParseCreate("\"Max,Mustermann,human,paladin,male").error == CreateError::BadQuotes);
    CHECK(ParseCreate("\"Max\"x,Mustermann,human,paladin,male").error == CreateError::BadQuotes);
    CHECK(ParseCreate("x\"Max\",Mustermann,human,paladin,male").error == CreateError::BadQuotes);

    CreateParse const bad = ParseCreate("Max,Mustermann,human,paladin,male,1,a,3");
    CHECK(bad.error == CreateError::BadValue);
    CHECK(bad.badField == 2);
    CHECK(ParseCreate("Max,Mustermann,human,paladin,male,256").error == CreateError::BadValue);
    CHECK(ParseCreate("Max,Mustermann,human,paladin,male,-1").error == CreateError::BadValue);
}

TEST_CASE("Bot create: the core's surname limit", "[botcreateargs]")
{
    CHECK(SurnameFitsCore("Mustermann", 10));
    CHECK(SurnameFitsCore("von Mustermann", 14));
    CHECK(SurnameFitsCore("", 0));
    CHECK_FALSE(SurnameFitsCore(std::string(49, 'a'), 49));
    CHECK_FALSE(SurnameFitsCore("Muster|cffff0000", 16));
    CHECK_FALSE(SurnameFitsCore("Muster\nmann", 11));
}

TEST_CASE("Bot rename: old and new name from the words typed", "[botcreateargs]")
{
    // Max carries the surname Mustermann, Bob has none, nobody else exists.
    std::map<std::string, std::string> const bots{ { "max", "Mustermann" }, { "bob", "" } };
    auto surnameOf = [&](std::string const& word) -> std::optional<std::string>
    {
        auto itr = bots.find(LowerAscii(word));
        if (itr == bots.end())
            return std::nullopt;
        return itr->second;
    };
    auto words = [](char const* text) { return *SplitFields(text, ' '); };

    RenameSplit r = SplitRename(words("Max Mustermann Dennis Musterknabe"), false, surnameOf);
    REQUIRE(r.ok);
    CHECK(r.oldName == "Max");
    CHECK(r.newName == "Dennis");
    CHECK(r.newSurname == "Musterknabe");

    r = SplitRename(words("max mustermann Dennis"), false, surnameOf);   // the surname typed in any case
    REQUIRE(r.ok);
    CHECK(r.newName == "Dennis");
    CHECK(r.newSurname.empty());

    r = SplitRename(words("Max Dennis Musterknabe"), false, surnameOf);  // old surname left out
    REQUIRE(r.ok);
    CHECK(r.oldName == "Max");
    CHECK(r.newName == "Dennis");
    CHECK(r.newSurname == "Musterknabe");

    r = SplitRename(words("Bob Dennis \"von Musterknabe\""), false, surnameOf);
    REQUIRE(r.ok);
    CHECK(r.oldName == "Bob");
    CHECK(r.newSurname == "von Musterknabe");

    // The selected bot: every word is the new name.
    r = SplitRename(words("Dennis Musterknabe"), true, surnameOf);
    REQUIRE(r.ok);
    CHECK(r.oldName.empty());
    CHECK(r.newName == "Dennis");
    CHECK(r.newSurname == "Musterknabe");

    CHECK_FALSE(SplitRename(words("Nobody Dennis"), false, surnameOf).ok);   // no such character
    CHECK_FALSE(SplitRename(words("Max"), false, surnameOf).ok);             // no new name
    // Two words without a selected bot: the first names the bot, the second is its new name.
    r = SplitRename(words("Max Mustermann"), false, surnameOf);
    REQUIRE(r.ok);
    CHECK(r.newName == "Mustermann");
}
