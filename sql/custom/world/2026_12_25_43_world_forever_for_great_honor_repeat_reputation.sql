-- For Great Honor (8388), the Horde's repeatable hand-in of all three battleground marks, also gives 100 reputation with faction 2798.
-- On live the first hand-ins of both sides give 150 with 2798 (Horde, 8367) and 2799 (Alliance, 8371), and the Alliance's repeatable
-- one (Concerted Efforts, 8385) gives 100 with 2799 (EG Link live quest records, files 2026_11_15_96 and 2026_11_17_96). 8388 is the only
-- one of the four without a live record, so it kept its three vanilla factions. Inferred from its three counterparts. Safe to run twice.
UPDATE `quest_template` SET `RewardFactionID4`=2798, `RewardFactionValue4`=0, `RewardFactionOverride4`=10000, `RewardFactionCapIn4`=7
WHERE `ID`=8388 AND `RewardFactionID4` IN (0,2798);
