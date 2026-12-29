-- Upper Blackrock Spire: the Rookery Hatcher disturbs Rookery Eggs, as on live.
-- Source: EG Link live combat logs (CC BY 4.0, Efficient Games, https://efficient.games): Rookery Hatcher 10683 casts Disturb
-- Rookery Egg 15746 about once a kill (44 casts, 42 kills). The spell's egg is the nearest Rookery Egg 175124; the egg then hatches
-- in the core script (classic_spell_ubrs_disturb_rookery_egg). First cast and gap INFERRED.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=15746;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,15746,0,0,31,0,5,175124,0,0,0,0,'','Disturb Rookery Egg - target Rookery Egg');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=10683 AND `id`=100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(10683,0,100,0,0,0,100,0,5000,10000,15000,25000,11,15746,0,1,'EG live: Rookery Hatcher - Disturb Rookery Egg (1.05 a kill, INFERRED timer)');
