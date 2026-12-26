-- Hyjal Summit (raid 2981): five fights move from INFERRED spots to the ones a live player showed.
-- Source: ggwez (ForeverCore Discord, 24 Dec 2026), .gps of each boss on the right spot, https://imgur.com/a/CliZHxi, and the world
-- first video https://www.youtube.com/watch?v=x1_Rr0X6v10 (Nythus is fought in The Rootspire, beside the council's platform).
-- Checked offline on the 2981 navmesh: every spot but Nythus' has a floor and is connected with the way in.
-- INFERRED: Sylvestris 3.5 yd beside Stormwraith and Ala'ro 10 yd beside Minderel (as before).
-- Nythus: .gps of the same player at the right spot, over the gap in front of the council's platform. The floor of the gap is 23 yd
-- lower and not connected, so he hangs there and keeps his place (static flag SESSILE, 0x100: no gravity, rooted; INFERRED). The
-- platform's edge is 12-13 yd away, within his reach. He is not attackable before the council is dead
-- (classic_instance_forever_raids.cpp).
-- Nythus was also invisible: his borrowed display 114765 is the one of "Invisible Stalker" (273164). His own is 137726 (Wowhead,
-- npc=250078, model viewer; CreatureDisplayInfo 1.60.1.71542: model 16608, scale 8.5). Its radius and reach are INFERRED, as for
-- another large dragon boss (Malygos 2 / 20).
-- NOT changed: Kathris (reported at -5366.36 3700.36 373.41) and Gharalis (-4909.55 4408.93 446.62). Their live rooms are in the
-- caves under the raid, which the navmesh does not connect with the way in, so bots could not follow. The Wild King stays too:
-- the portal to the Pinnacle of the Dream is missing.
-- Safe to run again (absolute values).
UPDATE `creature` SET `position_x` = -5056.84, `position_y` = 3846.96, `position_z` = 1190.82, `orientation` = 1.3135 WHERE `guid` = 48181004 AND `id` = 250071; -- Stormwraith
UPDATE `creature` SET `position_x` = -5056.84, `position_y` = 3843.46, `position_z` = 1190.82, `orientation` = 1.3135 WHERE `guid` = 48181003 AND `id` = 257638; -- Sylvestris Dusksong
UPDATE `creature` SET `position_x` = -5314.69, `position_y` = 5006.17, `position_z` = 1251.75, `orientation` = 4.7646 WHERE `guid` = 48181005 AND `id` = 249787; -- Anara Chillwind
UPDATE `creature` SET `position_x` = -5677.37, `position_y` = 5157.81, `position_z` = 1334.5, `orientation` = 6.1437 WHERE `guid` = 48181006 AND `id` = 253861; -- Elder Minderel
UPDATE `creature` SET `position_x` = -5667.37, `position_y` = 5157.81, `position_z` = 1334.5, `orientation` = 3.1416 WHERE `guid` = 48182206 AND `id` = 250073; -- Ala'ro
UPDATE `creature` SET `position_x` = -5571.05, `position_y` = 5373.76, `position_z` = 1411.12, `orientation` = 4.8097 WHERE `guid` = 48181007 AND `id` = 250074; -- Tracker Stillwind
UPDATE `creature` SET `position_x` = -5047.905, `position_y` = 5062.008, `position_z` = 1045.889, `orientation` = 4.6248 WHERE `guid` = 48181014 AND `id` = 250078; -- Nythus the Dreambound

DELETE FROM `creature_model_info` WHERE `DisplayID` = 137726;
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(137726, 2, 20, 0, 0);
UPDATE `creature_template_model` SET `CreatureDisplayID` = 137726 WHERE `CreatureID` = 250078 AND `Idx` = 0;
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x100 WHERE `Entry` = 250078;
