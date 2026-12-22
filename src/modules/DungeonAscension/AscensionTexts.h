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

// Dungeon Ascension: every text a player reads, in the client's languages. {0}, {1}... are filled in by the script.

#ifndef DUNGEON_ASCENSION_TEXTS_H
#define DUNGEON_ASCENSION_TEXTS_H

#include "Common.h"
#include <array>

namespace Ascension
{
    enum class Text : uint8
    {
        TierRaised,     // dungeon, members, tier
        Info,           // dungeon, tier, members, health, damage
        Started,        // tier
        Wiped,          // tier
        Finished,       // dungeon, tier
        BelowMinimum,   // members, tier
        RunActive,      // tier
        NotLeader,
        NotInDungeon,
        Usage,          // list of tiers
        Chosen,         // tier
        Max
    };

    struct LocaleTexts
    {
        LocaleConstant Locale;
        std::array<char const*, 6> Tiers;
        std::array<char const*, std::size_t(Text::Max)> Texts;
    };

    // English first: it is the fallback for a locale that is not listed.
    inline constexpr std::array<LocaleTexts, 11> AllTexts =
    {{
        { LOCALE_enUS, { "Casual", "Challenging", "Hard", "Heroic", "Very Hard", "Mythic" }, {
            "{0}: {1} members inside. The difficulty rises to {2}.",
            "{0}: difficulty {1}, {2} members. Enemies have x{3} health and x{4} damage.",
            "The run has begun. The difficulty {0} is locked until the last boss dies or the group wipes.",
            "The group has wiped. The difficulty is {0} again, and the leader may raise it.",
            "{0} complete! The difficulty is {1} again.",
            "With {0} members the lowest difficulty is {1}.",
            "The run has begun: the difficulty stays {0}.",
            "Only the group leader can change the difficulty.",
            "You have to be inside a dungeon.",
            "Usage: .ascension <difficulty>. Difficulties: {0}",
            "The group leader has set the difficulty to {0}." } },
        { LOCALE_deDE, { "Casual", "Herausfordernd", "Schwer", "Heroisch", "Sehr schwer", "Mythisch" }, {
            "{0}: {1} Mitglieder sind in der Instanz. Der Schwierigkeitsgrad steigt auf {2}.",
            "{0}: Schwierigkeitsgrad {1}, Mitglieder: {2}. Gegner haben x{3} Gesundheit und x{4} Schaden.",
            "Der Durchlauf hat begonnen. Der Schwierigkeitsgrad {0} ist gesperrt, bis der Endboss stirbt oder die Gruppe ausgelöscht wird.",
            "Die Gruppe wurde ausgelöscht. Der Schwierigkeitsgrad ist wieder {0} und kann vom Gruppenanführer erhöht werden.",
            "{0} abgeschlossen! Der Schwierigkeitsgrad ist wieder {1}.",
            "Mit {0} Mitgliedern ist der niedrigste Schwierigkeitsgrad {1}.",
            "Der Durchlauf hat begonnen: Der Schwierigkeitsgrad bleibt {0}.",
            "Nur der Gruppenanführer kann den Schwierigkeitsgrad ändern.",
            "Ihr müsst Euch in einem Dungeon befinden.",
            "Verwendung: .ascension <Schwierigkeitsgrad>. Schwierigkeitsgrade: {0}",
            "Der Gruppenanführer hat den Schwierigkeitsgrad auf {0} gesetzt." } },
        { LOCALE_frFR, { "Décontracté", "Exigeant", "Difficile", "Héroïque", "Très difficile", "Mythique" }, {
            "{0} : {1} membres dans l'instance. La difficulté passe à {2}.",
            "{0} : difficulté {1}, membres : {2}. Les ennemis ont x{3} points de vie et x{4} dégâts.",
            "La tentative a commencé. La difficulté {0} est verrouillée jusqu'à la mort du dernier boss ou de tout le groupe.",
            "Tout le groupe est mort. La difficulté est de nouveau {0} et le chef de groupe peut l'augmenter.",
            "{0} terminé ! La difficulté est de nouveau {1}.",
            "Avec {0} membres, la difficulté minimale est {1}.",
            "La tentative a commencé : la difficulté reste {0}.",
            "Seul le chef de groupe peut changer la difficulté.",
            "Vous devez être dans un donjon.",
            "Utilisation : .ascension <difficulté>. Difficultés : {0}",
            "Le chef de groupe a réglé la difficulté sur {0}." } },
        { LOCALE_esES, { "Informal", "Desafiante", "Difícil", "Heroico", "Muy difícil", "Mítico" }, {
            "{0}: {1} miembros en la estancia. La dificultad sube a {2}.",
            "{0}: dificultad {1}, miembros: {2}. Los enemigos tienen x{3} de salud y x{4} de daño.",
            "La partida ha comenzado. La dificultad {0} queda bloqueada hasta que muera el último jefe o todo el grupo.",
            "Todo el grupo ha muerto. La dificultad vuelve a ser {0} y el líder del grupo puede aumentarla.",
            "¡{0} completada! La dificultad vuelve a ser {1}.",
            "Con {0} miembros, la dificultad mínima es {1}.",
            "La partida ha comenzado: la dificultad sigue siendo {0}.",
            "Solo el líder del grupo puede cambiar la dificultad.",
            "Debes estar en una mazmorra.",
            "Uso: .ascension <dificultad>. Dificultades: {0}",
            "El líder del grupo ha cambiado la dificultad a {0}." } },
        { LOCALE_esMX, { "Informal", "Desafiante", "Difícil", "Heroico", "Muy difícil", "Mítico" }, {
            "{0}: {1} miembros en la instancia. La dificultad sube a {2}.",
            "{0}: dificultad {1}, miembros: {2}. Los enemigos tienen x{3} de salud y x{4} de daño.",
            "La partida ha comenzado. La dificultad {0} queda bloqueada hasta que muera el último jefe o todo el grupo.",
            "Todo el grupo ha muerto. La dificultad vuelve a ser {0} y el líder del grupo puede aumentarla.",
            "¡{0} completado! La dificultad vuelve a ser {1}.",
            "Con {0} miembros, la dificultad mínima es {1}.",
            "La partida ha comenzado: la dificultad sigue siendo {0}.",
            "Solo el líder del grupo puede cambiar la dificultad.",
            "Debes estar en un calabozo.",
            "Uso: .ascension <dificultad>. Dificultades: {0}",
            "El líder del grupo cambió la dificultad a {0}." } },
        { LOCALE_itIT, { "Informale", "Impegnativa", "Difficile", "Eroica", "Molto difficile", "Mitica" }, {
            "{0}: {1} membri nella spedizione. La difficoltà sale a {2}.",
            "{0}: difficoltà {1}, membri: {2}. I nemici hanno x{3} salute e x{4} danni.",
            "La partita è iniziata. La difficoltà {0} è bloccata fino alla morte dell'ultimo boss o di tutto il gruppo.",
            "Tutto il gruppo è morto. La difficoltà è di nuovo {0} e il capogruppo può aumentarla.",
            "{0}: completata! La difficoltà è di nuovo {1}.",
            "Con {0} membri la difficoltà minima è {1}.",
            "La partita è iniziata: la difficoltà resta {0}.",
            "Solo il capogruppo può cambiare la difficoltà.",
            "Devi essere in una spedizione.",
            "Uso: .ascension <difficoltà>. Difficoltà: {0}",
            "Il capogruppo ha impostato la difficoltà su {0}." } },
        { LOCALE_ptBR, { "Casual", "Desafiador", "Difícil", "Heroico", "Muito difícil", "Mítico" }, {
            "{0}: {1} membros na instância. A dificuldade sobe para {2}.",
            "{0}: dificuldade {1}, membros: {2}. Os inimigos têm x{3} de vida e x{4} de dano.",
            "A tentativa começou. A dificuldade {0} fica bloqueada até a morte do último chefe ou de todo o grupo.",
            "Todo o grupo morreu. A dificuldade voltou a ser {0} e o líder do grupo pode aumentá-la.",
            "{0}: concluída! A dificuldade voltou a ser {1}.",
            "Com {0} membros, a dificuldade mínima é {1}.",
            "A tentativa começou: a dificuldade continua {0}.",
            "Somente o líder do grupo pode mudar a dificuldade.",
            "Você precisa estar em uma masmorra.",
            "Uso: .ascension <dificuldade>. Dificuldades: {0}",
            "O líder do grupo definiu a dificuldade como {0}." } },
        { LOCALE_ruRU, { "Обычный", "Испытание", "Сложный", "Героический", "Очень сложный", "Эпохальный" }, {
            "{0}: участников в подземелье: {1}. Уровень сложности повышен: {2}.",
            "{0}: уровень сложности: {1}, участников: {2}. Здоровье противников x{3}, урон x{4}.",
            "Прохождение началось. Уровень сложности «{0}» нельзя изменить до победы над последним боссом или гибели всей группы.",
            "Вся группа погибла. Уровень сложности снова «{0}», лидер группы может его повысить.",
            "{0}: подземелье пройдено! Уровень сложности снова «{1}».",
            "Участников: {0}. Минимальный уровень сложности: {1}.",
            "Прохождение началось: уровень сложности остается «{0}».",
            "Только лидер группы может изменить уровень сложности.",
            "Вы должны находиться в подземелье.",
            "Использование: .ascension <сложность>. Уровни сложности: {0}",
            "Лидер группы выбрал уровень сложности «{0}»." } },
        { LOCALE_koKR, { "일반", "도전", "어려움", "영웅", "매우 어려움", "신화" }, {
            "{0}: 인원 {1}명. 난이도가 {2}(으)로 올라갑니다.",
            "{0}: 난이도 {1}, 인원 {2}명. 적의 생명력 x{3}, 공격력 x{4}.",
            "공략이 시작되었습니다. 마지막 우두머리를 처치하거나 파티가 전멸할 때까지 난이도가 {0}(으)로 고정됩니다.",
            "파티가 전멸했습니다. 난이도가 다시 {0}(으)로 돌아가며, 파티장이 올릴 수 있습니다.",
            "{0} 완료! 난이도가 다시 {1}(으)로 돌아갑니다.",
            "인원이 {0}명이면 최저 난이도는 {1}입니다.",
            "공략이 시작되어 난이도는 {0}(으)로 유지됩니다.",
            "파티장만 난이도를 변경할 수 있습니다.",
            "던전 안에 있어야 합니다.",
            "사용법: .ascension <난이도>. 난이도: {0}",
            "파티장이 난이도를 {0}(으)로 설정했습니다." } },
        { LOCALE_zhCN, { "休闲", "挑战", "困难", "英雄", "非常困难", "史诗" }, {
            "{0}：副本内有{1}名成员，难度提升至{2}。",
            "{0}：难度{1}，成员{2}名。敌人生命值x{3}，伤害x{4}。",
            "挑战已开始。在最终首领死亡或全队阵亡之前，难度锁定为{0}。",
            "全队阵亡。难度恢复为{0}，队长可以提高难度。",
            "{0}已完成！难度恢复为{1}。",
            "队伍有{0}名成员时，最低难度为{1}。",
            "挑战已开始，难度保持为{0}。",
            "只有队长才能更改难度。",
            "你必须在地下城中。",
            "用法：.ascension <难度>。可选难度：{0}",
            "队长已将难度设为{0}。" } },
        { LOCALE_zhTW, { "休閒", "挑戰", "困難", "英雄", "非常困難", "傳奇" }, {
            "{0}：副本內有{1}名成員，難度提升至{2}。",
            "{0}：難度{1}，成員{2}名。敵人生命力x{3}，傷害x{4}。",
            "挑戰已開始。在最終首領死亡或全隊陣亡之前，難度鎖定為{0}。",
            "全隊陣亡。難度恢復為{0}，隊長可以提高難度。",
            "{0}已完成！難度恢復為{1}。",
            "隊伍有{0}名成員時，最低難度為{1}。",
            "挑戰已開始，難度維持為{0}。",
            "只有隊長才能變更難度。",
            "你必須在地城中。",
            "用法：.ascension <難度>。可選難度：{0}",
            "隊長已將難度設為{0}。" } }
    }};

    inline LocaleTexts const& TextsFor(LocaleConstant locale)
    {
        for (LocaleTexts const& texts : AllTexts)
            if (texts.Locale == locale)
                return texts;
        return AllTexts[0];
    }
}

#endif
