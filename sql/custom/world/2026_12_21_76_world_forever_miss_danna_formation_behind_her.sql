-- Stormwind: Miss Danna's pupils walk BEHIND her, as in VMaNGOS 1.12. 2026_12_21_75 copied the VMaNGOS angles converted to degrees,
-- but the two cores count the angle from opposite sides: VMaNGOS 0 = in front of the leader, our FormationMovementGenerator turns the
-- stored angle by 180 degrees first (CreatureGroup::LeaderStartedMoving, angle + pi), so a stored 0 is directly behind her. With
-- the old values the pupils aimed for a half circle in FRONT of her. Each angle is turned by 180 degrees; distance and groupAI stay.
-- Safe to run again (sets the values by member).
UPDATE `creature_formations` SET `angle`=89.86  WHERE `leaderGUID`=20084028 AND `memberGUID`=20087089;  -- Steven
UPDATE `creature_formations` SET `angle`=49.18  WHERE `leaderGUID`=20084028 AND `memberGUID`=20087091;  -- Andi
UPDATE `creature_formations` SET `angle`=20.54  WHERE `leaderGUID`=20084028 AND `memberGUID`=20087092;  -- Pat
UPDATE `creature_formations` SET `angle`=359.91 WHERE `leaderGUID`=20084028 AND `memberGUID`=20087088;  -- Mikey
UPDATE `creature_formations` SET `angle`=323.24 WHERE `leaderGUID`=20084028 AND `memberGUID`=20087023;  -- Geoff
UPDATE `creature_formations` SET `angle`=294.59 WHERE `leaderGUID`=20084028 AND `memberGUID`=20087090;  -- Twain
UPDATE `creature_formations` SET `angle`=269.95 WHERE `leaderGUID`=20084028 AND `memberGUID`=20087082;  -- Jimmy
