-- owc-1225n r2: follow-up to 2026_12_28_22.
-- Scarlet Monastery Cathedral Door: back to closed. It opens by a lever, so a capture that shows it open
-- only means someone had pulled the lever; it is not open for everyone.
UPDATE `gameobject` SET `state`=1 WHERE `guid`=30015012 AND `id`=101850;
-- Guard Tower Portcullis 649266 and Door 702373 (added in _22): every live sighting (45 and 46, all captures) shows
-- them closed and locked (flags 0x22 = locked + no despawn), the same as their spawns now. Add the live flags.
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`,`mingold`,`maxgold`,`artkit0`,`artkit1`,`artkit2`,`artkit3`,`artkit4`,`WorldEffectID`,`AIAnimKitID`) VALUES
(649266,0,34,0,0,0,0,0,0,0,0,0),
(702373,0,34,0,0,0,0,0,0,0,0,0)
ON DUPLICATE KEY UPDATE `flags`=34;
