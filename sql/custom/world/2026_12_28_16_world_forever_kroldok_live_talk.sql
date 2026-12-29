-- Classic 1.60 (WoW Forever): what the Krol'dok Stronghold bosses and its peons say, as live says it (5-8 Dec captures,
-- ruRU client; the English lines are our translation, Zarmok's enrage emote is the stock one). Live sends most of these as
-- hotfixed BroadcastText (Grox 310535, Zarmok 310534, Ashka 310521, Nar'gurk 310520, Mugg 309379-309381) that our hotfix data
-- does not hold yet, so the rows carry their own text until those records are added. The C++ boss scripts (same kit) call the groups: aggro on pull, Zarmok's emote with Enrage, Mugg's lines with
-- his weapon sets, Toof's dying words. Twilight Peons yell when they are pulled (26 times live), Redridge Prisoners and
-- Shadowhide Bullies run in fear at low health with the flee emote (33 and 19 times live).
-- Safe to run again.
DELETE FROM `creature_text` WHERE `CreatureID` IN (258964,258966,258968,258972,259281,262067,264773);
DELETE FROM `creature_text_locale` WHERE `CreatureID` IN (258964,258966,258968,258972,259281,262067,264773);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(258966,0,0,'Grox break all your bones!',14,0,100,0,0,0,0,0,0,'Slavecrusher Grox - aggro'),
(258972,0,0,'Your pathetic invasion ends here!',14,0,100,0,0,0,0,0,0,'Twilight Commander Zarmok - aggro'),
(258972,1,0,'%s becomes enraged!',16,0,100,0,0,0,0,1191,0,'Twilight Commander Zarmok - Enrage'),
(259281,0,0,'Eat, friends! Dinner is served!',14,0,100,0,0,0,0,0,0,'War Handler Ashka - aggro'),
(258964,0,0,'Small. Weak. You will suffer!',14,0,100,0,0,0,0,0,0,'Nar\'gurk - aggro'),
(264773,0,0,'To battle! Defend the bridge!',14,0,100,0,0,0,0,0,0,'Bossman Toof - aggro'),
(264773,1,0,'Overlord Mugg... will... kill you...',14,0,100,0,0,0,0,0,0,'Bossman Toof - death'),
(258968,0,0,'Now I hit! With fist!',14,0,100,0,0,0,0,0,0,'Overlord Mugg - aggro, Mugg\'s Fury'),
(258968,1,0,'Sticks and stones will crush you!',14,0,100,0,0,0,0,0,0,'Overlord Mugg - Set of Maces'),
(258968,2,0,'More stones! More sticks!',14,0,100,0,0,0,0,0,0,'Overlord Mugg - Set of Mauls'),
(262067,0,0,'We\'re under attack!',14,0,100,0,0,0,0,0,0,'Twilight Peon - aggro');
INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`) VALUES
(258966,0,0,'ruRU','Грокс вам все кости переломает!'),
(258972,0,0,'ruRU','Ваше жалкое вторжение окончено!'),
(259281,0,0,'ruRU','Ешьте, друзья! Кушать подано!'),
(258964,0,0,'ruRU','Мелкие. Жалкие. Будете страдать!'),
(264773,0,0,'ruRU','К бою! Защищайте мост!'),
(264773,1,0,'ruRU','Властитель Магг... тебя... убить...'),
(258968,0,0,'ruRU','Сейчас буду бить! Кулаком!'),
(258968,1,0,'ruRU','Палки и камни вас расплющат!'),
(258968,2,0,'ruRU','Больше камни! Больше палки!'),
(262067,0,0,'ruRU','На нас напали!');

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (262067,257900,258038) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (262067,257900) ;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=258038 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(262067,0,0,0,4,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Twilight Peon - On aggro - Say line 0 (live)'),
(257900,0,0,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Redridge Prisoner - Between 0-15% health - Flee for assist with emote (live)'),
(258038,0,1,0,2,0,100,1,0,15,0,0,0,25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowhide Bully - Between 0-15% health - Flee for assist with emote (live)');
