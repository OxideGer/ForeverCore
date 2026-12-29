-- 96241 Talkin' bout Toxins, Mon: the Toxin Extractor (1291549) only works on a target that carries aura 1291928
-- (SpellAuraRestrictions TargetAuraSpell in the client data), and the Gnawed Corpses (264096) never had it, so every use
-- failed with "no target". The corpses now carry it; they still lie dead (stand state 7). No per-spawn creature_addon row
-- exists for them (guids 26409600-26409603), so the template row applies to all four.
UPDATE `creature_template_addon` SET `auras`='1291928' WHERE `entry`=264096 AND `StandState`=7;
