-- WoW Forever: class threat as measured on live (wowsims/forever, MIT, docs/evidence, notes named per line).
-- flatMod is threat beside the damage, pctMod scales the threat of the damage; both take the stance, form and threat auras.
-- Safe to run again.
DELETE FROM `spell_threat` WHERE `entry` IN (6673,5242,6192,11549,11550,11551,25289, 5308,20658,20660,20661,20662,20647, 11567, 23925, 676,
  1160,6190,11554,11555,11556, 99,1735,9490,9747,9898, 24394,24640, 8092, 15430,15431,27799,27800,27801, 6371,6372,10460,10461);
INSERT INTO `spell_threat` (`entry`, `flatMod`, `pctMod`, `apPctMod`) VALUES
-- Battle Shout: no threat (ranks 1, 2, 4, 5: EV-0043; rank 6: EV-0220; ranks 3 and 7 INFERRED); vanilla 1 ... 60
(6673, 0, 1, 0), (5242, 0, 1, 0), (6192, 0, 1, 0), (11549, 0, 1, 0), (11550, 0, 1, 0), (11551, 0, 1, 0), (25289, 0, 1, 0),
-- Execute: 1.25 x its damage (EV-0220); 20647 is the spell that deals it
(5308, 0, 1.25, 0), (20658, 0, 1.25, 0), (20660, 0, 1.25, 0), (20661, 0, 1.25, 0), (20662, 0, 1.25, 0), (20647, 0, 1.25, 0),
-- Heroic Strike rank 8: damage + 145 (EV-0050); Shield Slam rank 4: damage + 254 (EV-0050)
(11567, 145, 1, 0), (23925, 254, 1, 0),
-- Disarm: none (EV-0220); vanilla 99
(676, 0, 1, 0),
-- Demoralizing Shout: only the threat effect the client states (43 + 0.8 a level at rank 5, on every target; EV-0220). The vanilla rows
-- added the same number once more. Demoralizing Roar, Intimidation and Scorpid Poison state theirs the same way (INFERRED)
(1160, 0, 1, 0), (6190, 0, 1, 0), (11554, 0, 1, 0), (11555, 0, 1, 0), (11556, 0, 1, 0),
(99, 0, 1, 0), (1735, 0, 1, 0), (9490, 0, 1, 0), (9747, 0, 1, 0), (9898, 0, 1, 0), (24394, 0, 1, 0), (24640, 0, 1, 0),
-- Mind Blast rank 1: its damage threatens like the other ranks' (its multiplier was 0)
(8092, 40, 1, 0),
-- Holy Nova ranks 2 to 6: "These effects cause no threat", the damage too; only rank 1 had it. Healing Stream ranks 2 to 5: as rank 1
(15430, 0, 0, 0), (15431, 0, 0, 0), (27799, 0, 0, 0), (27800, 0, 0, 0), (27801, 0, 0, 0),
(6371, 0, 0, 0), (6372, 0, 0, 0), (10460, 0, 0, 0), (10461, 0, 0, 0);
