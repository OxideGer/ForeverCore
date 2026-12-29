-- Fixes found in the fork Sakhwoow/WoWForever (PlayDargoon, GPL-2.0), checked against our world database on 21 Dec 2026.
-- Safe to run again.

-- Falaat's wardrobe (254128, Zephyr Isle, quest 92528 "Among the Faithful"): "Hide behind the wardrobe..." (menu 41095, option 0)
-- came from live data as a plain line (OptionNpc 0), and the core starts the spell click (1261177, npc_spellclick_spells) only for
-- OptionNpc 15 (GossipOptionNpc::Spellclick). Sakhwoow d462191.
UPDATE `gossip_menu_option` SET `OptionNpc` = 15 WHERE `MenuID` = 41095 AND `OptionID` = 0 AND `OptionNpc` = 0;

-- Teleport: Moonglade (18960) was taught by nobody (no trainer_spell row, no quest reward), while the druid quests "Moonglade"
-- (5921, 5922, Skyborne 94913, 94914) tell the player to use it. Every druid trainer (every trainer with Mark of the Wild 1126)
-- teaches it from level 10, as in classic. Price 3 silver, like the other level 10 druid spells. Sakhwoow 4ced6dd.
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT `TrainerId`, 18960, 300, 0, 0, 10, 0 FROM `trainer_spell` WHERE `SpellId` = 1126;

-- Relic of the Fang / Claw / Silent Shadow (672821, 673093, 673094; The Great Cat Spirit 98342, 98396, 98404): their loot is under
-- their own entry, but chests read Data1 (chestLoot), which is 0, so they opened empty. The other 8 objects of the fork's list are
-- already right here. Sakhwoow d3c7e18.
UPDATE `gameobject_template` SET `Data1` = `entry`
WHERE `entry` IN (672821, 673093, 673094) AND `type` = 3 AND `Data1` = 0
  AND EXISTS (SELECT 1 FROM `gameobject_loot_template` l WHERE l.`Entry` = `gameobject_template`.`entry`);

-- Quests with several same-name previous quests (race, faction or class versions): every version has NextQuestID = the quest, which
-- the core takes as "any of them done", but PrevQuestID also asked for one version only, so a player who did another version could
-- not take it. 618 Facing Negolash, 1123 Rabine Saturna, 2952 The Sparklematic 5200!, 3638 and 3642 The Pledge of Secrecy,
-- 7637 Emphasis on Sacrifice, 9033 Echoes of War, 10089 Forge Camps of the Legion, 92459 Friend of the Kirin Tor. Sakhwoow 09477b6.
UPDATE `quest_template_addon` d
JOIN `quest_template_addon` p ON p.`ID` = d.`PrevQuestID` AND p.`NextQuestID` = d.`ID`
JOIN `quest_template_addon` p2 ON p2.`NextQuestID` = d.`ID` AND p2.`ID` <> p.`ID`
JOIN `quest_template` pt ON pt.`ID` = p.`ID`
JOIN `quest_template` p2t ON p2t.`ID` = p2.`ID` AND p2t.`LogTitle` = pt.`LogTitle`
SET d.`PrevQuestID` = 0
WHERE d.`ID` IN (618, 1123, 2952, 3638, 3642, 7637, 9033, 10089, 92459) AND d.`PrevQuestID` > 0;
