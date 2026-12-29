-- Ten pet trainers sold hunters some of the pet's own spells (see world 2026_12_27_56): the hunter kept the pet's health, armor or
-- resistance bonus. Take them out of the hunters' spellbooks; the pets' own abilities (pet_spell) stay. Safe to run again.
DELETE cs FROM `character_spell` cs INNER JOIN `characters` c ON c.`guid` = cs.`guid` WHERE c.`class` = 3 AND cs.`spell` IN
(4188,4189,4190,4191,4192,4193,4194,14917,14918,14919,14920,24439,24444,24445,24447,24448,24449,24497,24500,24501,24502,24503,24504,24505,
24506,24507,24549,24550,24551,24552,24553,24554,24555);
