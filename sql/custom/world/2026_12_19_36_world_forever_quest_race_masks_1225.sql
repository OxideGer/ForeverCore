-- Quest race masks as on WoW Forever live (EG Link live quest data, CC BY 4.0, builds 71427/71542).
-- Desperate Prayer (priest, 7 city copies): live dwarf only; we also offered it to humans.
-- Your First Riding Wolf: live orc only; we also offered it to tauren (they have Your First Riding Kodo).
-- The Great Cat Spirit 98393 / To Darnassus 98397 (druid): live night elf (+ the live mask's high bit); we offered all Alliance races.
UPDATE `quest_template` SET `AllowableRaces`=4 WHERE `ID` IN (5634,5635,5636,5637,5638,5639,5640);
UPDATE `quest_template` SET `AllowableRaces`=2 WHERE `ID`=96994;
UPDATE `quest_template` SET `AllowableRaces`=0x100000008 WHERE `ID` IN (98393,98397);
