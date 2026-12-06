// BotCreateArgs - the text of `.playerbot create Name,Surname,race,class,gender,v1,v2,...` and `.playerbot rename ...`.
// Pure: no game types. Race and class names are resolved by the command (ParseRace/ParseClass), names by the core's
// rules (BotCharacterFactory / CheckPlayerName). Tested in tests/game/ClassicBotCreateArgs.cpp.
#pragma once

#include <cctype>
#include <cstdint>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace Playerbot::V2::BotCreateArgs {

inline std::string TrimBlanks(std::string_view s)
{
    size_t a = 0, b = s.size();
    while (a < b && (s[a] == ' ' || s[a] == '\t')) ++a;
    while (b > a && (s[b - 1] == ' ' || s[b - 1] == '\t')) --b;
    return std::string(s.substr(a, b - a));
}

// Splits `text` at `separator` outside double quotes. A field wrapped in quotes keeps its blanks ("von Mustermann");
// the quotes themselves are dropped and the fields trimmed. nullopt for an unclosed quote. With `separator` = ' ' runs
// of blanks count as one separator and empty fields are dropped.
inline std::optional<std::vector<std::string>> SplitFields(std::string_view text, char separator)
{
    std::vector<std::string> out;
    std::string field;
    bool quoted = false, wasQuoted = false;
    auto flush = [&]
    {
        std::string f = wasQuoted ? field : TrimBlanks(field);
        if (separator != ' ' || wasQuoted || !f.empty())
            out.push_back(std::move(f));
        field.clear();
        wasQuoted = false;
    };
    for (char c : text)
    {
        if (c == '"')
        {
            if (!quoted)
            {
                if (wasQuoted || !TrimBlanks(field).empty())
                    return std::nullopt;     // text before the opening quote (x"Max") or a second quoted part
                field.clear();               // blanks before the opening quote do not belong to the name
            }
            quoted = !quoted;
            wasQuoted = true;
            continue;
        }
        bool const isSeparator = separator == ' ' ? (c == ' ' || c == '\t') : c == separator;
        if (isSeparator && !quoted)
        {
            flush();
            continue;
        }
        if (wasQuoted && !quoted && c != ' ' && c != '\t')
            return std::nullopt;   // text after a closing quote ("Max"x)
        if (!(wasQuoted && !quoted))
            field.push_back(c);
    }
    if (quoted)
        return std::nullopt;
    flush();
    return out;
}

inline std::string LowerAscii(std::string_view s)
{
    std::string out(s);
    for (char& c : out)
        c = char(std::tolower(static_cast<unsigned char>(c)));
    return out;
}

// 0 male, 1 female, nullopt for anything else. Accepts the forms `.playerbot create` already takes (0/1) and the words.
inline std::optional<uint8_t> ParseGender(std::string_view token)
{
    std::string const s = LowerAscii(TrimBlanks(token));
    if (s == "0" || s == "m" || s == "male")
        return uint8_t(0);
    if (s == "1" || s == "f" || s == "female")
        return uint8_t(1);
    return std::nullopt;
}

// A customization value: a plain decimal number, empty = 0 (rolled). nullopt for anything else or a number over 255.
inline std::optional<uint32_t> ParseValue(std::string_view token)
{
    std::string const s = TrimBlanks(token);
    if (s.empty())
        return 0u;
    uint32_t v = 0;
    for (char c : s)
    {
        if (c < '0' || c > '9')
            return std::nullopt;
        v = v * 10 + uint32_t(c - '0');
        if (v > 255)
            return std::nullopt;
    }
    return v;
}

struct CreateSpec
{
    std::string name;
    std::string surname;
    std::string race;
    std::string cls;
    uint8_t gender = 0;
    std::vector<uint32_t> customization;   // 1-based choice numbers in the creator's order, 0 = rolled
};

enum class CreateError
{
    None,
    BadQuotes,
    TooFewFields,     // name, surname, race, class and gender are required (the surname may be empty)
    MissingName,
    MissingRace,
    MissingClass,
    BadGender,
    BadValue,         // `badField` holds the 1-based position of the customization value
};

struct CreateParse
{
    CreateError error = CreateError::None;
    size_t badField = 0;
    CreateSpec spec;
};

// True when the argument text uses the comma form. The older `.playerbot create [name] [race] [class] [gender]` never
// carries a comma: a comma is not a valid name character.
inline bool IsCommaForm(std::string_view args)
{
    return args.find(',') != std::string_view::npos;
}

inline CreateParse ParseCreate(std::string_view args)
{
    CreateParse r;
    auto fields = SplitFields(args, ',');
    if (!fields)
    {
        r.error = CreateError::BadQuotes;
        return r;
    }
    if (fields->size() < 5)
    {
        r.error = CreateError::TooFewFields;
        return r;
    }
    std::vector<std::string> const& f = *fields;
    r.spec.name = f[0];
    r.spec.surname = f[1];
    r.spec.race = f[2];
    r.spec.cls = f[3];
    if (r.spec.name.empty())
        r.error = CreateError::MissingName;
    else if (r.spec.race.empty())
        r.error = CreateError::MissingRace;
    else if (r.spec.cls.empty())
        r.error = CreateError::MissingClass;
    if (r.error != CreateError::None)
        return r;
    auto gender = ParseGender(f[4]);
    if (!gender)
    {
        r.error = CreateError::BadGender;
        return r;
    }
    r.spec.gender = *gender;
    for (size_t i = 5; i < f.size(); ++i)
    {
        auto v = ParseValue(f[i]);
        if (!v)
        {
            r.error = CreateError::BadValue;
            r.badField = i - 4;
            return r;
        }
        r.spec.customization.push_back(*v);
    }
    // Trailing rolled values say nothing; drop them so "...,male,1,2,," equals "...,male,1,2".
    while (!r.spec.customization.empty() && r.spec.customization.back() == 0)
        r.spec.customization.pop_back();
    return r;
}

// Surname rules of the core: what character creation, the rename and the customize screen accept (up to 48 characters,
// over-length is cleared there). A command can say so instead of clearing it, and keeps out what would break the chat
// line or the name display: control characters and the chat escape '|'.
inline bool SurnameFitsCore(std::string_view surname, size_t utf8Length)
{
    if (utf8Length > 48)
        return false;
    for (char c : surname)
        if (static_cast<unsigned char>(c) < 0x20 || c == 0x7F || c == '|')
            return false;
    return true;
}

// `.playerbot rename`: the words typed (quotes keep "von Mustermann" one word). The old name is either "Name Surname" (the
// first word's character carries the second word as its surname) or "Name"; the rest is the new name, its first word the
// name and the remaining words the surname. `surname_of(word)` gives the surname of the bot named `word`, nullopt when
// there is no such bot.
struct RenameSplit
{
    bool ok = false;
    std::string oldName;          // empty: the selected target
    std::string newName;
    std::string newSurname;
};

template <class SurnameOf>
RenameSplit SplitRename(std::vector<std::string> const& words, bool useTarget, SurnameOf&& surname_of)
{
    RenameSplit r;
    size_t newStart = 0;
    if (!useTarget)
    {
        if (words.size() < 2)
            return r;
        std::optional<std::string> const surname = surname_of(words[0]);
        if (!surname)
            return r;
        newStart = 1;
        if (words.size() >= 3 && !surname->empty() && LowerAscii(*surname) == LowerAscii(words[1]))
            newStart = 2;
        r.oldName = words[0];
    }
    if (newStart >= words.size())
        return r;
    r.newName = words[newStart];
    for (size_t i = newStart + 1; i < words.size(); ++i)
    {
        if (!r.newSurname.empty())
            r.newSurname += ' ';
        r.newSurname += words[i];
    }
    r.ok = !r.newName.empty();
    return r;
}

} // namespace Playerbot::V2::BotCreateArgs
