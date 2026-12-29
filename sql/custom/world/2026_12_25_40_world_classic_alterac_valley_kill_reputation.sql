-- Alterac Valley: every soldier, officer and craftsman of the other army gives 10 reputation when killed. Official realm (December 11
-- 2026, level 60 Horde): 10 Frostwolf Clan for each Stormpike Bowman, Defender, Guardsman, Owl, lieutenant, commander, wing commander
-- and smith, 260 for the captain (250 of the battleground + 10). Only Stormpike Battleguard had a row (5).
DELETE FROM `creature_onkill_reputation` WHERE `creature_id` IN (
4255, 4257, 5134, 5135, 5139, 11948, 11949, 12047, 12048, 12050, 12096, 12127, 13078, 13080, 13086, 13087, 13096, 13098, 13138,
13139, 13216, 13257, 13296, 13297, 13298, 13299, 13300, 13317, 13318, 13319, 13320, 13324, 13325, 13326, 13327, 13331, 13333,
13335, 13336, 13356, 13358, 13396, 13422, 13424, 13426, 13427, 13437, 13438, 13439, 13442, 13443, 13447, 13521, 13522, 13523,
13577, 13598, 13617, 13797, 13816, 14283, 14284, 14762, 14763, 14764, 14765, 14766, 14767, 14768, 14769, 2225, 3343, 3625, 10364,
10367, 11946, 11947, 12051, 12052, 12053, 12097, 12121, 12122, 13079, 13081, 13088, 13089, 13097, 13099, 13137, 13140, 13143,
13144, 13145, 13146, 13147, 13152, 13153, 13154, 13176, 13179, 13180, 13181, 13218, 13236, 13284, 13316, 13328, 13329, 13330,
13332, 13334, 13337, 13357, 13359, 13397, 13421, 13425, 13428, 13441, 13448, 13517, 13518, 13519, 13597, 13616, 13798, 14282,
14285, 14770, 14771, 14772, 14773, 14774, 14775, 14776, 14777);
INSERT INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`) VALUES
(4255, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Brogus Thunderbrew
(4257, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lana Thunderbrew
(5134, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Jonivera Farmountain
(5135, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Svalbrad Farmountain
(5139, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Kurdrum Barleybeard
(11948, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Vanndar Stormpike
(11949, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Captain Balinda Stonehearth
(12047, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Mountaineer
(12048, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Alliance Sentinel
(12050, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Defender
(12096, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Quartermaster
(12127, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Guardsman
(13078, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Umi Thorson
(13080, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Guard
(13086, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Aggi Rumblestomp
(13087, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Invader
(13096, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Explorer
(13098, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Surveyor
(13138, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Spencer
(13139, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Randolph
(13216, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Gaelden Hammersmith
(13257, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Murgot Deepforge
(13296, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Largent
(13297, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Stouthandle
(13298, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Greywand
(13299, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Lonadin
(13300, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Mancuso
(13317, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Miner
(13318, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Mortimer
(13319, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Duffy
(13320, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Karl Philips
(13324, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Guardsman
(13325, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Mountaineer
(13326, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Defender
(13327, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Sentinel
(13331, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Defender
(13333, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Guardsman
(13335, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Mountaineer
(13336, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Sentinel
(13356, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Mine Layer
(13358, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Bowman
(13396, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Miner
(13422, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Defender
(13424, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Guardsman
(13426, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Mountaineer
(13427, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Sentinel
(13437, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Ichman
(13438, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Slidore
(13439, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Vipore
(13442, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Arch Druid Renferal
(13443, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Druid of the Grove
(13447, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Corporal Noreg Stormpike
(13521, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Ranger
(13522, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Ranger
(13523, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Ranger
(13577, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Ram Rider Commander
(13598, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Explosives Expert
(13617, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Stable Master
(13797, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Mountaineer Boombellow
(13816, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Prospector Stonehewer
(14283, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Owl
(14284, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stormpike Battleguard
(14762, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Dun Baldar North Marshal
(14763, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Dun Baldar South Marshal
(14764, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Icewing Marshal
(14765, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Stonehearth Marshal
(14766, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Iceblood Marshal
(14767, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- Tower Point Marshal
(14768, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- East Frostwolf Marshal
(14769, 729, 0, 7, 0, 10, 0, 0, 0, 0), -- West Frostwolf Marshal
(2225, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Zora Guthrek
(3343, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Grelkor
(3625, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Rarck
(10364, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Yaelika Farclaw
(10367, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Shrye Ragefist
(11946, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Drek'Thar
(11947, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Captain Galvangar
(12051, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Legionnaire
(12052, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Warrior
(12053, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Guardian
(12097, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Quartermaster
(12121, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Draka
(12122, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Duros
(13079, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Keetar
(13081, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Raider
(13088, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Masha Swiftcut
(13089, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Guard
(13097, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Surveyor
(13099, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Explorer
(13137, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Rugba
(13140, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Dardosh
(13143, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Stronghoof
(13144, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Vol'talar
(13145, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Grummus
(13146, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Murp
(13147, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Lieutenant Lewis
(13152, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Malgor
(13153, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Mulfort
(13154, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Commander Louis Philips
(13176, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Smith Regzar
(13179, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Guse
(13180, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Jeztor
(13181, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Wing Commander Mulverick
(13218, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Grunnda Wolfheart
(13236, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Primalist Thurloga
(13284, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Shaman
(13316, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Coldmine Peon
(13328, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Guardian
(13329, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Legionnaire
(13330, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Warrior
(13332, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Guardian
(13334, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Legionnaire
(13337, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Warrior
(13357, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Mine Layer
(13359, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Bowman
(13397, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Irondeep Peon
(13421, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Guardian
(13425, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Legionnaire
(13428, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Warrior
(13441, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Wolf Rider Commander
(13448, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Sergeant Yazra Bloodsnarl
(13517, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Seasoned Outrunner
(13518, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Veteran Outrunner
(13519, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Champion Outrunner
(13597, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Explosives Expert
(13616, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Stable Master
(13798, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Jotek
(14282, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Bloodhound
(14285, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Frostwolf Battleguard
(14770, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Dun Baldar North Warmaster
(14771, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Dun Baldar South Warmaster
(14772, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- East Frostwolf Warmaster
(14773, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Iceblood Warmaster
(14774, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Icewing Warmaster
(14775, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Stonehearth Warmaster
(14776, 730, 0, 7, 0, 10, 0, 0, 0, 0), -- Tower Point Warmaster
(14777, 730, 0, 7, 0, 10, 0, 0, 0, 0); -- West Frostwolf Warmaster
