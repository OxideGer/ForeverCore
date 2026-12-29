-- 10060 Power Infusion cast on oneself: the buff for the target and the one for the priest count once. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id`=10060 AND `ScriptName`='classic_spell_pri_power_infusion';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (10060,'classic_spell_pri_power_infusion');
