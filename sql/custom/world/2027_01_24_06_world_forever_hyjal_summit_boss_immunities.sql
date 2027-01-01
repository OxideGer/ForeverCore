-- Hyjal Summit (raid 2981): the bosses had no immunity at all, so players' stuns, fears and silences landed on them. In a fight on
-- 31 Dec 2026 Old Gloomlurker lost two of his four Mist-Forgotten Horrors, because he was stunned when he should have called them.
-- Same gap as the Forever dungeon bosses (updates/world 2026_12_31_98: the official realm refuses stuns on all of them). There are no
-- live captures of the Hyjal bosses, so the mask is INFERRED: 1234599606 (0x49967EB6), the one most raid bosses in our data have (charm,
-- disorient, distract, fear, root, silence, sleep, snare, stun, freeze, knockout, polymorph, banish, shackle, turn, horror, daze, sap).
-- Interrupts (mechanic 26) still work, and so do bleeds, disarm and taunt. One row per boss (5000000 + entry), so that a live capture can correct
-- a single one later. Ala'ro 250073 is the friendly one the raid heals and gets none. Safe to run again.
DELETE FROM `creature_immunities` WHERE `ID` IN (5249787,5249790,5250070,5250071,5250074,5250075,5250076,5250077,5250078,5250079,5250080,5250081,5250082,5250083,5250084,5250085,5253861,5254472,5257638,5261790);
INSERT INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES
(5249787,0,0,1234599606,'','',0,0,'Anara Chillwind (raid boss, INFERRED)'),
(5249790,0,0,1234599606,'','',0,0,'Bandalar (raid boss, INFERRED)'),
(5250070,0,0,1234599606,'','',0,0,'Old Gloomlurker (raid boss, INFERRED)'),
(5250071,0,0,1234599606,'','',0,0,'Stormwraith (raid boss, INFERRED)'),
(5250074,0,0,1234599606,'','',0,0,'Tracker Stillwind (raid boss, INFERRED)'),
(5250075,0,0,1234599606,'','',0,0,'Gharalis the Abyssal (raid boss, INFERRED)'),
(5250076,0,0,1234599606,'','',0,0,'Ancient of Decay (raid boss, INFERRED)'),
(5250077,0,0,1234599606,'','',0,0,'Kathris the Haunted (raid boss, INFERRED)'),
(5250078,0,0,1234599606,'','',0,0,'Nythus the Dreambound (raid boss, INFERRED)'),
(5250079,0,0,1234599606,'','',0,0,'Valdrus Blackthorne (raid boss, INFERRED)'),
(5250080,0,0,1234599606,'','',0,0,'Basaltus (raid boss, INFERRED)'),
(5250081,0,0,1234599606,'','',0,0,'Vaelorian (raid boss, INFERRED)'),
(5250082,0,0,1234599606,'','',0,0,'Elder Sendariel (raid boss, INFERRED)'),
(5250083,0,0,1234599606,'','',0,0,'Lady Starsong (raid boss, INFERRED)'),
(5250084,0,0,1234599606,'','',0,0,'Baelin Ashleaf (raid boss, INFERRED)'),
(5250085,0,0,1234599606,'','',0,0,'Mave Whisperwind (raid boss, INFERRED)'),
(5253861,0,0,1234599606,'','',0,0,'Elder Minderel (raid boss, INFERRED)'),
(5254472,0,0,1234599606,'','',0,0,'Kathris (spirit) (raid boss, INFERRED)'),
(5257638,0,0,1234599606,'','',0,0,'Sylvestris Dusksong (raid boss, INFERRED)'),
(5261790,0,0,1234599606,'','',0,0,'Astraea (raid boss, INFERRED)');
UPDATE `creature_template` SET `CreatureImmunitiesId` = 5000000 + `entry` WHERE `entry` IN (249787,249790,250070,250071,250074,250075,250076,250077,250078,250079,250080,250081,250082,250083,250084,250085,253861,254472,257638,261790) AND `CreatureImmunitiesId` IN (0, 5000000 + `entry`);
