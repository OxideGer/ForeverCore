-- Mana Tide Totem rank 4 (1325256) gave no mana: the totems of ranks 1 to 3 (10467, 11100, 11101) carry their aura (16191, 17355, 17360) in
-- creature_template_spell, the "Mana Tide Totem IV" it summons (277993) had none. 1325257 is the live client's rank 4 aura (363 mana every 3 s).
-- Seen in hy_council cou30 (31 Dec 2026): the totem stood in all three fights and not one healer got mana from it.
DELETE FROM `creature_template_spell` WHERE `CreatureID`=277993 AND `Index`=0;
INSERT INTO `creature_template_spell` (`CreatureID`,`Index`,`Spell`,`VerifiedBuild`) VALUES
(277993,0,1325257,0);
