// SPDX-License-Identifier: GPL-2.0-or-later
// BotWardrobe - see BotWardrobe.h.

#include "BotWardrobe.h"

#include "AddonRemoteAccess.h"
#include "Api/BotItemScorer.h"
#include "Api/RemoteInventoryRules.h"
#include "Bot/Gear/BotGearGenerator.h"
#include "Bot/WardrobeRules.h"
#include "Fleet/BotAccountMgr.h"
#include "Services.h"
#include "Util/ConfigReader.h"

#include "CharacterCache.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "TransmogMgr.h"
#include "TransmogrificationPackets.h"
#include "Util.h"
#include "WorldSession.h"

#include <fmt/format.h>

#include <algorithm>
#include <map>
#include <unordered_map>

namespace Playerbot::V2::BotWardrobe {
namespace {

namespace RI = ::Playerbot::V2::RemoteInventory;
namespace wr = ::Playerbot::V2::Wardrobe;

constexpr uint32 kPageSize = 30;
constexpr uint32 kMaxFound = 600;   // pages end here: a longer name finds the rest

using Looks = std::map<uint8, uint32>;           // slot -> item entry
std::unordered_map<uint64, Looks> g_looks;       // bot -> its look
bool g_loaded = false;

RI::TokenLedger g_tokens(64);
RI::RateGate    g_req_gate(6, 1000);
RI::RateGate    g_act_gate(4, 1000);

bool On()
{
    return Services::Initialized() && Services::Config().remote_enable() && Services::Config().remote_wardrobe_enable();
}

// A player's own character (it lives on an account that is not one of the bot pool): its outfits are the player's.
bool OwnCharacter(ObjectGuid guid)
{
    return !Services::Accounts().is_pool_account(sCharacterCache->GetCharacterAccountIdByGuid(guid));
}

// Every outfit place option a look can go to.
constexpr TransmogOutfitSlotOption kOptions[] = { TransmogOutfitSlotOption::None, TransmogOutfitSlotOption::OneHandedWeapon,
    TransmogOutfitSlotOption::TwoHandedWeapon, TransmogOutfitSlotOption::RangedWeapon, TransmogOutfitSlotOption::OffHand,
    TransmogOutfitSlotOption::Shield, TransmogOutfitSlotOption::ArmorCloth, TransmogOutfitSlotOption::ArmorLeather,
    TransmogOutfitSlotOption::ArmorMail, TransmogOutfitSlotOption::ArmorPlate };

void LoadOnce()
{
    if (g_loaded)
        return;
    g_loaded = true;
    if (QueryResult r = CharacterDatabase.Query("SELECT l.bot_guid, CAST(l.slot AS UNSIGNED), l.item_entry FROM playerbot_v2_bot_look l "
                                                "JOIN characters c ON c.guid = l.bot_guid"))
        do
        {
            Field* f = r->Fetch();
            g_looks[f[0].GetUInt64()][uint8(f[1].GetUInt64())] = f[2].GetUInt32();
        } while (r->NextRow());
    TC_LOG_INFO("playerbot.v2", "[wardrobe] {} companions with a look of their own", g_looks.size());
}

uint64 ParseU64(std::vector<std::string> const& f, size_t i)
{
    if (i >= f.size() || f[i].empty())
        return 0;
    try { return std::stoull(f[i]); } catch (...) { return 0; }
}

// The outfit places one look goes to. Armor has a place for each armor type: the look takes all of them, so it stays when a hunter goes
// from leather to mail. A weapon look takes the place of its own kind.
std::vector<TransmogMgr::TransmogOutfitSlotAndOptionInfo const*> Places(uint8 slot, ItemTemplate const& t)
{
    std::vector<TransmogMgr::TransmogOutfitSlotAndOptionInfo const*> out;
    auto add = [&](TransmogOutfitSlotOption option)
    {
        if (auto const* info = TransmogMgr::GetSlotAndOption(EquipmentSlots(slot), option))
            if (std::find(out.begin(), out.end(), info) == out.end())
                out.push_back(info);
    };
    switch (slot)
    {
        case EQUIPMENT_SLOT_MAINHAND:
        case EQUIPMENT_SLOT_OFFHAND:
        case EQUIPMENT_SLOT_RANGED:
            add(t.GetWeaponTransmogOutfitSlotOption());
            break;
        default:
            for (TransmogOutfitSlotOption option : { TransmogOutfitSlotOption::None, TransmogOutfitSlotOption::ArmorCloth,
                     TransmogOutfitSlotOption::ArmorLeather, TransmogOutfitSlotOption::ArmorMail, TransmogOutfitSlotOption::ArmorPlate })
                add(option);
            break;
    }
    return out;
}

bool LookFits(ItemTemplate const& t, uint8 cls, uint8 slot)
{
    wr::Piece const p{ t.GetClass(), t.GetSubClass(), uint32(t.GetInventoryType()), t.GetAllowableClass() };
    return wr::FitsSlot(slot, p.inv) &&
        wr::ClassMayWear(p, cls, uint32(::Playerbot::Gear::PreferredArmorForClass(cls)), ::Playerbot::V2::Gear::ClassWeaponMask(cls)) &&
        TransmogMgr::GetDefaultItemModifiedAppearance(t.GetId()) != nullptr && !Places(slot, t).empty();
}

// The bot's outfit the look is written to: the first ordinary one it has.
uint32 OutfitOf(Player* bot)
{
    for (auto const& [id, outfit] : bot->m_activePlayerData->TransmogOutfits)
        if (TransmogOutfitEntryEntry const* e = sTransmogOutfitEntryStore.LookupEntry(id); e && e->GetSetType() == TransmogOutfitSetType::Outfit)
            return id;
    for (TransmogOutfitEntryEntry const* e : sTransmogOutfitEntryStore)
        if (e->GetSetType() == TransmogOutfitSetType::Outfit)
        {
            WorldPackets::Transmogrification::TransmogOutfitDataInfo info;
            info.SetType = TransmogOutfitSetType::Outfit;
            info.Icon = TransmogMgr::DefaultOutfitIcon;
            info.Name = TransmogMgr::DefaultOutfitName[LOCALE_enUS];
            bot->CreateTransmogOutfit(e->ID, info);
            return e->ID;
        }
    return 0;
}

// An alt bot's look: lies over the outfit the player gave the character, in the viewed outfit only. That one decides what others see and
// is built anew at every login, so neither the player's outfits nor the choice of outfit change. Other slots show the player's outfit.
void ApplyOver(Player* bot, Looks const& looks)
{
    size_t const places = bot->m_activePlayerData->ViewedOutfit->Slots.size();
    auto show = [&](TransmogMgr::TransmogOutfitSlotAndOptionInfo const* info, uint32 appearance, TransmogOutfitDisplayType type)
    {
        if (info->SlotIndex >= places)
            return;
        auto place = bot->m_values.ModifyValue(&Player::m_activePlayerData).ModifyValue(&UF::ActivePlayerData::ViewedOutfit)
            .ModifyValue(&UF::TransmogOutfitData::Slots, info->SlotIndex);
        auto look = place.ModifyValue(&UF::TransmogOutfitSlotData::ItemModifiedAppearanceID);
        auto kind = place.ModifyValue(&UF::TransmogOutfitSlotData::AppearanceDisplayType);
        UF::SetUpdateFieldValue(look, uint32(appearance));
        UF::SetUpdateFieldValue(kind, uint8(type));
        bot->ForceUpdateFieldChange(kind);
    };
    // As at login: empty places, then the player's outfit. An earlier look would stay in places that outfit leaves open.
    for (uint8 slot : wr::kSlots)
        for (TransmogOutfitSlotOption option : kOptions)
            if (auto const* info = TransmogMgr::GetSlotAndOption(EquipmentSlots(slot), option))
                show(info, 0, TransmogOutfitDisplayType::Unassigned);
    bot->EquipTransmogOutfit(bot->m_activePlayerData->TransmogMetadata->TransmogOutfitID, TransmogSituationTrigger::Manual, {});
    uint32 shown = 0;
    for (auto const& [slot, entry] : looks)
    {
        ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
        ItemModifiedAppearanceEntry const* look = t ? TransmogMgr::GetDefaultItemModifiedAppearance(entry) : nullptr;
        if (!look)
            continue;
        for (auto const* info : Places(slot, *t))
            show(info, look->ID, TransmogOutfitDisplayType::Assigned);
        ++shown;
    }
    for (uint8 slot : wr::kSlots)
        bot->SetVisibleItemSlot(slot, bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot));
    TC_LOG_INFO("playerbot.v2", "[wardrobe] {} {} shows the look of {} item(s) over its own outfit",
        bot->GetSession()->IsBot() ? "alt bot" : "played character", bot->GetName(), shown);
}

// Writes the whole look: chosen slots show their item, all others the worn gear.
void Apply(Player* bot, Looks const& looks)
{
    if (OwnCharacter(bot->GetGUID()))
        return ApplyOver(bot, looks);
    uint32 const outfit = OutfitOf(bot);
    if (!outfit)
    {
        TC_LOG_ERROR("playerbot.v2", "[wardrobe] {} has no transmog outfit, its look is not shown", bot->GetName());
        return;
    }
    std::map<uint32, WorldPackets::Transmogrification::TransmogOutfitSlotData> slots;   // by place
    auto put = [&](TransmogMgr::TransmogOutfitSlotAndOptionInfo const* info, uint32 appearance)
    {
        WorldPackets::Transmogrification::TransmogOutfitSlotData d;
        d.Slot = info->Slot->GetSlot();
        d.SlotOption = info->SlotOption ? info->SlotOption->GetOption() : TransmogOutfitSlotOption::None;
        d.AppearanceDisplayType = appearance ? TransmogOutfitDisplayType::Assigned : TransmogOutfitDisplayType::Equipped;
        d.ItemModifiedAppearanceID = appearance;
        slots[info->SlotIndex] = d;
    };
    for (uint8 slot : wr::kSlots)
        for (TransmogOutfitSlotOption option : kOptions)
            if (auto const* info = TransmogMgr::GetSlotAndOption(EquipmentSlots(slot), option))
                put(info, 0);
    uint32 shown = 0;
    for (auto const& [slot, entry] : looks)
    {
        ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
        ItemModifiedAppearanceEntry const* look = t ? TransmogMgr::GetDefaultItemModifiedAppearance(entry) : nullptr;
        if (!look)
            continue;
        for (auto const* info : Places(slot, *t))
            put(info, look->ID);
        ++shown;
    }
    std::vector<WorldPackets::Transmogrification::TransmogOutfitSlotData> list;
    for (auto const& [index, d] : slots)
        list.push_back(d);
    bot->UpdateTransmogOutfitSlots(outfit, list);
    bot->EquipTransmogOutfit(outfit, TransmogSituationTrigger::Manual, {});
    TC_LOG_INFO("playerbot.v2", "[wardrobe] {} wears the look of {} item(s) (outfit {})", bot->GetName(), shown, outfit);
}

std::string Text(uint64 bot)
{
    std::string out;
    if (auto it = g_looks.find(bot); it != g_looks.end())
        for (auto const& [slot, entry] : it->second)
            out += fmt::format("{}{}:{}", out.empty() ? "" : ";", slot, entry);
    return out;
}

// The slots this client's data has a look for.
std::string SlotList()
{
    std::string out;
    for (uint8 slot : wr::kSlots)
    {
        bool any = false;
        for (uint8 o = 0; o < uint8(TransmogOutfitSlotOption::Max); ++o)
            any |= TransmogMgr::GetSlotAndOption(EquipmentSlots(slot), TransmogOutfitSlotOption(o)) != nullptr;
        if (any)
            out += (out.empty() ? "" : ",") + std::to_string(slot);
    }
    return out;
}

void HandleFind(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint8 const cls = uint8(std::min<uint64>(ParseU64(f, 0), 255));
    uint8 const slot = uint8(std::min<uint64>(f.size() > 1 && !f[1].empty() ? ParseU64(f, 1) : 255, 255));
    uint32 page = uint32(std::clamp<uint64>(ParseU64(f, 2), 1, 1000));
    std::string const text = f.size() > 3 ? f[3].substr(0, 64) : std::string();
    auto reply = [&](std::string const& state, uint32 pages, uint32 found, std::vector<std::string> const& recs)
    {
        std::vector<std::string> out = { state, std::to_string(cls), std::to_string(slot), std::to_string(page), std::to_string(pages),
            std::to_string(found) };
        out.insert(out.end(), recs.begin(), recs.end());
        wire.send(sess, seq, "LOOK_FIND_RESP", out);
    };
    if (!On())
        return reply(RI::Answer::Off, 0, 0, {});
    if (!g_req_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()))
        return reply(RI::Answer::Busy, 0, 0, {});
    std::wstring want;
    if (!sChrClassesStore.LookupEntry(cls) || !wr::IsLookSlot(slot) || !Utf8toWStr(text, want))
        return reply(RI::Answer::BadArgs, 0, 0, {});
    wstrToLower(want);

    LocaleConstant const locale = sess->GetSessionDbcLocale();
    struct Hit { std::string name; ItemTemplate const* t; };
    std::vector<Hit> hits;
    for (auto const& [entry, t] : sObjectMgr->GetItemTemplateStore())
    {
        if (!wr::FitsSlot(slot, uint32(t.GetInventoryType())) || !LookFits(t, cls, slot))
            continue;
        std::string name = t.GetName(locale);
        if (name.empty())
            name = t.GetName(LOCALE_enUS);
        if (name.empty() || (!want.empty() && !Utf8FitTo(name, want)))
            continue;
        hits.push_back({ std::move(name), &t });
    }
    std::sort(hits.begin(), hits.end(), [](Hit const& a, Hit const& b) { return a.name != b.name ? a.name < b.name : a.t->GetId() < b.t->GetId(); });
    uint32 const found = uint32(hits.size());
    uint32 const usable = std::min(found, kMaxFound);
    uint32 const pages = std::max<uint32>(1, (usable + kPageSize - 1) / kPageSize);
    page = std::min(page, pages);
    std::vector<std::string> recs;
    for (uint32 i = (page - 1) * kPageSize; i < std::min(usable, page * kPageSize); ++i)
        recs.push_back(wire.escape(fmt::format("{},{},{},{},{}", hits[i].t->GetId(), hits[i].t->GetQuality(),
            std::max(hits[i].t->GetBaseRequiredLevel(), 0), uint32(hits[i].t->GetInventoryType()), hits[i].name)));
    reply(RI::Answer::Ok, pages, found, recs);
}

// Your own companion, or with the alt bot switch one of your characters, logged in or not. The class comes from the character cache.
char const* Resolve(WorldSession* sess, uint64 low, AddonRemote::Access& a, uint8& cls)
{
    if (!On())
        return RI::Answer::Off;
    a = AddonRemote::ResolveBot(sess, low);
    if (a.answer)
        return a.answer;
    if ((a.alt || OwnCharacter(a.guid)) && !Services::Config().remote_wardrobe_altbots())
        return "own";
    CharacterCacheEntry const* c = sCharacterCache->GetCharacterCacheByGuid(a.guid);
    if (!c)
        return RI::Answer::Auth;
    cls = c->Class;
    return nullptr;
}

void HandleGet(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint64 const low = ParseU64(f, 0);
    AddonRemote::Access a;
    uint8 cls = 0;
    char const* why = g_req_gate.Allow(sess->GetAccountId(), GameTime::GetGameTimeMS()) ? Resolve(sess, low, a, cls) : RI::Answer::Busy;
    LoadOnce();
    wire.send(sess, seq, "LOOK_GET_RESP", { std::to_string(low), why ? why : RI::Answer::Ok, std::to_string(cls), why ? "" : Text(low) });
}

void HandleSet(WorldSession* sess, uint32 seq, std::vector<std::string> const& f, AddonRemote::Wire const& wire)
{
    uint64 const low = ParseU64(f, 0);
    std::string const token = f.size() > 1 ? f[1].substr(0, 32) : std::string();
    uint32 const account = sess->GetAccountId();
    LoadOnce();
    auto reply = [&](char const* answer, bool show)
    {
        wire.send(sess, seq, "LOOK_SET_RESP", { std::to_string(low), wire.escape(token), answer, show ? Text(low) : "" });
    };
    if (!g_act_gate.Allow(account, GameTime::GetGameTimeMS()))
        return reply(RI::Answer::Busy, false);
    AddonRemote::Access a;
    uint8 cls = 0;
    if (char const* why = Resolve(sess, low, a, cls))
        return reply(why, false);
    bool bad = false;
    auto const looks = wr::ParseLooks(f.size() > 2 ? std::string_view(f[2]) : std::string_view(), bad);
    if (bad || looks.empty())
        return reply(RI::Answer::BadArgs, false);
    for (auto const& [slot, entry] : looks)
        if (entry)
        {
            ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
            if (!t || !LookFits(*t, cls, slot))
                return reply("unfit", true);
        }
    if (!g_tokens.Claim(account, token))
        return reply(RI::Answer::Dup, true);

    Looks& mine = g_looks[low];
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    for (auto const& [slot, entry] : looks)
    {
        if (entry)
        {
            mine[slot] = entry;
            trans->PAppend("REPLACE INTO playerbot_v2_bot_look (bot_guid, slot, item_entry) VALUES ({}, {}, {})", low, slot, entry);
        }
        else
        {
            mine.erase(slot);
            trans->PAppend("DELETE FROM playerbot_v2_bot_look WHERE bot_guid = {} AND slot = {}", low, slot);
        }
    }
    CharacterDatabase.CommitTransaction(trans);
    TC_LOG_INFO("playerbot.v2", "[wardrobe] {} sets the look of {}: {}", sess->GetPlayer()->GetName(), a.guid.ToString(), Text(low));
    if (a.bot && a.bot->IsInWorld())
        Apply(a.bot, mine);
    if (mine.empty())
        g_looks.erase(low);
    reply(RI::Answer::Ok, true);
}

} // namespace

bool Handles(std::string const& mtype)
{
    return mtype == "LOOK_CAPS_REQ" || mtype == "LOOK_FIND_REQ" || mtype == "LOOK_GET_REQ" || mtype == "LOOK_SET";
}

void Dispatch(WorldSession* sess, uint32 seq, std::string const& mtype, std::vector<std::string> const& fields,
              AddonRemote::Wire const& wire)
{
    if (!sess || !sess->GetPlayer() || !wire.send || !wire.escape)
        return;
    if (mtype == "LOOK_CAPS_REQ")
        wire.send(sess, seq, "LOOK_CAPS_RESP", { On() ? "1" : "0", On() ? SlotList() : "" });
    else if (mtype == "LOOK_FIND_REQ")
        HandleFind(sess, seq, fields, wire);
    else if (mtype == "LOOK_GET_REQ")
        HandleGet(sess, seq, fields, wire);
    else if (mtype == "LOOK_SET")
        HandleSet(sess, seq, fields, wire);
}

void OnSessionLogout(uint32 account)
{
    g_tokens.Forget(account);
    g_req_gate.Forget(account);
    g_act_gate.Forget(account);
}

void OnBotLogin(Player* bot)
{
    if (!bot || !On() || (OwnCharacter(bot->GetGUID()) && !Services::Config().remote_wardrobe_altbots()))
        return;
    LoadOnce();
    if (auto it = g_looks.find(bot->GetGUID().GetCounter()); it != g_looks.end())
        Apply(bot, it->second);
}

void OnPlayerLogin(Player* player)
{
    if (!player || !On() || !Services::Config().remote_wardrobe_altbots() || Services::Config().remote_wardrobe_own_outfit())
        return;
    LoadOnce();
    if (auto it = g_looks.find(player->GetGUID().GetCounter()); it != g_looks.end())
        ApplyOver(player, it->second);
}

} // namespace Playerbot::V2::BotWardrobe
