-- Hyjal Summit (raid 2981): the Wild King (Valdrus Blackthorne 250079) wears his own live models in his four forms. The forms (transform auras of
-- 1268774, 1268815, 1268826, 1269150) take the model of these creatures; they had old stand-ins from 2026_12_17_81, much too small.
-- Source of the displays: https://www.wowhead.com/forever/npc=256409, 256411, 256412, 256466 (read 31 Dec 2026). All four are in the client, each with
-- a model of its own and its own size there (about 5, 6, 12 and 7 yd tall at scale 1).
-- INFERRED: DisplayScale 1 (no source gives it) and the combat reach: he keeps the 4.05 yd he has as a man. Safe to run again.
UPDATE `creature_template_model` SET `CreatureDisplayID` = 139553, `DisplayScale` = 1 WHERE `CreatureID` = 256409 AND `Idx` = 0; -- Dread Raven Form
UPDATE `creature_template_model` SET `CreatureDisplayID` = 139559, `DisplayScale` = 1 WHERE `CreatureID` = 256411 AND `Idx` = 0; -- Spider Form
UPDATE `creature_template_model` SET `CreatureDisplayID` = 139561, `DisplayScale` = 1 WHERE `CreatureID` = 256412 AND `Idx` = 0; -- Thunder Lizard Form
UPDATE `creature_template_model` SET `CreatureDisplayID` = 139660, `DisplayScale` = 1 WHERE `CreatureID` = 256466 AND `Idx` = 0; -- Wild Form
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (139553,139559,139561,139660);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(139553,1,4.05,0,0),
(139559,1,4.05,0,0),
(139561,1,4.05,0,0),
(139660,1,4.05,0,0);
