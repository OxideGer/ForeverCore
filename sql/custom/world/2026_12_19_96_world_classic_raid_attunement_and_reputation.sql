-- Classic raids: attunement and reputation around the raids (check against live and VMaNGOS, 2026-12-25).
--
-- 1) Molten Core window. areatrigger_teleport 3528 (Window Entrance) and 3529 (Window Lava Entrance) send players from Blackrock
--    Mountain straight into the Core. In VMaNGOS 3528 needs Attunement to the Core (7487 or 7848 rewarded, condition 7850); the
--    rows were taken over without it, so anyone could walk in. The script classic_at_molten_core_window
--    (classic_instance_molten_core.cpp) checks it. The way in through Blackrock Depths (2886) stays open, as in VMaNGOS.
-- 2) Quest reputation. Reputation is given as a tier (RewardFactionValue, the client's QuestFactionReward table) as live does.
--    Live quest data (EG Link quests.enUS.json, builds 71542/71619) sends tiers, and its turn-ins show tier 5 = 100 and tier 7 = 200.
--    - 8380 Armaments of War: live Cenarion Circle tier 5; ours had a fixed 250 (override 25000).
--    - 8579/8595 Mortal Champions (Qiraji Lord's Insignia to Kandrostrasz) and 8784 Secrets of the Qiraji (Ancient Qiraji Artifact
--      to Andorgos) gave no reputation at all. Temple of Ahn'Qiraj is not in the live data, so the amounts come from Wowhead
--      (Mortal Champions: Brood of Nozdormu 500 = tier 7, Cenarion Circle 250 = tier 5; Secrets of the Qiraji: Brood 1000 =
--      tier 8), the same factions as VMaNGOS.
-- Safe to run more than once.

DELETE FROM `areatrigger_scripts` WHERE `entry` IN (3528,3529);
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(3528,'classic_at_molten_core_window'),
(3529,'classic_at_molten_core_window');

UPDATE `quest_template` SET `RewardFactionID1` = 609, `RewardFactionValue1` = 5, `RewardFactionOverride1` = 0 WHERE `ID` = 8380;
UPDATE `quest_template` SET `RewardFactionID1` = 910, `RewardFactionValue1` = 7, `RewardFactionOverride1` = 0,
                            `RewardFactionID2` = 609, `RewardFactionValue2` = 5, `RewardFactionOverride2` = 0 WHERE `ID` IN (8579,8595);
UPDATE `quest_template` SET `RewardFactionID1` = 910, `RewardFactionValue1` = 8, `RewardFactionOverride1` = 0 WHERE `ID` = 8784;
