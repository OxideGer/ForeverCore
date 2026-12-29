-- Darkspear Islands is not on this server yet: joining it from the PvP window answers "This battleground is not available on this
-- server". Its nine quests could still be taken all year and never finished: the Horde Warbringer's "Conflict at Darkspear Islands"
-- (98887, 98888, 98891, 98893) and the Alliance Brigadier General's "Darkspear Islands Clash" (98895, 98896, 98899, 98901) each want
-- 3 Darkspear Islands Marks of Honor, which only the battleground gives, and Nizook Boof's "The Battle for Darkspear Islands!" (98906)
-- wants a win there. They are switched off until the battleground exists; delete these rows then. A quest already in a log stays
-- there and can be abandoned.
DELETE FROM `disables` WHERE `sourceType`=1 AND `entry` IN (98887,98888,98891,98893,98895,98896,98899,98901,98906);
INSERT INTO `disables` (`sourceType`,`entry`,`flags`,`params_0`,`params_1`,`comment`) VALUES
(1,98887,0,'','','Darkspear Islands not on this server: Conflict at Darkspear Islands'),
(1,98888,0,'','','Darkspear Islands not on this server: Conflict at Darkspear Islands'),
(1,98891,0,'','','Darkspear Islands not on this server: Conflict at Darkspear Islands'),
(1,98893,0,'','','Darkspear Islands not on this server: Conflict at Darkspear Islands'),
(1,98895,0,'','','Darkspear Islands not on this server: Darkspear Islands Clash'),
(1,98896,0,'','','Darkspear Islands not on this server: Darkspear Islands Clash'),
(1,98899,0,'','','Darkspear Islands not on this server: Darkspear Islands Clash'),
(1,98901,0,'','','Darkspear Islands not on this server: Darkspear Islands Clash'),
(1,98906,0,'','','Darkspear Islands not on this server: The Battle for Darkspear Islands!');
