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

// Dungeon Ascension, level 60: every text a player reads, in the client's languages. {0}, {1}... are filled in by the script.

#ifndef DUNGEON_ASCENSION_LEVEL60_TEXTS_H
#define DUNGEON_ASCENSION_LEVEL60_TEXTS_H

#include "Common.h"
#include <array>

namespace Ascension
{
    enum class Level60Text : uint8
    {
        Active,         // the state, also when the mode was switched on
        Offer,          // how to switch it on
        Off,
        NeedLevel,      // level, members below it
        RunActive,
        EntryRefused,   // level
        Max
    };

    struct Level60LocaleTexts
    {
        LocaleConstant Locale;
        std::array<char const*, std::size_t(Level60Text::Max)> Texts;
    };

    // English first: it is the fallback for a locale that is not listed.
    inline constexpr std::array<Level60LocaleTexts, 11> AllLevel60Texts =
    {{
        { LOCALE_enUS, {
            "Level 60 mode is on: all enemies are around level 60, and bosses drop pre-raid equipment.",
            "The group leader can switch on level 60 mode with .ascension 60.",
            "Level 60 mode is off. The enemies have their normal level again.",
            "Level 60 mode needs level {0} for every member. Members below it: {1}.",
            "Level 60 mode cannot be changed during a run.",
            "This dungeon is in level 60 mode. You need level {0} to enter." } },
        { LOCALE_deDE, {
            "Der Stufe-60-Modus ist aktiv: Alle Gegner sind etwa Stufe 60 und Bosse hinterlassen Pre-Raid-Ausrüstung.",
            "Der Gruppenanführer kann den Stufe-60-Modus mit .ascension 60 einschalten.",
            "Der Stufe-60-Modus ist aus. Die Gegner haben wieder ihre normale Stufe.",
            "Für den Stufe-60-Modus muss jedes Mitglied Stufe {0} sein. Mitglieder darunter: {1}.",
            "Der Stufe-60-Modus kann während eines Durchlaufs nicht geändert werden.",
            "Dieser Dungeon ist im Stufe-60-Modus. Ihr benötigt Stufe {0}, um ihn zu betreten." } },
        { LOCALE_frFR, {
            "Le mode niveau 60 est activé : tous les ennemis sont proches du niveau 60 et les boss laissent de l'équipement pré-raid.",
            "Le chef de groupe peut activer le mode niveau 60 avec .ascension 60.",
            "Le mode niveau 60 est désactivé. Les ennemis ont retrouvé leur niveau normal.",
            "Le mode niveau 60 exige que chaque membre soit de niveau {0}. Membres en dessous : {1}.",
            "Le mode niveau 60 ne peut pas être modifié pendant une expédition.",
            "Ce donjon est en mode niveau 60. Vous devez être de niveau {0} pour y entrer." } },
        { LOCALE_esES, {
            "El modo de nivel 60 está activado: todos los enemigos rondan el nivel 60 y los jefes dejan equipo previo a las bandas.",
            "El líder del grupo puede activar el modo de nivel 60 con .ascension 60.",
            "El modo de nivel 60 está desactivado. Los enemigos vuelven a tener su nivel normal.",
            "El modo de nivel 60 requiere que todos los miembros sean de nivel {0}. Miembros por debajo: {1}.",
            "El modo de nivel 60 no se puede cambiar durante una partida.",
            "Esta mazmorra está en modo de nivel 60. Necesitas ser de nivel {0} para entrar." } },
        { LOCALE_esMX, {
            "El modo de nivel 60 está activado: todos los enemigos rondan el nivel 60 y los jefes dejan equipo previo a las bandas.",
            "El líder del grupo puede activar el modo de nivel 60 con .ascension 60.",
            "El modo de nivel 60 está desactivado. Los enemigos vuelven a tener su nivel normal.",
            "El modo de nivel 60 requiere que todos los miembros sean de nivel {0}. Miembros por debajo: {1}.",
            "El modo de nivel 60 no se puede cambiar durante una partida.",
            "Este calabozo está en modo de nivel 60. Necesitas ser de nivel {0} para entrar." } },
        { LOCALE_itIT, {
            "La modalità livello 60 è attiva: tutti i nemici sono intorno al livello 60 e i boss lasciano equipaggiamento pre-incursione.",
            "Il capogruppo può attivare la modalità livello 60 con .ascension 60.",
            "La modalità livello 60 è disattivata. I nemici sono tornati al loro livello normale.",
            "La modalità livello 60 richiede che ogni membro sia di livello {0}. Membri al di sotto: {1}.",
            "La modalità livello 60 non può essere cambiata durante una spedizione.",
            "Questa spedizione è in modalità livello 60. Devi essere di livello {0} per entrare." } },
        { LOCALE_ptBR, {
            "O modo de nível 60 está ativado: todos os inimigos têm cerca de nível 60 e os chefes deixam equipamento pré-raide.",
            "O líder do grupo pode ativar o modo de nível 60 com .ascension 60.",
            "O modo de nível 60 está desativado. Os inimigos voltaram ao nível normal.",
            "O modo de nível 60 exige que todos os membros sejam de nível {0}. Membros abaixo disso: {1}.",
            "O modo de nível 60 não pode ser alterado durante uma incursão à masmorra.",
            "Esta masmorra está no modo de nível 60. Você precisa ser de nível {0} para entrar." } },
        { LOCALE_ruRU, {
            "Режим 60-го уровня включен: все противники примерно 60-го уровня, а с боссов падает предрейдовая экипировка.",
            "Лидер группы может включить режим 60-го уровня командой .ascension 60.",
            "Режим 60-го уровня выключен. Противники снова обычного уровня.",
            "Для режима 60-го уровня каждый участник должен достичь {0}-го уровня. Участников ниже этого уровня: {1}.",
            "Режим 60-го уровня нельзя изменить во время прохождения.",
            "В этом подземелье включен режим 60-го уровня. Для входа нужен {0}-й уровень." } },
        { LOCALE_koKR, {
            "60레벨 모드가 켜져 있습니다. 모든 적이 60레벨 안팎이며 우두머리가 공격대 준비용 장비를 떨어뜨립니다.",
            "파티장은 .ascension 60 명령어로 60레벨 모드를 켤 수 있습니다.",
            "60레벨 모드가 꺼졌습니다. 적의 레벨이 원래대로 돌아갑니다.",
            "60레벨 모드를 켜려면 모든 구성원이 {0}레벨이어야 합니다. 레벨이 부족한 구성원: {1}명.",
            "도전이 진행되는 동안에는 60레벨 모드를 변경할 수 없습니다.",
            "이 던전은 60레벨 모드입니다. 입장하려면 {0}레벨이어야 합니다." } },
        { LOCALE_zhCN, {
            "60级模式已开启：所有敌人约为60级，首领会掉落团队副本前的装备。",
            "队长可以使用 .ascension 60 开启60级模式。",
            "60级模式已关闭。敌人恢复为原来的等级。",
            "60级模式要求所有成员达到{0}级。未达到的成员：{1}名。",
            "挑战进行中无法更改60级模式。",
            "该地下城处于60级模式。你需要达到{0}级才能进入。" } },
        { LOCALE_zhTW, {
            "60級模式已開啟：所有敵人約為60級，首領會掉落團隊副本前的裝備。",
            "隊長可以使用 .ascension 60 開啟60級模式。",
            "60級模式已關閉。敵人恢復為原本的等級。",
            "60級模式要求所有成員達到{0}級。未達到的成員：{1}名。",
            "挑戰進行中無法變更60級模式。",
            "此地城處於60級模式。你需要達到{0}級才能進入。" } }
    }};

    inline Level60LocaleTexts const& Level60TextsFor(LocaleConstant locale)
    {
        for (Level60LocaleTexts const& texts : AllLevel60Texts)
            if (texts.Locale == locale)
                return texts;
        return AllLevel60Texts[0];
    }
}

#endif
