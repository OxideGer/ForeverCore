-- Master Elemental Shaper Krixix (Blackwing Lair): under Mind Control his action bar holds the spell that teaches Smelt Elementium.
-- The spell itself is in hotfixes 2026_12_25_57.
DELETE FROM `creature_template_spell` WHERE `CreatureID`=14401 AND `Index`=0;
INSERT INTO `creature_template_spell` (`CreatureID`,`Index`,`Spell`,`VerifiedBuild`) VALUES (14401,0,22968,0);
