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

// SelfBot Remaster: the switches, modes and settings of a session, on plain numbers.
// The bits are the panel add-on's and stay as they are: they are stored in profiles and sent over the wire.
#pragma once

#include <array>
#include <charconv>
#include <cstdint>
#include <string>
#include <string_view>

namespace SelfBot {

enum Feature : uint32_t
{
    Combat = 1u << 0, Heal = 1u << 1, Pull = 1u << 2, Move = 1u << 3, Npc = 1u << 4, LootWindow = 1u << 5, AutoAttack = 1u << 6,
    Engage = 1u << 7, Aoe = 1u << 8, Taunt = 1u << 9, Resurrect = 1u << 10, Dispel = 1u << 11, Cleanse = 1u << 12, PetControl = 1u << 13,
    AutoBuff = 1u << 14, AutoPotion = 1u << 15, AutoRecovery = 1u << 16, Targeting = 1u << 17, Facing = 1u << 18, AutoDefense = 1u << 19,
    Interrupt = 1u << 20, Cooldowns = 1u << 21, HealSelf = 1u << 22, HealGroup = 1u << 23, HealRaid = 1u << 24, ManaManagement = 1u << 25,
    Threat = 1u << 26, Aggro = 1u << 27, AoeAggro = 1u << 28, DotManagement = 1u << 29, Avoidance = 1u << 30, Trinkets = 1u << 31
};

struct FeatureName { std::string_view key; uint32_t bit; };

inline constexpr std::array<FeatureName, 32> kFeatures = {{
    { "combat", Combat }, { "heal", Heal }, { "pull", Pull }, { "move", Move }, { "npc", Npc }, { "loot", LootWindow },
    { "autoattack", AutoAttack }, { "engage", Engage }, { "aoe", Aoe }, { "taunt", Taunt }, { "resurrect", Resurrect }, { "dispel", Dispel },
    { "cleanse", Cleanse }, { "pet", PetControl }, { "autobuff", AutoBuff }, { "autopotion", AutoPotion }, { "autorecovery", AutoRecovery },
    { "targeting", Targeting }, { "facing", Facing }, { "autodefense", AutoDefense }, { "interrupt", Interrupt }, { "cooldowns", Cooldowns },
    { "healself", HealSelf }, { "healgroup", HealGroup }, { "healraid", HealRaid }, { "manamanagement", ManaManagement }, { "threat", Threat },
    { "aggro", Aggro }, { "aoeaggro", AoeAggro }, { "dotmanagement", DotManagement }, { "avoidance", Avoidance }, { "trinkets", Trinkets },
}};

// Act for the player outside the rotation: off by default, for this session only, never stored in a profile.
inline constexpr uint32_t kSessionOnly = Pull | Move | Npc | LootWindow | AutoPotion | AutoRecovery | Facing | Avoidance;
inline constexpr uint32_t kDefault = ~kSessionOnly;

constexpr uint32_t FeatureBit(std::string_view key)
{
    for (FeatureName const& f : kFeatures)
        if (f.key == key) return f.bit;
    return 0;
}

enum class Mode : uint8_t { Auto, Combat, Raid, Custom };
enum class RoleChoice : uint8_t { Auto, Tank, Healer, Dps };
enum class Steer : uint8_t { Assist, Drive };
enum class Style : uint8_t { Auto, Dots, Standard };

inline constexpr std::array<std::string_view, 4> kModeNames = { "auto", "combat", "raid", "custom" };
inline constexpr std::array<std::string_view, 4> kRoleNames = { "auto", "tank", "healer", "dps" };
inline constexpr std::array<std::string_view, 2> kSteerNames = { "assist", "drive" };
inline constexpr std::array<std::string_view, 3> kStyleNames = { "auto", "dots", "standard" };

// Index of `word` in `names`, -1 when it is not there.
template <size_t N>
constexpr int IndexOf(std::array<std::string_view, N> const& names, std::string_view word)
{
    for (size_t i = 0; i < N; ++i)
        if (names[i] == word) return int(i);
    return -1;
}

// The switches a mode stands for. Custom has none of its own.
constexpr uint32_t ModeFeatures(Mode mode)
{
    switch (mode)
    {
        case Mode::Combat: return kDefault & ~uint32_t(Resurrect);
        case Mode::Raid:   return kDefault & ~uint32_t(Resurrect | Targeting | Taunt | AoeAggro);
        default:           return kDefault;
    }
}

struct Settings
{
    uint32_t features = kDefault;
    Mode mode = Mode::Auto;
    RoleChoice role = RoleChoice::Auto;
    Steer steer = Steer::Assist;
    Style style = Style::Auto;
    bool plan = false;          // Raid Plan: heal groups and interrupts are shared out (session only)

    constexpr bool Has(uint32_t bits) const { return (features & bits) == bits; }

    // A mode keeps what the player switched on for the session.
    constexpr void SetMode(Mode m)
    {
        if (m != Mode::Custom)
            features = (features & kSessionOnly) | ModeFeatures(m);
        mode = m;
    }
    constexpr void SetFeatures(uint32_t mask) { features = mask; mode = Mode::Custom; }
    constexpr void EndSession() { features &= ~kSessionOnly; plan = false; }
};

// Can the class play the role (ChrClasses ids)?
constexpr bool RoleAllowed(uint8_t cls, RoleChoice role)
{
    switch (role)
    {
        case RoleChoice::Tank:   return cls == 1 || cls == 2 || cls == 11;
        case RoleChoice::Healer: return cls == 2 || cls == 5 || cls == 7 || cls == 11;
        default:                 return true;
    }
}

constexpr bool ValidProfileName(std::string_view name)
{
    if (name.empty() || name.size() > 24 || name == "none") return false;
    for (char c : name)
        if (!((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_' || c == '-')) return false;
    return true;
}

template <class T>
bool ParseNumber(std::string_view text, T& out)
{
    auto const [end, ec] = std::from_chars(text.data(), text.data() + text.size(), out);
    return ec == std::errc() && end == text.data() + text.size() && !text.empty();
}

// A profile: "1;<features>;<mode>;<role>;<steer>;<style>". Session-only switches are never written nor read.
inline std::string EncodeProfile(Settings const& s)
{
    std::string out = "1;" + std::to_string(s.features & ~kSessionOnly);
    for (int v : { int(s.mode), int(s.role), int(s.steer), int(s.style) })
        out += ";" + std::to_string(v);
    return out;
}

// False (and `s` untouched) for a text this version does not know.
inline bool DecodeProfile(std::string_view text, Settings& s)
{
    std::array<uint32_t, 6> v = {};
    for (size_t i = 0; i < v.size(); ++i)
    {
        size_t const cut = text.find(';');
        if ((cut == std::string_view::npos) != (i + 1 == v.size())) return false;
        if (!ParseNumber(text.substr(0, cut), v[i])) return false;
        if (cut != std::string_view::npos) text.remove_prefix(cut + 1);
    }
    if (v[0] != 1 || v[2] >= kModeNames.size() || v[3] >= kRoleNames.size() || v[4] >= kSteerNames.size() || v[5] >= kStyleNames.size())
        return false;
    s.features = (v[1] & ~kSessionOnly) | (s.features & kSessionOnly);
    s.mode = Mode(v[2]);
    s.role = RoleChoice(v[3]);
    s.steer = Steer(v[4]);
    s.style = Style(v[5]);
    return true;
}

} // namespace SelfBot
