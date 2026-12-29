-- Open world: friend/foe and weapons as live (12-25 part 3).
-- Source: live server create packets in 35 captures (faction template, unit flags, virtual items per creature).
-- Only kinds seen 3+ times in 3+ captures (or 10+ times), 90 % of sightings the same, no C++ script and no
-- SAI that changes faction, immunity or equipment. Every change is guarded on the old value. Re-runnable.

-- 1) Faction templates (Dalaran citizens and staff use the Forever Dalaran factions live)
UPDATE `creature_template` SET `faction`=3576 WHERE `entry`=2271 AND `faction`=76; -- Dalaran Shield Guard
UPDATE `creature_template` SET `faction`=3576 WHERE `entry`=2272 AND `faction`=76; -- Dalaran Theurgist
UPDATE `creature_template` SET `faction`=3576 WHERE `entry`=2628 AND `faction`=76; -- Dalaran Worker
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=20735 AND `faction`=76; -- Archmage Lan'dalock
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28687 AND `faction`=76; -- Amisi Azuregaze
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28694 AND `faction`=76; -- Alard Schmied
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28774 AND `faction`=76; -- Andrew Matthews
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28776 AND `faction`=76; -- Elizabeth Ross
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28989 AND `faction`=76; -- Aemara
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=28990 AND `faction`=76; -- Anthony Durain
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=29049 AND `faction`=76; -- Arille Azuregaze
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=29491 AND `faction`=76; -- Karandonna
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=29547 AND `faction`=76; -- Applebough
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=29660 AND `faction`=76; -- Grand Marauder Sai
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=31439 AND `faction`=76; -- Archmage Timear
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32337 AND `faction`=76; -- Christi Stockton
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32403 AND `faction`=76; -- Sandra Bartan
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32411 AND `faction`=76; -- Afsaneh Asrar
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32451 AND `faction`=76; -- Dalaran Citizen
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32453 AND `faction`=76; -- Dalaran Citizen
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32454 AND `faction`=76; -- Dalaran Citizen
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32679 AND `faction`=76; -- Darthalia Ebonscorch
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32685 AND `faction`=76; -- Kitz Proudbreeze
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32688 AND `faction`=76; -- Archmage Tenaj
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32735 AND `faction`=76; -- Alchemist Burroughs
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32739 AND `faction`=76; -- Baroness Zildjia
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32740 AND `faction`=76; -- Archmage Rheaume 
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32744 AND `faction`=35; -- Bakor the Gangly
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32745 AND `faction`=35; -- Amera Sky
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=32748 AND `faction`=35; -- Bimble Sparkfingers
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=34365 AND `faction`=35; -- Orphan Matron Aria
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=36856 AND `faction`=76; -- Shandy Glossgleam
UPDATE `creature_template` SET `faction`=3562 WHERE `entry`=246797 AND `faction`=35; -- Jessa Weaver
UPDATE `creature_template` SET `faction`=26 WHERE `entry`=248464 AND `faction`=17; -- Nimsy
UPDATE `creature_template` SET `faction`=111 WHERE `entry`=253529 AND `faction`=16; -- Bristleback Snortsnout

-- 2) Immune to players (0x100) / immune to NPCs (0x200), other unit_flags bits untouched
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=341 AND (`unit_flags` & 768)=768; -- Foreman Oslow
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=379 AND (`unit_flags` & 768)=768; -- Darcy
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=382 AND (`unit_flags` & 768)=768; -- Marshal Marris
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=464 AND (`unit_flags` & 768)=768; -- Guard Parker
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=523 AND (`unit_flags` & 768)=768; -- Thor
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=1182 AND (`unit_flags` & 768)=768; -- Brother Anton
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=1239 AND (`unit_flags` & 768)=768; -- First Mate Fitzsimmons
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=2041 AND (`unit_flags` & 768)=768; -- Ancient Protector
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=3513 AND (`unit_flags` & 768)=768; -- Miss Danna
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=3581 AND (`unit_flags` & 768)=512; -- Sewer Beast
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=4456 AND (`unit_flags` & 768)=512; -- Fiora Longears
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=4947 AND (`unit_flags` & 768)=0; -- Theramore Lieutenant
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=6119 AND (`unit_flags` & 768)=768; -- Tog Rustsprocket
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=6466 AND (`unit_flags` & 768)=768; -- Gamon
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=6727 AND (`unit_flags` & 768)=768; -- Innkeeper Brianna
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=6887 AND (`unit_flags` & 768)=256; -- Yalda
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=9256 AND (`unit_flags` & 768)=768; -- Farm Chicken
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=10638 AND (`unit_flags` & 768)=512; -- Kanati Greycloud
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 256 WHERE `entry`=11806 AND (`unit_flags` & 768)=0; -- Sentinel Onaeya
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=12197 AND (`unit_flags` & 768)=768; -- Glordrum Steelbeard
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12778 AND (`unit_flags` & 768)=0; -- Lieutenant Rachel Vaccar
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12779 AND (`unit_flags` & 768)=0; -- Archmage Gaiman
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12780 AND (`unit_flags` & 768)=0; -- Sergeant Major Skyshadow
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12786 AND (`unit_flags` & 768)=0; -- Guard Quine
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12787 AND (`unit_flags` & 768)=0; -- Guard Hammon
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12789 AND (`unit_flags` & 768)=0; -- Blood Guard Hini'wana
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12790 AND (`unit_flags` & 768)=0; -- Advisor Willington
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12791 AND (`unit_flags` & 768)=0; -- Chieftain Earthbind
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12792 AND (`unit_flags` & 768)=0; -- Lady Palanseer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=12793 AND (`unit_flags` & 768)=768; -- Brave Stonehide
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12797 AND (`unit_flags` & 768)=0; -- Grunt Korf
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=12798 AND (`unit_flags` & 768)=0; -- Grunt Bek'rah
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=13000 AND (`unit_flags` & 768)=768; -- Gnome Engineer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=14843 AND (`unit_flags` & 768)=0; -- Kruban Darkblade
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=14982 AND (`unit_flags` & 768)=768; -- Lylandris
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=15105 AND (`unit_flags` & 768)=256; -- Warsong Emissary
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=15187 AND (`unit_flags` & 768)=768; -- Cenarion Emissary Jademoon
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=15188 AND (`unit_flags` & 768)=768; -- Cenarion Emissary Blackhoof
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=15350 AND (`unit_flags` & 768)=768; -- Horde Warbringer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=15351 AND (`unit_flags` & 768)=256; -- Alliance Brigadier General
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=28694 AND (`unit_flags` & 768)=0; -- Alard Schmied
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=28776 AND (`unit_flags` & 768)=0; -- Elizabeth Ross
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=28989 AND (`unit_flags` & 768)=0; -- Aemara
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=29049 AND (`unit_flags` & 768)=256; -- Arille Azuregaze
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=29547 AND (`unit_flags` & 768)=0; -- Applebough
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=29568 AND (`unit_flags` & 768)=256; -- "Techs" Rickard Rustbolt
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32330 AND (`unit_flags` & 768)=768; -- Minzi the Minx
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32333 AND (`unit_flags` & 768)=256; -- "Dapper" Danik Blackshaft
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32334 AND (`unit_flags` & 768)=768; -- Nixi Fireclaw
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32337 AND (`unit_flags` & 768)=0; -- Christi Stockton
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32403 AND (`unit_flags` & 768)=768; -- Sandra Bartan
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32411 AND (`unit_flags` & 768)=0; -- Afsaneh Asrar
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32451 AND (`unit_flags` & 768)=0; -- Dalaran Citizen
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32453 AND (`unit_flags` & 768)=0; -- Dalaran Citizen
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32454 AND (`unit_flags` & 768)=0; -- Dalaran Citizen
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32679 AND (`unit_flags` & 768)=0; -- Darthalia Ebonscorch
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32685 AND (`unit_flags` & 768)=0; -- Kitz Proudbreeze
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32688 AND (`unit_flags` & 768)=0; -- Archmage Tenaj
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32735 AND (`unit_flags` & 768)=0; -- Alchemist Burroughs
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32739 AND (`unit_flags` & 768)=0; -- Baroness Zildjia
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32740 AND (`unit_flags` & 768)=0; -- Archmage Rheaume 
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=32748 AND (`unit_flags` & 768)=768; -- Bimble Sparkfingers
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=34365 AND (`unit_flags` & 768)=0; -- Orphan Matron Aria
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=36856 AND (`unit_flags` & 768)=0; -- Shandy Glossgleam
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=214530 AND (`unit_flags` & 768)=512; -- Ardelle Dralta
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=220984 AND (`unit_flags` & 768)=0; -- Fizbuz Mithril
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=248242 AND (`unit_flags` & 768)=0; -- Hamish Bergwort
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=248248 AND (`unit_flags` & 768)=0; -- Blixie Fitzwink
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=248265 AND (`unit_flags` & 768)=0; -- Ormin Pelford
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=248277 AND (`unit_flags` & 768)=0; -- Merell Ross
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=252535 AND (`unit_flags` & 768)=0; -- Zara
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=255272 AND (`unit_flags` & 768)=0; -- Tobin Wheeldon
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=255273 AND (`unit_flags` & 768)=0; -- Jaston Valarias
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=255897 AND (`unit_flags` & 768)=0; -- Friz Frazzlespark
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=255993 AND (`unit_flags` & 768)=0; -- Grakna
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256389 AND (`unit_flags` & 768)=0; -- Tamelyn Aldridge
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256390 AND (`unit_flags` & 768)=0; -- Marcy Baker
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256391 AND (`unit_flags` & 768)=0; -- Elaine Compton
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256657 AND (`unit_flags` & 768)=0; -- Kreza Darkthorn
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256658 AND (`unit_flags` & 768)=0; -- Gur'dok
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256710 AND (`unit_flags` & 768)=0; -- Tran'gul
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256729 AND (`unit_flags` & 768)=0; -- Nina Surefire
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256730 AND (`unit_flags` & 768)=0; -- Stondry Darkhammer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256731 AND (`unit_flags` & 768)=0; -- Kalsey Sanden
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256732 AND (`unit_flags` & 768)=0; -- Alynsia
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256733 AND (`unit_flags` & 768)=0; -- Fritz Fizzle
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256734 AND (`unit_flags` & 768)=0; -- Daniel Stitchsong
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256735 AND (`unit_flags` & 768)=0; -- Mivin Shadowweave
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=256736 AND (`unit_flags` & 768)=0; -- Huey Sunnydale
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256742 AND (`unit_flags` & 768)=0; -- Dianne Softstep
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=256904 AND (`unit_flags` & 768)=0; -- Farholde Scout
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=257087 AND (`unit_flags` & 768)=0; -- Gretchen Mayberry
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=257450 AND (`unit_flags` & 768)=0; -- Rog'mar Scout
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=257558 AND (`unit_flags` & 768)=0; -- Demar Brant
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=257595 AND (`unit_flags` & 768)=0; -- Barracks Master Harlan
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=258031 AND (`unit_flags` & 768)=0; -- Neza Bloodsnout
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=258317 AND (`unit_flags` & 768)=0; -- Benjy Wheeler
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=258570 AND (`unit_flags` & 768)=0; -- Da'grosh
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=258878 AND (`unit_flags` & 768)=0; -- Auctioneer Quickcoin
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=259049 AND (`unit_flags` & 768)=0; -- Robbie Holmsby
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259050 AND (`unit_flags` & 768)=0; -- Eleanor Holmsby
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259250 AND (`unit_flags` & 768)=0; -- Alphonse Dumas
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259287 AND (`unit_flags` & 768)=0; -- Melanie Sable
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259352 AND (`unit_flags` & 768)=0; -- Watcher Cornelius
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259353 AND (`unit_flags` & 768)=0; -- Cedric Dalton
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259859 AND (`unit_flags` & 768)=0; -- Wheatley
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259860 AND (`unit_flags` & 768)=0; -- Martha Wellsworth
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259861 AND (`unit_flags` & 768)=0; -- Paige Armstrong
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259863 AND (`unit_flags` & 768)=0; -- Cassandra Wheeler
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=259962 AND (`unit_flags` & 768)=0; -- Fimbo Greasemitz
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260080 AND (`unit_flags` & 768)=0; -- Ember Bladewhisper
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260146 AND (`unit_flags` & 768)=0; -- Sully McCleary
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260231 AND (`unit_flags` & 768)=0; -- Argo Brinewhistle
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260343 AND (`unit_flags` & 768)=0; -- Maka
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260471 AND (`unit_flags` & 768)=0; -- Thrash
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260558 AND (`unit_flags` & 768)=0; -- Krix
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260561 AND (`unit_flags` & 768)=0; -- Dina Mite
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260562 AND (`unit_flags` & 768)=0; -- Melbin Powderfuse
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260563 AND (`unit_flags` & 768)=0; -- Mia Tanglewrench
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260564 AND (`unit_flags` & 768)=0; -- Rex Hardwire
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260568 AND (`unit_flags` & 768)=0; -- Jazzle Cheapshot
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260569 AND (`unit_flags` & 768)=0; -- Shady Smuggler
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=260993 AND (`unit_flags` & 768)=768; -- Crag'rog
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=261208 AND (`unit_flags` & 768)=0; -- Twilight Brute
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=262031 AND (`unit_flags` & 768)=0; -- Sister Rowland
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=262072 AND (`unit_flags` & 768)=0; -- The Ravenous
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=262284 AND (`unit_flags` & 768)=0; -- Spek
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=263089 AND (`unit_flags` & 768)=0; -- Tessa Dawnbright
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=263120 AND (`unit_flags` & 768)=0; -- Gray Dawnbright
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=263369 AND (`unit_flags` & 768)=0; -- G45-B4G
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=263570 AND (`unit_flags` & 768)=0; -- Creeg Bothunk
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=263611 AND (`unit_flags` & 768)=0; -- Diseased Soldier
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=263613 AND (`unit_flags` & 768)=0; -- Brother Lowley
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=263614 AND (`unit_flags` & 768)=0; -- Wounded Soldier
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=263643 AND (`unit_flags` & 768)=0; -- Sean Guardoff
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=267118 AND (`unit_flags` & 768)=0; -- Gilbert Gray
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=267525 AND (`unit_flags` & 768)=0; -- Wizzik Dustfizz
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=268663 AND (`unit_flags` & 768)=0; -- Penny Pinderton
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269682 AND (`unit_flags` & 768)=0; -- Dakotah
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269683 AND (`unit_flags` & 768)=0; -- Marcus
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269684 AND (`unit_flags` & 768)=0; -- Selene
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269685 AND (`unit_flags` & 768)=0; -- Matthew
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269686 AND (`unit_flags` & 768)=0; -- Michael
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269687 AND (`unit_flags` & 768)=0; -- Katrixa
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269688 AND (`unit_flags` & 768)=0; -- Paul
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269690 AND (`unit_flags` & 768)=0; -- Elizabeth
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269691 AND (`unit_flags` & 768)=0; -- Horse
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269697 AND (`unit_flags` & 768)=0; -- Luna
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=269698 AND (`unit_flags` & 768)=0; -- Aedamas
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=270513 AND (`unit_flags` & 768)=512; -- Spellweaver Thaldris
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=270572 AND (`unit_flags` & 768)=0; -- Emily
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=271005 AND (`unit_flags` & 768)=0; -- Burt Lazlo
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=271006 AND (`unit_flags` & 768)=0; -- Christina Von Stavern
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=271167 AND (`unit_flags` & 768)=0; -- Guard Jameson
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=271736 AND (`unit_flags` & 768)=0; -- Josh
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=271742 AND (`unit_flags` & 768)=0; -- Abbot Schuncke
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=272435 AND (`unit_flags` & 768)=0; -- Goren Grayfellow
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=272437 AND (`unit_flags` & 768)=0; -- Marla Bell
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=272641 AND (`unit_flags` & 768)=0; -- Samantha Wheeler
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=272646 AND (`unit_flags` & 768)=0; -- Miranda Turner
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=272957 AND (`unit_flags` & 768)=0; -- Adelbert Edmunds
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=272958 AND (`unit_flags` & 768)=0; -- Rickard Hardee
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=273286 AND (`unit_flags` & 768)=0; -- Crimeon
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=274776 AND (`unit_flags` & 768)=0; -- Doctor Nimer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=274940 AND (`unit_flags` & 768)=0; -- Annabella Junelight
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=276318 AND (`unit_flags` & 768)=0; -- Idrieth Mossgrove
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 768 WHERE `entry`=276752 AND (`unit_flags` & 768)=0; -- Animated Hammer
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=276799 AND (`unit_flags` & 768)=0; -- Gabrandal Matters
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=277721 AND (`unit_flags` & 768)=0; -- Krazore
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=277727 AND (`unit_flags` & 768)=0; -- Deyrek Duke
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 512 WHERE `entry`=277765 AND (`unit_flags` & 768)=0; -- Botika Montes
UPDATE `creature_template` SET `unit_flags`=(`unit_flags` & ~768) | 0 WHERE `entry`=278088 AND (`unit_flags` & 768)=512; -- Abigail Lawson

-- 3) Weapons (virtual items), open-world spawns on maps 0/1
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=1694 AND `map` IN (0,1) AND `equipment_id`<>0; -- Loslor Rudge: live unarmed
UPDATE `creature_equip_template` SET `ItemID1`=2559,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0 WHERE `CreatureID`=2318 AND `ID`=1; -- Argus Shadow Mage
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=2318 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=2434 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=3629 AND `map` IN (0,1) AND `equipment_id`<>0; -- David Langston: live unarmed
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=3845 AND `map` IN (0,1) AND `equipment_id`<>0; -- Shindrell Swiftfire: live unarmed
UPDATE `creature_equip_template` SET `ItemID1`=270931,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0 WHERE `CreatureID`=4949 AND `ID`=1; -- Thrall
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=4949 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=5082 AND `map` IN (0,1) AND `equipment_id`<>0; -- Vincent Hyal: live unarmed
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=5123 AND `map` IN (0,1) AND `equipment_id`<>0; -- Bretta Goldfury: live unarmed
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=6374 AND `map` IN (0,1) AND `equipment_id`<>0; -- Cylina Darkheart: live unarmed
UPDATE `creature_equip_template` SET `ItemID1`=5289,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0,`ItemID3`=8180 WHERE `CreatureID`=8147 AND `ID`=1; -- Camp Mojache Brave
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=8147 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature_equip_template` SET `ItemID1`=12754,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0,`ItemID3`=8180 WHERE `CreatureID`=9525 AND `ID`=1; -- Freewind Brave
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=9525 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=14301 AND `map` IN (0,1) AND `equipment_id`<>0; -- Brinna Valanaar: live unarmed
UPDATE `creature_equip_template` SET `ItemID1`=873,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0 WHERE `CreatureID`=20735 AND `ID`=1; -- Archmage Lan'dalock
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=20735 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (28694,1,2048,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2048,`ItemID2`=0,`ItemID3`=0; -- Alard Schmied
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=28694 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature_equip_template` SET `ItemID1`=20654,`AppearanceModID1`=0,`ItemID2`=0,`AppearanceModID2`=0 WHERE `CreatureID`=31439 AND `ID`=1; -- Archmage Timear
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=31439 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (221575,1,2557,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2557,`ItemID2`=0,`ItemID3`=0; -- Elrick
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=221575 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature_equip_template` SET `ItemID1`=15245,`AppearanceModID1`=0,`ItemID2`=18425,`AppearanceModID2`=0 WHERE `CreatureID`=221656 AND `ID`=1; -- Stern-faced Bar Patron
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=221656 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=237736 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=237738 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (239822,1,14882,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=14882,`ItemID2`=0,`ItemID3`=0; -- Commander Truesong
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=239822 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (248464,1,1908,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1908,`ItemID2`=0,`ItemID3`=0; -- Nimsy
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=248464 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (253524,1,1895,0,0,0,0,0,2551,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1895,`ItemID2`=0,`ItemID3`=2551; -- Bristleback Nomad
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=253524 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (254560,1,2177,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2177,`ItemID2`=0,`ItemID3`=0; -- Twilight Shadowmancer
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=254560 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255769,1,1902,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1902,`ItemID2`=0,`ItemID3`=0; -- Redridge Brute
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255769 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255770,1,1908,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1908,`ItemID2`=0,`ItemID3`=0; -- Redridge Mystic
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255770 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255772,1,1905,0,0,0,0,0,2551,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1905,`ItemID2`=0,`ItemID3`=2551; -- Redridge Trapper
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255772 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255774,1,1904,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1904,`ItemID2`=0,`ItemID3`=0; -- Redridge Scout
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255774 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255850,1,2695,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2695,`ItemID2`=0,`ItemID3`=0; -- Bolder'ok Brute
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255850 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255890,1,3361,0,0,0,0,0,2552,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3361,`ItemID2`=0,`ItemID3`=2552; -- Powderfuse Bruiser
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255890 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255891,1,1910,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1910,`ItemID2`=0,`ItemID3`=0; -- Grungle
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255891 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255894,1,2704,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2704,`ItemID2`=0,`ItemID3`=0; -- Innkeeper Zizplink
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255894 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255895,1,12744,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12744,`ItemID2`=0,`ItemID3`=0; -- Grizzek
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255895 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255898,1,1907,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1907,`ItemID2`=0,`ItemID3`=0; -- Murloc Oracle
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255898 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255906,1,1905,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1905,`ItemID2`=0,`ItemID3`=0; -- Snargl
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255906 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255993,1,10611,0,0,10611,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=10611,`ItemID2`=10611,`ItemID3`=0; -- Grakna
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255993 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (255996,1,5289,0,0,0,0,0,2550,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5289,`ItemID2`=0,`ItemID3`=2550; -- Rog'mar Grunt
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=255996 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256383,1,3367,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3367,`ItemID2`=0,`ItemID3`=0; -- Meadowsbrook Farmhand
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256383 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256410 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256433,1,1909,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1909,`ItemID2`=0,`ItemID3`=0; -- Woodworker
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256433 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256434,1,1905,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1905,`ItemID2`=0,`ItemID3`=0; -- Turner's Mill Lumberjack
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256434 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256657,1,5289,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5289,`ItemID2`=0,`ItemID3`=0; -- Kreza Darkthorn
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256657 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256658,1,1903,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1903,`ItemID2`=0,`ItemID3`=0; -- Gur'dok
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256658 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256710,1,2177,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2177,`ItemID2`=0,`ItemID3`=0; -- Tran'gul
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256710 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256749,1,1904,0,0,1904,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1904,`ItemID2`=1904,`ItemID3`=0; -- Rog'mar Trainee
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256749 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256795,1,10617,0,0,2081,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=10617,`ItemID2`=2081,`ItemID3`=0; -- Twilight Fanatic
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256795 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256797,1,2559,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2559,`ItemID2`=0,`ItemID3`=0; -- Twilight Corrupter
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256797 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256798,1,1901,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1901,`ItemID2`=0,`ItemID3`=0; -- Twilight Neophyte
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256798 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256799,1,5289,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5289,`ItemID2`=0,`ItemID3`=0; -- Twilight Champion
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256799 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256800,1,3326,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3326,`ItemID2`=0,`ItemID3`=0; -- Twilight Enforcer
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256800 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256801,1,1897,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1897,`ItemID2`=0,`ItemID3`=0; -- Murloc Warrior
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256801 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256840,1,2178,0,0,1984,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=12523; -- Lieutenant Prenish
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256840 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256891,1,14527,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=14527,`ItemID2`=0,`ItemID3`=0; -- Executioner Morg
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256891 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256899,1,14822,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=14822,`ItemID2`=0,`ItemID3`=0; -- Chogg'Zac
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256899 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (256952,1,14586,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=14586,`ItemID2`=0,`ItemID3`=0; -- Twilight Raider
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=256952 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257079,1,2178,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=0; -- Cavalry Scout Alturin
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257079 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257080,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Cavalry Guard
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257080 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257292,1,12850,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12850,`ItemID2`=0,`ItemID3`=0; -- Brakkit
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257292 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257294,1,12850,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12850,`ItemID2`=0,`ItemID3`=0; -- Lizi Pinchwhistle
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257294 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257558,1,2178,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=0; -- Demar Brant
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257558 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257901,1,1897,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1897,`ItemID2`=0,`ItemID3`=0; -- Eastsea Buccaneer
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257901 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257910,1,5278,0,0,0,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5278,`ItemID2`=0,`ItemID3`=12523; -- Eastsea Musketeer
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257910 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257915,1,1897,0,0,1905,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1897,`ItemID2`=1905,`ItemID3`=0; -- Eastsea Raider
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257915 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257916,1,1906,0,0,0,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1906,`ItemID2`=0,`ItemID3`=12523; -- Eastsea Bombardier
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257916 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (257926,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Farholde Scout
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=257926 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258023,1,1983,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1983,`ItemID2`=0,`ItemID3`=0; -- Sergeant Riftan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258023 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258031,1,0,0,0,0,0,0,5258,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=0,`ItemID2`=0,`ItemID3`=5258; -- Neza Bloodsnout
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258031 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258317,1,3367,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3367,`ItemID2`=0,`ItemID3`=0; -- Benjy Wheeler
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258317 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258570,1,10612,0,0,10612,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=10612,`ItemID2`=10612,`ItemID3`=0; -- Da'grosh
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258570 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258573,1,1907,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1907,`ItemID2`=0,`ItemID3`=0; -- Mudfin Oracle
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258573 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258574,1,1897,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1897,`ItemID2`=0,`ItemID3`=0; -- Mudfin Warrior
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258574 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (258686,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Farholde Lookout
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=258686 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259051,1,1899,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=0,`ItemID3`=0; -- Watcher Fredericks
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259051 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259052,1,10611,0,0,0,0,0,2551,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=10611,`ItemID2`=0,`ItemID3`=2551; -- Rog'mar Poacher
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259052 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259179,1,2809,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2809,`ItemID2`=0,`ItemID3`=0; -- Redridge Thug
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259179 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259250,1,1903,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1903,`ItemID2`=0,`ItemID3`=0; -- Alphonse Dumas
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259250 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259352,1,1899,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=0,`ItemID3`=0; -- Watcher Cornelius
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259352 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259353,1,1899,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=1984,`ItemID3`=0; -- Cedric Dalton
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259353 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259390,1,2558,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2558,`ItemID2`=0,`ItemID3`=0; -- Farholde Laborer
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259390 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259766,1,1903,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1903,`ItemID2`=0,`ItemID3`=0; -- Mika Darby
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259766 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259961,1,5292,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5292,`ItemID2`=0,`ItemID3`=0; -- Wharfmaster Whizzbuzz
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259961 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (259962,1,17040,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=17040,`ItemID2`=0,`ItemID3`=0; -- Fimbo Greasemitz
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=259962 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260026,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Scout Bolain
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260026 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260045,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Woods
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260045 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260046,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Mayberry
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260046 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260047,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Albright
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260047 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260048,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Larsen
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260048 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260049,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Hartley
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260049 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260050,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Denning
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260050 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260051,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Fleming
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260051 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260052,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Gant
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260052 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature_equip_template` SET `ItemID1`=1899,`AppearanceModID1`=0,`ItemID2`=2051,`AppearanceModID2`=0,`ItemID3`=12523 WHERE `CreatureID`=260053 AND `ID`=1; -- Sentry Olgan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260053 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260054,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Shaw
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260054 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260055,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Rigley
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260055 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260056,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Brennan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260056 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260057,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Jacobs
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260057 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260058,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Keenan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260058 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260060,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Price
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260060 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260061,1,2178,0,0,1984,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=12523; -- Lieutenant Maclan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260061 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260062,1,2178,0,0,1984,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=12523; -- Lieutenant Shelby
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260062 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260066,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Gellin
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260066 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260067,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Kalis
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260067 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260068,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Drevan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260068 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260070,1,1902,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1902,`ItemID2`=0,`ItemID3`=0; -- Bertrand Ironbrow
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260070 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260075,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Nolan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260075 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260079,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Wolthrup
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260079 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260080,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Ember Bladewhisper
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260080 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260146,1,13861,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=13861,`ItemID2`=0,`ItemID3`=0; -- Sully McCleary
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260146 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260231,1,2717,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2717,`ItemID2`=0,`ItemID3`=0; -- Argo Brinewhistle
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260231 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260471,1,5281,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5281,`ItemID2`=0,`ItemID3`=0; -- Thrash
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260471 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260487,1,2827,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2827,`ItemID2`=0,`ItemID3`=0; -- Gritta Chumwater
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260487 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260525,1,5303,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5303,`ItemID2`=0,`ItemID3`=0; -- Tallow Sparksocket
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260525 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260543,1,12850,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12850,`ItemID2`=0,`ItemID3`=0; -- Mizzy
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260543 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260558,1,1117,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1117,`ItemID2`=0,`ItemID3`=0; -- Krix
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260558 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260559,1,12744,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12744,`ItemID2`=0,`ItemID3`=0; -- Gilliwigs
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260559 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260561,1,1911,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1911,`ItemID2`=0,`ItemID3`=0; -- Dina Mite
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260561 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260562,1,1911,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1911,`ItemID2`=0,`ItemID3`=0; -- Melbin Powderfuse
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260562 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260565,1,22341,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=22341,`ItemID2`=0,`ItemID3`=0; -- Kor'gar
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260565 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260566,1,0,0,0,0,0,0,15460,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=0,`ItemID2`=0,`ItemID3`=15460; -- Fizzix Boomshot
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260566 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260568,1,12862,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12862,`ItemID2`=0,`ItemID3`=0; -- Jazzle Cheapshot
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260568 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260569,1,2711,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2711,`ItemID2`=0,`ItemID3`=0; -- Shady Smuggler
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260569 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260860,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Sentry Childers
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260860 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260861,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Sentry Welgrin
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260861 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260862,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Sentry Egan
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260862 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260863,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Sentry Rivers
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260863 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260864,1,1899,0,0,2051,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=0; -- Sentry Tillman
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260864 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260931,1,1910,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1910,`ItemID2`=0,`ItemID3`=0; -- Clubtoe
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260931 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260968,1,3326,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3326,`ItemID2`=0,`ItemID3`=0; -- Twilight Mauler
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260968 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260993,1,2695,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2695,`ItemID2`=0,`ItemID3`=0; -- Crag'rog
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260993 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260996,1,2177,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2177,`ItemID2`=0,`ItemID3`=0; -- Twilight Subjugator
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=260996 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (261485,1,1899,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=1984,`ItemID3`=0; -- Theramore Guard
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=261485 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (261497,1,1907,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1907,`ItemID2`=0,`ItemID3`=0; -- Twilight Firecaller
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=261497 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (261711,1,3326,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3326,`ItemID2`=0,`ItemID3`=0; -- Empowered Brute
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=261711 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (262169,1,2559,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2559,`ItemID2`=0,`ItemID3`=0; -- Twilight Ritualist
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=262169 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (263120,1,2703,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2703,`ItemID2`=0,`ItemID3`=0; -- Gray Dawnbright
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=263120 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (263570,1,14870,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=14870,`ItemID2`=0,`ItemID3`=0; -- Creeg Bothunk
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=263570 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (265576,1,2184,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2184,`ItemID2`=0,`ItemID3`=0; -- Rettrick
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=265576 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=267007 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=267064 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=267118 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (268624,1,5282,0,0,0,0,0,2551,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5282,`ItemID2`=0,`ItemID3`=2551; -- Razormane Raider
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=268624 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (269689,1,1899,0,0,2081,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2081,`ItemID3`=12523; -- Sentry Bartley
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=269689 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (269692,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Dallon
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=269692 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (269693,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Sentry Munch
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=269693 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (269695,1,1899,0,0,17282,0,0,16622,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=17282,`ItemID3`=16622; -- Cady Lloydriel
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=269695 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (269699,1,21286,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=21286,`ItemID2`=0,`ItemID3`=0; -- Thaddeus Brillyard
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=269699 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (270570,1,2178,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2178,`ItemID2`=1984,`ItemID3`=0; -- Justine Kai
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=270570 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (270571,1,2915,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2915,`ItemID2`=0,`ItemID3`=0; -- Donald Armstrong
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=270571 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (270667,1,1907,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1907,`ItemID2`=0,`ItemID3`=0; -- Farholde Priest
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=270667 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271005,1,2716,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2716,`ItemID2`=0,`ItemID3`=0; -- Burt Lazlo
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271005 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271006,1,2197,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2197,`ItemID2`=0,`ItemID3`=0; -- Christina Von Stavern
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271006 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271007,1,5532,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=5532,`ItemID2`=0,`ItemID3`=0; -- Interrogator Ravenwing
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271007 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271167,1,0,0,0,1984,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=0,`ItemID2`=1984,`ItemID3`=0; -- Guard Jameson
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271167 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271742,1,12591,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=12591,`ItemID2`=0,`ItemID3`=0; -- Abbot Schuncke
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271742 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (271746,1,1899,0,0,2051,0,0,12523,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1899,`ItemID2`=2051,`ItemID3`=12523; -- Corporal Twohig
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=271746 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (272435,1,1903,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=1903,`ItemID2`=0,`ItemID3`=0; -- Goren Grayfellow
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=272435 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (272646,1,3351,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3351,`ItemID2`=0,`ItemID3`=0; -- Miranda Turner
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=272646 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (272957,1,3367,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=3367,`ItemID2`=0,`ItemID3`=0; -- Adelbert Edmunds
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=272957 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (272958,1,227802,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=227802,`ItemID2`=0,`ItemID3`=0; -- Rickard Hardee
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=272958 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (273286,1,2711,0,0,2711,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=2711,`ItemID2`=2711,`ItemID3`=0; -- Crimeon
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=273286 AND `map` IN (0,1) AND `equipment_id`=0;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (276740,1,4090,0,0,0,0,0,0,0,0,0) ON DUPLICATE KEY UPDATE `ItemID1`=4090,`ItemID2`=0,`ItemID3`=0; -- Cedrik Stonequest
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=276740 AND `map` IN (0,1) AND `equipment_id`=0;
UPDATE `creature_equip_template` SET `ItemID1`=5281,`AppearanceModID1`=0,`ItemID2`=2711,`AppearanceModID2`=0 WHERE `CreatureID`=277727 AND `ID`=1; -- Deyrek Duke
UPDATE `creature` SET `equipment_id`=1 WHERE `id`=277727 AND `map` IN (0,1) AND `equipment_id`=0;
