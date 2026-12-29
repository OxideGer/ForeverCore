-- Scourge Invasion: Ghoul Berserker (16141) and Spirit of the Damned (16379) had only a retail model in creature_template_model
-- (24993 / 61322, not in the 1.60 client), so the server could not create them ("has no model defined") and the invasion's
-- ghouls and spirits never appeared. Live WoW Forever has no data for them (no Scourge Invasion seen in EG Link 71619), so the
-- models are the vanilla ones from VMaNGOS 1.12 (creature_template display_id1, creature_display_info_addon); both displays are
-- in the 1.60 client (CreatureDisplayInfo 71346: 10627 ghoul model 45, 16170 spirit model 2258).
-- Safe to run again.
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (16141,16379);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(16141,0,10627,1,1,0),
(16379,0,16170,1,1,0);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(10627,0.7995,2.25,0,0),
(16170,2,3,0,0);
