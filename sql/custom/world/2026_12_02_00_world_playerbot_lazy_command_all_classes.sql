-- WoW Forever Bots: help for the player command .playerbot lazy, which plays every class since 0.1.40 (the 2026_10_17 row still said
-- "Warlock only" and had no role word).
DELETE FROM `command` WHERE `name` = 'playerbot lazy';
INSERT INTO `command` (`name`, `help`) VALUES
('playerbot lazy', 'Syntax: .playerbot lazy [dps|tank|heal]\nCasts the next spell of your one-button rotation on your target, one spell per press, in combat too. Every class: the role of your spec, or the role given (heal: the group member in reach who needs it most; tank: stance or form, taunt, threat). Warlocks keep their own rotation (dots, curse, Shadow Bolt, Life Tap, Death Coil). Out of combat with nothing selected a press keeps your self buffs up. Bind "Lazy key", "Lazy key: heal" and "Lazy key: tank" in the WoW Forever Bots add-on and press again for every cast.');
