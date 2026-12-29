-- Creature auras as live, part 2: the rest of the player-cast auras from the 70124 beta import (2026_10_01_03).
-- That import stored every aura it saw on a creature as permanent, including buffs and debuffs players had cast on it
-- (Arcane Intellect, Blessings, Mark of the Wild, Power Word: Fortitude, Unending Breath, Hunter's Mark, stings, Judgements,
-- campfire and Boosted buffs). No creature casts these on itself, so they come off. Only exact current values are changed;
-- auras a creature really owns stay in the same row.

UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=80 AND `auras`='772'; -- Rend
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1519 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1738 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20029779 AND `auras`='1283391';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1740 AND `auras`='19740'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1744 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20034113 AND `auras`='1283391';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1745 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=1746 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2118 AND `auras`='19740'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2129 AND `auras`='1244'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2140 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2181 AND `auras`='770'; -- Faerie Fire
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20037560 AND `auras`='770';
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20037565 AND `auras`='770';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2209 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2210 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2314 AND `auras`='1459'; -- Arcane Intellect
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20031919 AND `auras`='1459';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2396 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20015516 AND `auras`='1283391';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=2934 AND `auras`='1244'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3033 AND `auras`='5234'; -- Mark of the Wild
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3044 AND `auras`='1243'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3045 AND `auras`='1245'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3047 AND `auras`='1459'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3049 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20026776 AND `auras`='1460';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3483 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3615 AND `auras`='1245'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=3814 AND `auras`='1094'; -- Immolate
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4309 AND `auras`='6756'; -- Mark of the Wild
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4551 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4564 AND `auras`='5697'; -- Unending Breath
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4568 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4605 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=4775 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=5498 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=5639 AND `auras`='5234'; -- Mark of the Wild
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20001903 AND `auras`='5234';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=5695 AND `auras`='1243'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=6741 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=7489 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=11044 AND `auras`='20217'; -- Blessing of Kings
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=11750 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=11802 AND `auras`='5232'; -- Mark of the Wild
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=11870 AND `auras`='20217'; -- Blessing of Kings
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=12019 AND `auras`='5232'; -- Mark of the Wild
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=12423 AND `auras`='1126'; -- Mark of the Wild
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=20081085 AND `auras`='1126';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=15683 AND `auras`='1460 20217'; -- Arcane Intellect, Blessing of Kings
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=15684 AND `auras`='19742'; -- Blessing of Wisdom
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=246152 AND `auras`='19834'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=251115 AND `auras`='1978'; -- Serpent Sting
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=251507 AND `auras`='19740'; -- Blessing of Might
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=251523 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=251902 AND `auras`='1229736 1230164'; -- Boosted Attack Power, Campfire
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=251906 AND `auras`='1229519 1229736 1230098 1230164'; -- Boosted Attack Power, Boosted Critical Chance, Boosted Stats, Campfire
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=252172 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=252373 AND `auras`='1460'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=252376 AND `auras`='5232'; -- Mark of the Wild
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=253283 AND `auras`='1130'; -- Hunter's Mark
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254082 AND `auras`='1229736 1230164'; -- Boosted Attack Power, Campfire
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254087 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254088 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254089 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254358 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=254360 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=256930 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257018 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257019 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257020 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257021 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257022 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257024 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=257196 AND `auras`='1130'; -- Hunter's Mark
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=259433 AND `auras`='21183'; -- Judgement of the Crusader
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=260430 AND `auras`='1776'; -- Gouge
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=263646 AND `auras`='1461'; -- Arcane Intellect
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=265944 AND `auras`='1243'; -- Power Word: Fortitude
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=267354 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=267357 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=267358 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=267364 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=271913 AND `auras`='1229451'; -- Boosted Rest
UPDATE `creature_addon` SET `auras`=NULL WHERE `guid`=21200406 AND `auras`='1229451';
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=276020 AND `auras`='20188'; -- Judgement of the Crusader
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=276793 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=276796 AND `auras`='1283391'; -- Campfire Nearby
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=276797 AND `auras`='1283391'; -- Campfire Nearby
