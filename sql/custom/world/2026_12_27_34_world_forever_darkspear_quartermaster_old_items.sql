-- Creeg Bothunk 263570, the Darkspear Raiders quartermaster, sold eight level 28 reputation items that live does not sell:
-- Insurgent's Band 272067, Darkspear Signet 272071, Darkspear Warding Pendant 272075, Darkspear Raider's Cloak 272078,
-- Darkspear Raider's Reaper 272082, Darkspear Insurgent's Spellblade 272086, Tome of the Darkspear Prophecy 272090 and
-- Darkspear Skirmisher's Bludgeon 272094. EG Link's full list of his wares in builds 70790 and 71139 (53 items) has every
-- other item we sell and none of these, and the Alliance quartermaster Bryanna Embreeze 263569 has no level 28 versions either.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Running it again changes nothing.
DELETE FROM `npc_vendor` WHERE `entry` = 263570 AND `type` = 1
  AND `item` IN (272067, 272071, 272075, 272078, 272082, 272086, 272090, 272094);
