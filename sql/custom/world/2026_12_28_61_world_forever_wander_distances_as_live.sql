-- WoW Forever: how far creatures wander from their spot, as live has it (34 live capture sessions).
-- For 287 wandering creatures, at least two separate live creatures of the spawn were watched for 6 or more walks each, and they agree
-- (largest and smallest radius within a factor of 1.6). The live radius is the 90th percentile of their walk ends around their own centre;
-- our random movement picks a distance between 0.1 and wander_distance, so wander_distance = radius / 0.92, rounded, here from 1 to 24 yd.
-- Only spawns that differ by more than 2 yd and 40 % change. Most of ours came from 1.12 data as a flat 5 or 10 (live: 8-17 on those);
-- some camp creatures barely shuffle on live and get 1-3. Spawns live never saw move often enough, rares, elites, pooled, event and
-- formation spawns, and every spawn a kit changed today keep their value.
-- Also Young Black Bear 20003586 stands still on live (4 sessions watched it for 30 s to 5 min, no move) and so stands still here.
-- Every line is guarded on the old value. Undo: ow8-1225-UNDO-2026_12_28_61.sql (library). Safe to run again.
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=809601 AND `id`=8096 AND `MovementType`=1 AND `wander_distance`=5; -- Westfall Brigade Guard
UPDATE `creature` SET `wander_distance`=23 WHERE `guid`=20000228 AND `id`=1128 AND `MovementType`=1 AND `wander_distance`=10; -- Young Black Bear
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20000333 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20000337 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20000347 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20000357 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20000358 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20000414 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20000415 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20000418 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20000419 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20000420 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20000423 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20000430 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20000431 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20000434 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20000454 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20000456 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20000467 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20000862 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20000863 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20000867 AND `id`=706 AND `MovementType`=1 AND `wander_distance`=5; -- Frostmane Troll Whelp
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20000892 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20000893 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20000894 AND `id`=708 AND `MovementType`=1 AND `wander_distance`=5; -- Small Crag Boar
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20000937 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20000938 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20000956 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20000960 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20000971 AND `id`=704 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Timber Wolf
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20000977 AND `id`=704 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Timber Wolf
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20000980 AND `id`=704 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Timber Wolf
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20000997 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20000998 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20000999 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20001000 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001002 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20001004 AND `id`=704 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Timber Wolf
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20001013 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20001014 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20001016 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20001020 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20001033 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001040 AND `id`=707 AND `MovementType`=1 AND `wander_distance`=5; -- Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001042 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001046 AND `id`=707 AND `MovementType`=1 AND `wander_distance`=5; -- Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001047 AND `id`=707 AND `MovementType`=1 AND `wander_distance`=5; -- Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001057 AND `id`=707 AND `MovementType`=1 AND `wander_distance`=5; -- Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20001065 AND `id`=706 AND `MovementType`=1 AND `wander_distance`=5; -- Frostmane Troll Whelp
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20001510 AND `id`=707 AND `MovementType`=1 AND `wander_distance`=5; -- Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20001512 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001517 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001518 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20001523 AND `id`=724 AND `MovementType`=1 AND `wander_distance`=5; -- Burly Rockjaw Trogg
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20001526 AND `id`=705 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Young Wolf
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20001529 AND `id`=704 AND `MovementType`=1 AND `wander_distance`=5; -- Ragged Timber Wolf
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20002441 AND `id`=1211 AND `MovementType`=1 AND `wander_distance`=5; -- Leper Gnome
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20003024 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20003130 AND `id`=1126 AND `MovementType`=1 AND `wander_distance`=10; -- Large Crag Boar
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20003132 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20003214 AND `id`=1128 AND `MovementType`=1 AND `wander_distance`=10; -- Young Black Bear
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20003245 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20003250 AND `id`=1125 AND `MovementType`=1 AND `wander_distance`=10; -- Crag Boar
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20003251 AND `id`=1125 AND `MovementType`=1 AND `wander_distance`=10; -- Crag Boar
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20004077 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20004092 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20004098 AND `id`=1125 AND `MovementType`=1 AND `wander_distance`=10; -- Crag Boar
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20004708 AND `id`=3100 AND `MovementType`=1 AND `wander_distance`=5; -- Elder Mottled Boar
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20006814 AND `id`=5840 AND `MovementType`=1 AND `wander_distance`=5; -- Dark Iron Steamsmith
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20006983 AND `id`=2732 AND `MovementType`=1 AND `wander_distance`=5; -- Ridge Huntress
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20006996 AND `id`=2728 AND `MovementType`=1 AND `wander_distance`=10; -- Feral Crag Coyote
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20007030 AND `id`=2740 AND `MovementType`=1 AND `wander_distance`=5; -- Shadowforge Darkweaver
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20007311 AND `id`=2732 AND `MovementType`=1 AND `wander_distance`=10; -- Ridge Huntress
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20007638 AND `id`=2893 AND `MovementType`=1 AND `wander_distance`=5; -- Stonevault Bonesnapper
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20007657 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=5; -- Rabbit
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20007681 AND `id`=2732 AND `MovementType`=1 AND `wander_distance`=5; -- Ridge Huntress
UPDATE `creature` SET `wander_distance`=23 WHERE `guid`=20007839 AND `id`=2727 AND `MovementType`=1 AND `wander_distance`=5; -- Crag Coyote
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20007874 AND `id`=2727 AND `MovementType`=1 AND `wander_distance`=10; -- Crag Coyote
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20007989 AND `id`=3100 AND `MovementType`=1 AND `wander_distance`=5; -- Elder Mottled Boar
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20008693 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=10; -- Squirrel
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20008953 AND `id`=1191 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Mountain Boar
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20008999 AND `id`=1191 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Mountain Boar
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20009045 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=10; -- Squirrel
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20009182 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=10; -- Squirrel
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20009378 AND `id`=1195 AND `MovementType`=1 AND `wander_distance`=5; -- Forest Lurker
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20009556 AND `id`=1434 AND `MovementType`=1 AND `wander_distance`=5; -- Menethil Sentry
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20010119 AND `id`=547 AND `MovementType`=1 AND `wander_distance`=5; -- Great Goretusk
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20010163 AND `id`=441 AND `MovementType`=1 AND `wander_distance`=5; -- Black Dragon Whelp
UPDATE `creature` SET `wander_distance`=3 WHERE `guid`=20010412 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=6 WHERE `guid`=20011354 AND `id`=10696 AND `MovementType`=1 AND `wander_distance`=3; -- Refuge Pointe Defender
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20011690 AND `id`=2595 AND `MovementType`=1 AND `wander_distance`=5; -- Daggerspine Raider
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20011765 AND `id`=3100 AND `MovementType`=1 AND `wander_distance`=10; -- Elder Mottled Boar
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20011809 AND `id`=10696 AND `MovementType`=1 AND `wander_distance`=3; -- Refuge Pointe Defender
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20011990 AND `id`=10696 AND `MovementType`=1 AND `wander_distance`=3; -- Refuge Pointe Defender
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20011993 AND `id`=10696 AND `MovementType`=1 AND `wander_distance`=3; -- Refuge Pointe Defender
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20012078 AND `id`=2762 AND `MovementType`=1 AND `wander_distance`=5; -- Thundering Exile
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20012098 AND `id`=2762 AND `MovementType`=1 AND `wander_distance`=5; -- Thundering Exile
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20014714 AND `id`=2559 AND `MovementType`=1 AND `wander_distance`=3; -- Highland Strider
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20015633 AND `id`=2442 AND `MovementType`=1 AND `wander_distance`=5; -- Cow
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20015644 AND `id`=620 AND `MovementType`=1 AND `wander_distance`=5; -- Chicken
UPDATE `creature` SET `wander_distance`=4 WHERE `guid`=20015728 AND `id`=2374 AND `MovementType`=1 AND `wander_distance`=10; -- Torn Fin Muckdweller
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20015750 AND `id`=2375 AND `MovementType`=1 AND `wander_distance`=10; -- Torn Fin Coastrunner
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20015751 AND `id`=2387 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Councilman
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20015783 AND `id`=2354 AND `MovementType`=1 AND `wander_distance`=10; -- Vicious Gray Bear
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20015861 AND `id`=2356 AND `MovementType`=1 AND `wander_distance`=10; -- Elder Gray Bear
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20015949 AND `id`=2350 AND `MovementType`=1 AND `wander_distance`=10; -- Forest Moss Creeper
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20015967 AND `id`=2387 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Councilman
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20015975 AND `id`=2354 AND `MovementType`=1 AND `wander_distance`=10; -- Vicious Gray Bear
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20016085 AND `id`=2408 AND `MovementType`=1 AND `wander_distance`=10; -- Snapjaw
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20016152 AND `id`=2350 AND `MovementType`=1 AND `wander_distance`=5; -- Forest Moss Creeper
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20016332 AND `id`=2267 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Peasant
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20016479 AND `id`=2266 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20016522 AND `id`=2266 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20016525 AND `id`=2266 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmer
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20016534 AND `id`=2360 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmhand
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20016549 AND `id`=2266 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmer
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20016551 AND `id`=2360 AND `MovementType`=1 AND `wander_distance`=5; -- Hillsbrad Farmhand
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20016556 AND `id`=2356 AND `MovementType`=1 AND `wander_distance`=5; -- Elder Gray Bear
UPDATE `creature` SET `wander_distance`=7 WHERE `guid`=20017106 AND `id`=2253 AND `MovementType`=1 AND `wander_distance`=3; -- Crushridge Brute
UPDATE `creature` SET `wander_distance`=23 WHERE `guid`=20017550 AND `id`=2406 AND `MovementType`=1 AND `wander_distance`=10; -- Mountain Lion
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20017582 AND `id`=2406 AND `MovementType`=1 AND `wander_distance`=10; -- Mountain Lion
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20021217 AND `id`=4119 AND `MovementType`=1 AND `wander_distance`=10; -- Elder Cloud Serpent
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20021234 AND `id`=4124 AND `MovementType`=1 AND `wander_distance`=5; -- Needles Cougar
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20021250 AND `id`=4124 AND `MovementType`=1 AND `wander_distance`=15; -- Needles Cougar
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20021616 AND `id`=4248 AND `MovementType`=1 AND `wander_distance`=10; -- Pesterhide Hyena
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20027139 AND `id`=11559 AND `MovementType`=1 AND `wander_distance`=5; -- Outcast Necromancer
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20027187 AND `id`=11561 AND `MovementType`=1 AND `wander_distance`=5; -- Undead Ravager
UPDATE `creature` SET `wander_distance`=6 WHERE `guid`=20027974 AND `id`=4692 AND `MovementType`=1 AND `wander_distance`=20; -- Dread Swoop
UPDATE `creature` SET `wander_distance`=7 WHERE `guid`=20028033 AND `id`=4692 AND `MovementType`=1 AND `wander_distance`=20; -- Dread Swoop
UPDATE `creature` SET `wander_distance`=6 WHERE `guid`=20028056 AND `id`=4692 AND `MovementType`=1 AND `wander_distance`=20; -- Dread Swoop
UPDATE `creature` SET `wander_distance`=7 WHERE `guid`=20028916 AND `id`=4728 AND `MovementType`=1 AND `wander_distance`=20; -- Gritjaw Basilisk
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20029083 AND `id`=11687 AND `MovementType`=1 AND `wander_distance`=5; -- Ghostly Marauder
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20029084 AND `id`=11687 AND `MovementType`=1 AND `wander_distance`=5; -- Ghostly Marauder
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20029086 AND `id`=11687 AND `MovementType`=1 AND `wander_distance`=5; -- Ghostly Marauder
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20029087 AND `id`=11687 AND `MovementType`=1 AND `wander_distance`=5; -- Ghostly Marauder
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20038379 AND `id`=1554 AND `MovementType`=1 AND `wander_distance`=5; -- Vampiric Duskbat
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20038522 AND `id`=2231 AND `MovementType`=1 AND `wander_distance`=10; -- Pygmy Tide Crawler
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20041921 AND `id`=1554 AND `MovementType`=1 AND `wander_distance`=5; -- Vampiric Duskbat
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20041924 AND `id`=1554 AND `MovementType`=1 AND `wander_distance`=5; -- Vampiric Duskbat
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20041943 AND `id`=4075 AND `MovementType`=1 AND `wander_distance`=5; -- Rat
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20042055 AND `id`=1554 AND `MovementType`=1 AND `wander_distance`=10; -- Vampiric Duskbat
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20042058 AND `id`=1554 AND `MovementType`=1 AND `wander_distance`=5; -- Vampiric Duskbat
UPDATE `creature` SET `wander_distance`=24 WHERE `guid`=20043431 AND `id`=11727 AND `MovementType`=1 AND `wander_distance`=3; -- Hive'Zora Wasp
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20043454 AND `id`=11727 AND `MovementType`=1 AND `wander_distance`=3; -- Hive'Zora Wasp
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20044506 AND `id`=620 AND `MovementType`=1 AND `wander_distance`=5; -- Chicken
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20045197 AND `id`=1553 AND `MovementType`=1 AND `wander_distance`=5; -- Greater Duskbat
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046356 AND `id`=3681 AND `MovementType`=1 AND `wander_distance`=5; -- Wisp
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20046360 AND `id`=3681 AND `MovementType`=1 AND `wander_distance`=5; -- Wisp
UPDATE `creature` SET `wander_distance`=23 WHERE `guid`=20046363 AND `id`=3681 AND `MovementType`=1 AND `wander_distance`=5; -- Wisp
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046390 AND `id`=3681 AND `MovementType`=1 AND `wander_distance`=5; -- Wisp
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046435 AND `id`=883 AND `MovementType`=1 AND `wander_distance`=5; -- Deer
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046453 AND `id`=883 AND `MovementType`=1 AND `wander_distance`=5; -- Deer
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046505 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20046507 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046510 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20046511 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046517 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20046519 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046520 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046523 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046537 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20046539 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046549 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20046550 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046555 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046557 AND `id`=1412 AND `MovementType`=1 AND `wander_distance`=5; -- Squirrel
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20046577 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20046590 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046595 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20046596 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20046597 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20046601 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046602 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20046676 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20046700 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046701 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20046713 AND `id`=1420 AND `MovementType`=1 AND `wander_distance`=5; -- Toad
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20048891 AND `id`=834 AND `MovementType`=1 AND `wander_distance`=5; -- Coyote
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20050690 AND `id`=5268 AND `MovementType`=1 AND `wander_distance`=15; -- Ironfur Bear
UPDATE `creature` SET `wander_distance`=4 WHERE `guid`=20079866 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20079987 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20079989 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20079997 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20080010 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=3 WHERE `guid`=20080057 AND `id`=257 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Worker
UPDATE `creature` SET `wander_distance`=3 WHERE `guid`=20080059 AND `id`=257 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Worker
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080060 AND `id`=80 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Laborer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080064 AND `id`=80 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Laborer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080066 AND `id`=80 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Laborer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080069 AND `id`=80 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Laborer
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080070 AND `id`=80 AND `MovementType`=1 AND `wander_distance`=7; -- Kobold Laborer
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20080101 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20080106 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20080113 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20080131 AND `id`=69 AND `MovementType`=1 AND `wander_distance`=5; -- Timber Wolf
UPDATE `creature` SET `wander_distance`=5 WHERE `guid`=20080178 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=5 WHERE `guid`=20080212 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20080342 AND `id`=525 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Wolf
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20080343 AND `id`=299 AND `MovementType`=1 AND `wander_distance`=10; -- Young Wolf
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20080351 AND `id`=525 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Wolf
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20080359 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20080453 AND `id`=2442 AND `MovementType`=1 AND `wander_distance`=5; -- Cow
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20080454 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20080470 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20080472 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20080478 AND `id`=525 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Wolf
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20080492 AND `id`=478 AND `MovementType`=1 AND `wander_distance`=5; -- Riverpaw Outrunner
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20080493 AND `id`=478 AND `MovementType`=1 AND `wander_distance`=5; -- Riverpaw Outrunner
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20080494 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20080507 AND `id`=478 AND `MovementType`=1 AND `wander_distance`=5; -- Riverpaw Outrunner
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080528 AND `id`=478 AND `MovementType`=1 AND `wander_distance`=5; -- Riverpaw Outrunner
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080546 AND `id`=478 AND `MovementType`=1 AND `wander_distance`=5; -- Riverpaw Outrunner
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080557 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20080559 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080560 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20080564 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=21 WHERE `guid`=20080574 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=19 WHERE `guid`=20080575 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20080576 AND `id`=883 AND `MovementType`=1 AND `wander_distance`=5; -- Deer
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20080583 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080584 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080587 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080588 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080590 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080592 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080595 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080597 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080602 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=20080603 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080607 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=16 WHERE `guid`=20080613 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080619 AND `id`=475 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Tunneler
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20080623 AND `id`=30 AND `MovementType`=1 AND `wander_distance`=5; -- Forest Spider
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=20080624 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=1 WHERE `guid`=20080639 AND `id`=40 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Miner
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=20080641 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=24 WHERE `guid`=20080648 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20080673 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20080678 AND `id`=721 AND `MovementType`=1 AND `wander_distance`=10; -- Rabbit
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=20080682 AND `id`=113 AND `MovementType`=1 AND `wander_distance`=5; -- Stonetusk Boar
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20080698 AND `id`=883 AND `MovementType`=1 AND `wander_distance`=5; -- Deer
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=20080970 AND `id`=40 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Miner
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20080976 AND `id`=40 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Miner
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20080984 AND `id`=40 AND `MovementType`=1 AND `wander_distance`=5; -- Kobold Miner
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=20081026 AND `id`=285 AND `MovementType`=1 AND `wander_distance`=5; -- Murloc
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=20081053 AND `id`=735 AND `MovementType`=1 AND `wander_distance`=5; -- Murloc Streamrunner
UPDATE `creature` SET `wander_distance`=12 WHERE `guid`=20081070 AND `id`=735 AND `MovementType`=1 AND `wander_distance`=5; -- Murloc Streamrunner
UPDATE `creature` SET `wander_distance`=17 WHERE `guid`=20081090 AND `id`=883 AND `MovementType`=1 AND `wander_distance`=5; -- Deer
UPDATE `creature` SET `wander_distance`=20 WHERE `guid`=20081096 AND `id`=525 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Wolf
UPDATE `creature` SET `wander_distance`=3 WHERE `guid`=20081101 AND `id`=525 AND `MovementType`=1 AND `wander_distance`=10; -- Mangy Wolf
UPDATE `creature` SET `wander_distance`=24 WHERE `guid`=20089908 AND `id`=454 AND `MovementType`=1 AND `wander_distance`=5; -- Young Goretusk
UPDATE `creature` SET `wander_distance`=22 WHERE `guid`=20090033 AND `id`=6271 AND `MovementType`=1 AND `wander_distance`=10; -- Mouse
UPDATE `creature` SET `wander_distance`=5 WHERE `guid`=20090057 AND `id`=480 AND `MovementType`=1 AND `wander_distance`=10; -- Rusty Harvest Golem
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=20090404 AND `id`=620 AND `MovementType`=1 AND `wander_distance`=5; -- Chicken
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=20090437 AND `id`=834 AND `MovementType`=1 AND `wander_distance`=10; -- Coyote
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=21200321 AND `id`=265675 AND `MovementType`=1 AND `wander_distance`=5; -- High Order Mage
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=25858802 AND `id`=258588 AND `MovementType`=1 AND `wander_distance`=5; -- Jumbo Crawfish
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=47200020 AND `id`=258573 AND `MovementType`=1 AND `wander_distance`=5; -- Mudfin Oracle
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=47200024 AND `id`=258573 AND `MovementType`=1 AND `wander_distance`=5; -- Mudfin Oracle
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=47200037 AND `id`=258573 AND `MovementType`=1 AND `wander_distance`=5; -- Mudfin Oracle
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=47200074 AND `id`=255899 AND `MovementType`=1 AND `wander_distance`=5; -- Murloc Tideskimmer
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=47200107 AND `id`=258588 AND `MovementType`=1 AND `wander_distance`=5; -- Jumbo Crawfish
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=47200113 AND `id`=258588 AND `MovementType`=1 AND `wander_distance`=5; -- Jumbo Crawfish
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=47200115 AND `id`=259267 AND `MovementType`=1 AND `wander_distance`=5; -- Plains Coyote
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=47200121 AND `id`=259267 AND `MovementType`=1 AND `wander_distance`=5; -- Plains Coyote
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=47221012 AND `id`=257910 AND `MovementType`=1 AND `wander_distance`=5; -- Eastsea Musketeer
UPDATE `creature` SET `wander_distance`=13 WHERE `guid`=48164060 AND `id`=256799 AND `MovementType`=1 AND `wander_distance`=5; -- Twilight Champion
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=48164071 AND `id`=256799 AND `MovementType`=1 AND `wander_distance`=5; -- Twilight Champion
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=48164072 AND `id`=256799 AND `MovementType`=1 AND `wander_distance`=5; -- Twilight Champion
UPDATE `creature` SET `wander_distance`=18 WHERE `guid`=48164163 AND `id`=256383 AND `MovementType`=1 AND `wander_distance`=5; -- Meadowsbrook Farmhand
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=48165110 AND `id`=263307 AND `MovementType`=1 AND `wander_distance`=5; -- Glade Viper
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=48165118 AND `id`=259269 AND `MovementType`=1 AND `wander_distance`=5; -- High Plains Buzzard
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=48165119 AND `id`=259269 AND `MovementType`=1 AND `wander_distance`=5; -- High Plains Buzzard
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=48165122 AND `id`=259269 AND `MovementType`=1 AND `wander_distance`=5; -- High Plains Buzzard
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=48165126 AND `id`=263343 AND `MovementType`=1 AND `wander_distance`=5; -- Low Plains Buzzard
UPDATE `creature` SET `wander_distance`=11 WHERE `guid`=920001061 AND `id`=259055 AND `MovementType`=1 AND `wander_distance`=5; -- Wildplains Huntress
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=920001093 AND `id`=263307 AND `MovementType`=1 AND `wander_distance`=5; -- Glade Viper
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=920001101 AND `id`=263307 AND `MovementType`=1 AND `wander_distance`=5; -- Glade Viper
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=920004791 AND `id`=257916 AND `MovementType`=1 AND `wander_distance`=5; -- Eastsea Bombardier
UPDATE `creature` SET `wander_distance`=15 WHERE `guid`=920019015 AND `id`=255174 AND `MovementType`=1 AND `wander_distance`=5; -- Blind Screecher
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=987600607 AND `id`=255899 AND `MovementType`=1 AND `wander_distance`=5; -- Murloc Tideskimmer
UPDATE `creature` SET `wander_distance`=8 WHERE `guid`=987601022 AND `id`=257915 AND `MovementType`=1 AND `wander_distance`=5; -- Eastsea Raider
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=987601314 AND `id`=256795 AND `MovementType`=1 AND `wander_distance`=5; -- Twilight Fanatic
UPDATE `creature` SET `wander_distance`=9 WHERE `guid`=987601726 AND `id`=255772 AND `MovementType`=1 AND `wander_distance`=5; -- Redridge Trapper
UPDATE `creature` SET `wander_distance`=2 WHERE `guid`=987601810 AND `id`=255769 AND `MovementType`=1 AND `wander_distance`=5; -- Redridge Brute
UPDATE `creature` SET `wander_distance`=10 WHERE `guid`=987603030 AND `id`=263343 AND `MovementType`=1 AND `wander_distance`=5; -- Low Plains Buzzard
UPDATE `creature` SET `wander_distance`=14 WHERE `guid`=987603033 AND `id`=263343 AND `MovementType`=1 AND `wander_distance`=5; -- Low Plains Buzzard
UPDATE `creature` SET `MovementType`=0,`wander_distance`=0 WHERE `guid`=20003586 AND `MovementType`=1 AND `wander_distance`=10; -- Young Black Bear
