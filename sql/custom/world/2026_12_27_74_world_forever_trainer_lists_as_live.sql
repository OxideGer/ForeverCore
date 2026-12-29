-- Profession trainers against the trainer windows players opened on live: what 2026_12_27_44 (services-1225) leaves over.
-- Source: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (trainer windows, builds 70205-71619).
-- Safe to run again, before or after 2026_12_27_44.

-- Tel'Athir is an alchemist only
DELETE FROM `trainer_spell` WHERE `TrainerId`=1005500 AND `ReqSkillLine`=182;
-- First-step alchemists do not teach Elixir of Lesser Fortitude
DELETE FROM `trainer_spell` WHERE `TrainerId` IN (1003184,1003603,1005500,1011044,1011046) AND `SpellId`=3450;
-- Serge Hinott also has the dye
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002391 AND `SpellId`=1249631;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`VerifiedBuild`) VALUES (1002391,1249631,1500,171,120,0);
-- Othesia Evengale teaches the second step (skill 150), the same list as Me'lynn (4159)
UPDATE `creature_trainer` SET `TrainerID`=1004159 WHERE `CreatureID`=252380 AND `TrainerID`=388;
