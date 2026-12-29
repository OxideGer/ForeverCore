-- The Steamwheedle Port (Tanaris) <-> Powderfuse Port (Riverglades) boat is "Seawarder" 630567 on live, on the same client path 11391.
-- Source: EG Link live data 70862 (template already imported by 2026_11_11_12). 2026_10_27_93 had to make a stand-in (900002,
-- "Boat (Steamwheedle Port - Powderfuse Port)") before any live data had the boat; the route stays the same, only the ship is now
-- the live one (live name and entry for players and bots). Re-runnable.
DELETE FROM `transports` WHERE `guid` = 59 OR `entry` IN (900002, 630567);
INSERT INTO `transports` (`guid`, `entry`, `name`, `phaseUseFlags`, `phaseid`, `phasegroup`, `ScriptName`) VALUES
(59, 630567, 'Steamwheedle Port, Tanaris and Powderfuse Port, Riverglades ("Seawarder")', 0, 0, 0, '');

-- same template extras as every other boat (flags 40 = NODESPAWN | TRANSPORT)
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (900002, 630567);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`) VALUES (630567, 0, 40);

-- the stand-in is no longer used anywhere
DELETE FROM `gameobject_template` WHERE `entry` = 900002;
