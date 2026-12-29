-- Set bonuses and item procs that fired at the wrong moment or far too often.
--   1324298 Krol'dok Resolve (Krol'dok Battlegear, 4 pieces): "Chance on block to heal". It healed on every hit taken. Live heals on blocked
--           hits only, on nearly every block, at most once a second (112,573 blocks counted: wowsims/forever docs/evidence/EV-0160).
--   26128   Enigma Resist Bonus (Enigma Vestments, 5 pieces): "when one of your spells is resisted". It fired on every spell that landed and
--           never on a resist.
--   450625  Crusader's Wrath (Lightforge Armor): 1 a minute (ours 0.9). 1309550 Claymore of Two Moons 280080: 1.95 a minute (EV-0163, 1,539 procs;
--           ours 1.35 came from its first count).
--   The client gives these five a 100 % chance although the text says "chance"; on live that column only means "no chance stated" (EV-0115), so
--   ours fired on every hit. No live rate is known, the values are INFERRED from comparable items that were counted:
--   1302341 Carve Mind (Mind Carver 18396) 1 a minute, 1294064 Rock Sentinel (Rock Sentinel Slicer 274430) 10 % of healing spells,
--   1294530 Incinerator (wand 9483) 4 a minute as the wand Firebelcher, 1317039 Now you're making me angry (Partners in Crime, 2 pieces)
--   1 a minute, 1321587 Rotmending (Rotmender's Raiment, 5 pieces) 10 % of healing spells.
--   21970   Mark of the Chosen: all stats +21 as the live client says; the vanilla value 25 is taken out.
-- Rates: wowsims/forever (MIT, https://github.com/wowsims/forever). Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` IN (1324298,26128,1302341,1294064,1294530,1317039,1321587);
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1324298,0,0,0,0,0,0,0,0,7,2,0x40,0,0,0,100,0,0),
(26128,0,0,0,0,0,0,0,0,7,2,0xC,0,0,0,100,0,0),
(1302341,0,0,0,0,0,0,0,0,1,2,0,0,0,1,0,0,0),
(1294064,0,0,0,0,0,0,0,0,2,2,0,0,0,0,10,0,0),
(1294530,0,0,0,0,0,0,0,0,1,2,0,0,0,4,0,0,0),
(1317039,0,0,0,0,0,0,0,0,1,2,0,0,0,1,0,0,0),
(1321587,0,0,0,0,0,0,0,0,2,2,0,0,0,0,10,0,0);
UPDATE `spell_proc` SET `ProcsPerMinute`=1 WHERE `SpellId`=450625;
UPDATE `spell_proc` SET `ProcsPerMinute`=1.95 WHERE `SpellId`=1309550;
DELETE FROM `classic_spell_value` WHERE `spell_id`=21970;
