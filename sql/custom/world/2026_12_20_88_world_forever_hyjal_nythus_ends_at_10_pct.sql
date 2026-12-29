-- Hyjal Summit, Nythus the Dreambound 250078, per the method.gg Forever guide (facts only):
-- * The fight ends at 10%: Nythus turns friendly instead of dying. Boss state DONE (lockout, encounter end) and his Dreambound
--   Cache 651024 appear then; he leaves 60 s later and stays gone for the instance. The death row (id 30) stays as a fallback.
-- * Rootbound Agony 1270257 on himself all fight (raid-wide Nature pulse every 2 s; players only by condition).
-- * Emerald Lightning 1296416 at the player furthest from him (script classic_spell_hyjal_nythus_emerald_lightning), every
--   15-20 s, first 8-12 s (INFERRED).
-- * Crushing Brambles is now the 3 s cast 1270998 that roots 5 random players (script classic_spell_hyjal_nythus_crushing_brambles):
--   first about 30 s (method.gg), then every 30-35 s (INFERRED), plus one right before Dreamless Waking (method.gg).
-- * Breath of Decay every 18-20 s (method.gg; was 18-22 INFERRED).
-- Left out: the bramble adds 257210 that free rooted players (no data), Unstable Dream (live casts it once at full mana; bugged
-- there per the guide). Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 250078 AND `id` IN (20,21,23,24,25,26,27,28,29,31,32,33);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250078,0,20,0,'',0,0,100,0,10000,14000,18000,20000,0,'',11,1315237,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Breath of Decay at victim (every 18-20 s method.gg; first INFERRED)'),
(250078,0,21,0,'',0,0,100,0,28000,32000,30000,35000,0,'',11,1270998,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Crushing Brambles, 5 players (first ~30 s method.gg; repeat INFERRED)'),
(250078,0,23,0,'',0,0,100,1,79000,79000,0,0,0,'',11,1270998,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Crushing Brambles right before Dreamless Waking (method.gg)'),
(250078,0,24,0,'',0,0,100,0,8000,12000,15000,20000,0,'',11,1296416,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Emerald Lightning at the furthest player (timer INFERRED)'),
(250078,0,25,0,'',4,0,100,0,0,0,0,0,0,'',11,1270257,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Rootbound Agony all fight (method.gg)'),
(250078,0,26,0,'',4,0,100,0,0,0,0,0,0,'',42,0,10,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - cannot drop below 10% (the fight ends there)'),
(250078,0,27,28,'',2,0,100,1,0,10,0,0,0,'',34,11,3,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: encounter done (boss 11 DONE)'),
(250078,0,28,29,'',61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: friendly'),
(250078,0,29,31,'',61,0,100,0,0,0,0,0,0,'',27,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: out of the fight'),
(250078,0,31,32,'',61,0,100,0,0,0,0,0,0,'',50,651024,3600,1,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: Dreambound Cache where he stands (1 hour)'),
(250078,0,32,33,'',61,0,100,0,0,0,0,0,0,'',28,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: auras off'),
(250078,0,33,0,'',61,0,100,0,0,0,0,0,0,'',41,60000,604800,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - at 10%: leaves after 60 s, gone for the instance');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1270260;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1270260,0,0,31,0,4,0,0,0,0,0,'','Rootbound Agony - players only');
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1270998,1296416) AND `ScriptName` IN ('classic_spell_hyjal_nythus_crushing_brambles','classic_spell_hyjal_nythus_emerald_lightning');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1270998,'classic_spell_hyjal_nythus_crushing_brambles'),
(1296416,'classic_spell_hyjal_nythus_emerald_lightning');
