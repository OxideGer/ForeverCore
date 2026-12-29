-- Quel'Serrar (7509 The Forging of Quel'Serrar): Onyxia's breath could not heat the blade.
-- The player places the Unfired Ancient Blade (item 18489, spell 22905 Place Unfired Blade -> gameobject 179561 Ancient Unfired
-- Sword) in Onyxia's Lair. Her Flame Breath 18435 triggers 22904 Heated Blade DND, which summons the Ancient Heated Blade 179562
-- (loot: Heated Ancient Blade 18488) on the sword's spot (effect 0, TARGET_DEST_NEARBY_ENTRY) and despawns the sword (effect 1,
-- TARGET_GAMEOBJECT_NEARBY_ENTRY, action 15). Both targets need the sword as their entry (VMaNGOS spell_script_target 22904 ->
-- gameobject 179561); without a condition the core finds no target, so the breath did nothing and the quest could not go on.
-- Safe to run more than once.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 22904;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,3,22904,0,0,31,0,5,179561,0,0,0,0,'','Heated Blade DND - Ancient Unfired Sword (both effects)');
