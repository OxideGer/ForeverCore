-- Emberstrife (10321): the charm bar the Orb of Draconic Energy gives the player has no Flames of the Black Flight.
-- Seal of Ascension (4743) says: weaken Emberstrife, place the Unforged Seal (16057 puts down GO 175321), take him over
-- with the Orb (16053, only below 10 % health) and force the Flames of the Black Flight (16054) on the seal. 16054 needs
-- the seal as its spell focus (683), puts down the Forged Seal chest 175322 (loot 12731 = item 12324 for the quest) and
-- despawns the unforged one. A possessed creature's bar is its creature_template_spell rows; ours held only Flame Breath,
-- Frenzy and 40504 (not in this client), so nobody could forge the seal and the Upper Blackrock Spire key chain stopped
-- here. Bar as VMaNGOS 1.12 creature_charm_spells 10321: slot 0 Flames of the Black Flight, 1 Flame Breath, 2 Frenzy.
DELETE FROM `creature_template_spell` WHERE `CreatureID` = 10321;
INSERT INTO `creature_template_spell` (`CreatureID`, `Index`, `Spell`, `VerifiedBuild`) VALUES
(10321, 0, 16054, 0),
(10321, 1, 9573, 0),
(10321, 2, 8269, 0);

-- Ratchet (3502), Gadgetzan (9460) and Everlook (11190) Bruisers: their ScriptName npc_guard_generic takes them over, so
-- their SmartAI rows never run and the guard script casts from creature_template_spell. That row is 38661, a Net that
-- does not exist in this client, so they never net anyone. VMaNGOS 1.12 gives all four goblin bruisers GuardAI with
-- spell list 35020: Net 12024 on the victim. The Booty Bay Bruiser (4624) already has 12024.
UPDATE `creature_template_spell` SET `Spell` = 12024, `VerifiedBuild` = 0 WHERE `CreatureID` IN (3502, 9460, 11190) AND `Index` = 0 AND `Spell` = 38661;
