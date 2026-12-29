-- Health of the Imp (416), the Succubus (1863) and the Incubus (185317) at level 60 as on the live realms (wowsims/forever, MIT, docs/evidence
-- EV-0245): the maximum health of 9 Imps reads 1040 + 2.300 x the warlock's Stamina and of 13 Succubi 2020 + 2.302 x, each without a miss.
-- With Fel Vitality's 15% taken out that is 2 a point of Stamina (Forever.PetScaling's share) over 904 and 1757 of their own; ours had 769 and
-- 1709. Read before the hotfix of 8 December 2026, whose +25% comes on top (Pet::FOREVER_PET_HEALTH_MOD). Only level 60 is measured: levels 51 to
-- 59 rise evenly from the old values at 50 (INFERRED). Safe to run again.
UPDATE `pet_levelstats` SET `hp` = CASE `level` WHEN 51 THEN 763 WHEN 52 THEN 778 WHEN 53 THEN 794 WHEN 54 THEN 810 WHEN 55 THEN 826 WHEN 56 THEN 841 WHEN 57 THEN 857 WHEN 58 THEN 873 WHEN 59 THEN 888 WHEN 60 THEN 904 END WHERE `creature_entry` = 416 AND `level` BETWEEN 51 AND 60;
UPDATE `pet_levelstats` SET `hp` = CASE `level` WHEN 51 THEN 1288 WHEN 52 THEN 1335 WHEN 53 THEN 1385 WHEN 54 THEN 1434 WHEN 55 THEN 1485 WHEN 56 THEN 1536 WHEN 57 THEN 1590 WHEN 58 THEN 1644 WHEN 59 THEN 1700 WHEN 60 THEN 1757 END WHERE `creature_entry` = 1863 AND `level` BETWEEN 51 AND 60;
UPDATE `pet_levelstats` SET `hp` = CASE `level` WHEN 51 THEN 1288 WHEN 52 THEN 1335 WHEN 53 THEN 1385 WHEN 54 THEN 1434 WHEN 55 THEN 1485 WHEN 56 THEN 1536 WHEN 57 THEN 1590 WHEN 58 THEN 1644 WHEN 59 THEN 1700 WHEN 60 THEN 1757 END WHERE `creature_entry` = 185317 AND `level` BETWEEN 51 AND 60;
