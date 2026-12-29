-- Spawns put back by world 2026_11_05_99 (Forever data restore, retail rows) that our vanilla scripts summon themselves. VMaNGOS
-- has none of them in its spawn tables. Safe to run again.
-- Naxxramas: Thaddius summons Stalagg, Feugen and both Tesla Coils on every reset (classic_boss_thaddius), so there were two of
-- each, and the extra pair was not on his list. Loatheb's eye stalks in the tunnel are summoned one by one by his script
-- (classic_boss_loatheb); the 20 static ones stood there at once.
DELETE FROM `creature` WHERE `map` = 533 AND `id` IN (15929,15930) AND `guid` IN (1592900,1593000);
DELETE FROM `creature` WHERE `map` = 533 AND `id` = 16218 AND `guid` IN (1621800,1621801);
DELETE FROM `creature` WHERE `map` = 533 AND `id` = 16236 AND `guid` BETWEEN 1623600 AND 1623619;
-- Stratholme: The Unforgiven and his four Vengeful Phantoms are summoned by the instance script when players come near
-- (classic_instance_stratholme); the static five were a second boss and four more adds on the same spot.
DELETE FROM `creature` WHERE `map` = 329 AND `id` = 10516 AND `guid` = 1051600;
DELETE FROM `creature` WHERE `map` = 329 AND `id` = 10387 AND `guid` BETWEEN 1038700 AND 1038703;
-- Blackrock Depths: the Shadowforge Lock portrait summons ONE Dark Keeper nameplate, the clue to which keeper holds the key
-- (classic_blackrock_depths); all six stood there from the start, so the clue said nothing.
DELETE FROM `gameobject` WHERE `map` = 230 AND `id` BETWEEN 164820 AND 164825 AND `guid` IN (16482000,16482100,16482200,16482300,16482400,16482500);
