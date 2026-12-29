-- Creatures shrug off (or take) control effects the way the official realm's do: 50 live captures (Dec 1-16 dumps and
-- uploaded captures), every player spell that landed on or was refused by a creature (SMSG_SPELL_GO hit/miss lists). An
-- 'immune' answer cannot come from chance (creatures have no diminishing returns here), so one refused cast is proof;
-- one cast that landed proves the creature is not immune. Only mechanics live tested are changed.
-- Forever dungeon bosses (Krol'dok, Shaper's Terrace, Excavation, Alcaz, Blackmaw) had no immunities at all; live
-- refuses stuns on all of them (and slows/roots on the Krol'dok ones where tried). Bleeds: elementals/spirits live refuses.
-- Removed where live landed the effect on our immune creature. Safe to run again.
-- Nar'gurk 258964: immune to stun+snare (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5258964,0,0,0,'','',0,0,'Nar''gurk (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|6144 WHERE `ID`=5258964;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5258964 WHERE `entry`=258964 AND `CreatureImmunitiesId` IN (0,5258964);
-- Slavecrusher Grox 258966: immune to stun+snare+root (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5258966,0,0,0,'','',0,0,'Slavecrusher Grox (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|6272 WHERE `ID`=5258966;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5258966 WHERE `entry`=258966 AND `CreatureImmunitiesId` IN (0,5258966);
-- Overlord Mugg 258968: immune to stun+root (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5258968,0,0,0,'','',0,0,'Overlord Mugg (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4224 WHERE `ID`=5258968;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5258968 WHERE `entry`=258968 AND `CreatureImmunitiesId` IN (0,5258968);
-- Twilight Commander Zarmok 258972: immune to stun+snare+root (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5258972,0,0,0,'','',0,0,'Twilight Commander Zarmok (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|6272 WHERE `ID`=5258972;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5258972 WHERE `entry`=258972 AND `CreatureImmunitiesId` IN (0,5258972);
-- War Handler Ashka 259281: immune to stun+snare (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5259281,0,0,0,'','',0,0,'War Handler Ashka (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|6144 WHERE `ID`=5259281;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5259281 WHERE `entry`=259281 AND `CreatureImmunitiesId` IN (0,5259281);
-- Snarlfang 259283: immune to snare (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5259283,0,0,0,'','',0,0,'Snarlfang (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|2048 WHERE `ID`=5259283;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5259283 WHERE `entry`=259283 AND `CreatureImmunitiesId` IN (0,5259283);
-- Terrorhowl 259285: immune to snare (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5259285,0,0,0,'','',0,0,'Terrorhowl (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|2048 WHERE `ID`=5259285;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5259285 WHERE `entry`=259285 AND `CreatureImmunitiesId` IN (0,5259285);
-- Titanosaur 253201: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5253201,0,0,0,'','',0,0,'Titanosaur (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5253201;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5253201 WHERE `entry`=253201 AND `CreatureImmunitiesId` IN (0,5253201);
-- Nanaya 261809: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5261809,0,0,0,'','',0,0,'Nanaya (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5261809;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5261809 WHERE `entry`=261809 AND `CreatureImmunitiesId` IN (0,5261809);
-- Tor'Rel 261811: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5261811,0,0,0,'','',0,0,'Tor''Rel (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5261811;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5261811 WHERE `entry`=261811 AND `CreatureImmunitiesId` IN (0,5261811);
-- Thunderhoof 261812: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5261812,0,0,0,'','',0,0,'Thunderhoof (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5261812;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5261812 WHERE `entry`=261812 AND `CreatureImmunitiesId` IN (0,5261812);
-- Cinder 261974: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5261974,0,0,0,'','',0,0,'Cinder (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5261974;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5261974 WHERE `entry`=261974 AND `CreatureImmunitiesId` IN (0,5261974);
-- Relic Guardian 260326: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5260326,0,0,0,'','',0,0,'Relic Guardian (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5260326;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5260326 WHERE `entry`=260326 AND `CreatureImmunitiesId` IN (0,5260326);
-- Overseer Wrex 255391: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5255391,0,0,0,'','',0,0,'Overseer Wrex (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5255391;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5255391 WHERE `entry`=255391 AND `CreatureImmunitiesId` IN (0,5255391);
-- Blazeroar 255702: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5255702,0,0,0,'','',0,0,'Blazeroar (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5255702;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5255702 WHERE `entry`=255702 AND `CreatureImmunitiesId` IN (0,5255702);
-- The Questioner 256236: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5256236,0,0,0,'','',0,0,'The Questioner (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5256236;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5256236 WHERE `entry`=256236 AND `CreatureImmunitiesId` IN (0,5256236);
-- Katerina the Cleaner 257016: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5257016,0,0,0,'','',0,0,'Katerina the Cleaner (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5257016;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5257016 WHERE `entry`=257016 AND `CreatureImmunitiesId` IN (0,5257016);
-- Blackmaw Behemoth 247207: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5247207,0,0,0,'','',0,0,'Blackmaw Behemoth (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5247207;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5247207 WHERE `entry`=247207 AND `CreatureImmunitiesId` IN (0,5247207);
-- Varrox Bleakhoof 247234: immune to stun (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5247234,0,0,0,'','',0,0,'Varrox Bleakhoof (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5247234;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5247234 WHERE `entry`=247234 AND `CreatureImmunitiesId` IN (0,5247234);
-- Molten Servitor 255366: immune to bleed (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5255366,0,0,0,'','',0,0,'Molten Servitor (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5255366;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5255366 WHERE `entry`=255366 AND `CreatureImmunitiesId` IN (0,5255366);
-- Ethereal Bear 249065: immune to bleed (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5249065,0,0,0,'','',0,0,'Ethereal Bear (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5249065;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5249065 WHERE `entry`=249065 AND `CreatureImmunitiesId` IN (0,5249065);
-- Ethereal Wolf 249061: immune to bleed (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5249061,0,0,0,'','',0,0,'Ethereal Wolf (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5249061;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5249061 WHERE `entry`=249061 AND `CreatureImmunitiesId` IN (0,5249061);
-- Harvest Sentry 272228: immune to bleed (live).
INSERT IGNORE INTO `creature_immunities` (`ID`,`SchoolMask`,`DispelTypeMask`,`MechanicsMask`,`Effects`,`Auras`,`ImmuneAoE`,`ImmuneChain`,`Comment`) VALUES (5272228,0,0,0,'','',0,0,'Harvest Sentry (live)');
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5272228;
UPDATE `creature_template` SET `CreatureImmunitiesId`=5272228 WHERE `entry`=272228 AND `CreatureImmunitiesId` IN (0,5272228);
-- Spectral Stalker 16093: also immune to bleed (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5016093;
-- Spirit of Kolk 12240: also immune to bleed (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|32768 WHERE `ID`=5012240;
-- Skeletal Warder 785: also immune to snare (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|2048 WHERE `ID`=5000785;
-- Charlga Razorflank 4421: also immune to stun (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|4096 WHERE `ID`=5004421;
-- Plaguemaw the Rotting 7356: also immune to root (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|128 WHERE `ID`=5007356;
-- Rumbling Exile 2592: also immune to root (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|128 WHERE `ID`=5002592;
-- Doctor Theolen Krastinov 11261: also immune to disarm (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|8 WHERE `ID`=5011261;
-- Tinkerer Gizlock 13601: also immune to silence (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|512 WHERE `ID`=5013601;
-- Commander Duffy 13319: also immune to charm (live).
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`|2 WHERE `ID`=5013319;
-- Ras Frostwhisper 10508: live lands silence on it, so it is not immune.
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`&~512 WHERE `ID`=5010508;
-- Boiling Elemental 10757: live lands fear on it, so it is not immune.
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`&~32 WHERE `ID`=5010757;
-- Primordial Behemoth 12206: live lands snare on it, so it is not immune.
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`&~2048 WHERE `ID`=5012206;
-- Ghostly Raider 11686: live lands disorient on it, so it is not immune.
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`&~4 WHERE `ID`=5011686;
-- Ghostly Marauder 11687: live lands disorient on it, so it is not immune.
UPDATE `creature_immunities` SET `MechanicsMask`=`MechanicsMask`&~4 WHERE `ID`=5011687;
-- Not tameable on live (live creature query flags): Bloodshot 11614 and Great Wavethrasher 6349 carried the tameable type
-- flag from the retail import.
UPDATE `creature_template_difficulty` SET `TypeFlags`=`TypeFlags`&~1 WHERE `Entry` IN (11614,6349) AND `DifficultyID`=0;
