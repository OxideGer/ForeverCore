-- Classic 1.60 (WoW Forever): Krol'dok Stronghold's two locked gates, as live has them: closed and locked when the group comes
-- in (every capture of the 5-8 Dec runs). Live shows the Guard Tower Portcullis open only once Twilight Commander Zarmok is
-- dead (two instances: closed after Grox alone and after a Zarmok wipe, open after his kill), and the Krol'dok Gate shut in
-- every capture up to Overlord Mugg's fight. What opens them on live is not in the captures, so the instance script opens the
-- portcullis when Zarmok dies and the gate when Mugg dies (INFERRED). Neither stands on the way to a boss: live groups
-- reached all six with both closed. Gameobject guids 48209900/48209901. Safe to run again.
DELETE FROM `gameobject` WHERE `guid` IN (48209900,48209901);
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (701656,701671);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (701656,0,34),(701671,0,34); -- live: locked, no despawn
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`) VALUES (48209900,701656,3039,0,0,'1,201',0,0,0,-1,-7539.066,-4137.533,153.146,4.5379,0,0,0.766044,-0.642789,7200,255,1,0);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`) VALUES (48209901,701671,3039,0,0,'1,201',0,0,0,-1,-7040.560,-4376.530,211.394,2.2689,0,0,0.906307,0.422619,7200,255,1,0);
