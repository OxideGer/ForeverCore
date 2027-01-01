-- Pouch of Violet Dust (289439). Classic 1.60 SpellEffect 1367324 triggers summon 1328362.
-- Live hotfix 114785 retired Toy 1792. Only servers opting into Camping.VioletDust restore it.
DELETE FROM `spell_script_names` WHERE `spell_id` = 1328348 AND `ScriptName` = 'classic_spell_throw_violet_dust';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1328348, 'classic_spell_throw_violet_dust');
