-- Teleport: Orgrimmar (3567) puts the mage where live does: upstairs in the Valley of Spirits mage hall, next to Thuul.
-- 2026_11_10_98 moved it to the Valley of Strength. Live captures show the arrival spot (1469.96, -4222.51, 58.9938, facing 0)
-- 113 times in 6 sessions, and EG Link (CC BY 4.0) shows the same spot for every Teleport: Orgrimmar it saw, in 13 builds.
-- z 58.99 is the upper floor there (the trainers below stand at 42.96). The mage portal (17609) has no live sample and stays.
-- Safe to run again.
UPDATE `spell_target_position` SET `MapID`=1, `PositionX`=1469.96, `PositionY`=-4222.51, `PositionZ`=58.9938, `Orientation`=0
  WHERE `ID`=3567 AND `EffectIndex`=0;
