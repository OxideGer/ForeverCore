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

// Dungeon Ascension, mounts: every text a player reads, in the client's languages. {0}, {1}... are filled in by the script.

#ifndef DUNGEON_ASCENSION_MOUNT_TEXTS_H
#define DUNGEON_ASCENSION_MOUNT_TEXTS_H

#include "Common.h"
#include <array>

namespace Ascension
{
    enum class MountText : uint8
    {
        Chance,     // percent
        Won,        // player, mount
        Mailed,     // mount
        Max
    };

    struct MountLocaleTexts
    {
        LocaleConstant Locale;
        std::array<char const*, std::size_t(MountText::Max)> Texts;
    };

    // English first: it is the fallback for a locale that is not listed.
    inline constexpr std::array<MountLocaleTexts, 11> AllMountTexts =
    {{
        { LOCALE_enUS, {
            "Chance of a rare mount from the last boss: {0}%.",
            "{0} receives a rare mount: {1}!",
            "Your bags are full. {0} is waiting in your mailbox." } },
        { LOCALE_deDE, {
            "Chance auf ein seltenes Reittier beim Endboss: {0} %.",
            "{0} erhält ein seltenes Reittier: {1}!",
            "Eure Taschen sind voll. {0} wartet in Eurem Briefkasten." } },
        { LOCALE_frFR, {
            "Chance d'obtenir une monture rare sur le dernier boss : {0} %.",
            "{0} reçoit une monture rare : {1} !",
            "Vos sacs sont pleins. {0} vous attend dans votre boîte aux lettres." } },
        { LOCALE_esES, {
            "Probabilidad de obtener una montura rara del último jefe: {0} %.",
            "¡{0} recibe una montura rara: {1}!",
            "Tus bolsas están llenas. {0} te espera en tu buzón." } },
        { LOCALE_esMX, {
            "Probabilidad de obtener una montura rara del último jefe: {0} %.",
            "¡{0} recibe una montura rara: {1}!",
            "Tus bolsas están llenas. {0} te espera en tu buzón." } },
        { LOCALE_itIT, {
            "Probabilità di ottenere una cavalcatura rara dal boss finale: {0}%.",
            "{0} riceve una cavalcatura rara: {1}!",
            "Le tue borse sono piene. {0} ti aspetta nella cassetta della posta." } },
        { LOCALE_ptBR, {
            "Chance de obter uma montaria rara do último chefe: {0}%.",
            "{0} recebe uma montaria rara: {1}!",
            "Suas bolsas estão cheias. {0} aguarda você na sua caixa de correio." } },
        { LOCALE_ruRU, {
            "Шанс получить редкое средство передвижения с последнего босса: {0}%.",
            "{0} получает редкое средство передвижения: {1}!",
            "Ваши сумки заполнены. {0} ждет вас в почтовом ящике." } },
        { LOCALE_koKR, {
            "마지막 우두머리에게서 희귀 탈것을 얻을 확률: {0}%",
            "{0}님이 희귀 탈것을 받았습니다: {1}!",
            "가방이 가득 찼습니다. 우편함에서 받으십시오: {0}" } },
        { LOCALE_zhCN, {
            "最终首领掉落稀有坐骑的几率：{0}%。",
            "{0}获得了稀有坐骑：{1}！",
            "你的背包已满。{0}已寄到你的邮箱。" } },
        { LOCALE_zhTW, {
            "最終首領掉落稀有坐騎的機率：{0}%。",
            "{0}獲得了稀有坐騎：{1}！",
            "你的背包已滿。{0}已寄到你的信箱。" } }
    }};

    inline MountLocaleTexts const& MountTextsFor(LocaleConstant locale)
    {
        for (MountLocaleTexts const& texts : AllMountTexts)
            if (texts.Locale == locale)
                return texts;
        return AllMountTexts[0];
    }
}

#endif
