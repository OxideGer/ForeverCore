-- Swamp of Sorrows, the Harborage (row 838): a Draenei Exile from the restored data (guid 20033801) stood 0.4 yd from Pelluk
-- (254770, same model), so two draenei were drawn inside each other. Pelluk takes that spot; the extra exile goes.
-- Factions checked against live (EG Link, 1.60.1.71346): Draenei Exile neutral to Horde, Pelluk friendly, as here.
DELETE FROM `creature_addon` WHERE `guid` = 20033801;
DELETE FROM `creature` WHERE `guid` = 20033801 AND `id` = 11198;
