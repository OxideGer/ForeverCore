-- From PlayDargoon (Sakhwoow/WoWForever 2046998, GPL-2.0). Safe to run again.
SET NAMES utf8mb4;

-- Quest givers that also sell, without the gossip flag: the client talks to them with CMSG_QUESTGIVER_HELLO, the server answers with the quest
-- window only and the "I want to browse your goods" option is never sent, so the goods can not be bought (forum topic 942: Shandrina 3955 and
-- the Expert Cookbook 16072). All 18 entries below already have a gossip menu with a vendor option and a vendor list.
-- Only adds the flag (UNIT_NPC_FLAG_GOSSIP = 1). Rollback: UPDATE `creature_template` SET `npcflag` = `npcflag` & ~1 WHERE `entry` IN (same list).
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` IN
(167, 955, 956, 1325, 1698, 2366, 2687, 3546, 3621, 3682, 3955, 3970, 4877, 4883, 6777, 8508, 8679, 264078);
