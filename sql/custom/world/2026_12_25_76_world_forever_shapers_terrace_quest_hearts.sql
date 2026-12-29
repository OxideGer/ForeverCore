-- The Shaper's Terrace: the two hearts of live quest "Heart of Flesh, Heart of Stone" (99019/99020, Loren Ravenlock; EG Link
-- quests, CC BY 4.0): Direhorn Matriarch's Heart 285951 from the Direhorn Matriarch 262127 and Stone Heart of the Watcher 285952
-- from Nanaya 261809 (boss named in the quest text; LibForeverLoot lists the same bosses). Quest drops only, so they do nothing
-- until a player has the quest. Chance INFERRED (one of each needed, no live drop count).
DELETE FROM `creature_loot_template` WHERE (`Entry`=262127 AND `Item`=285951) OR (`Entry`=261809 AND `Item`=285952);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(262127,0,285951,100,1,1,0,1,1,'Direhorn Matriarch: Direhorn Matriarch''s Heart, quest 99019/99020 (chance INFERRED)'),
(261809,0,285952,100,1,1,0,1,1,'Nanaya: Stone Heart of the Watcher, quest 99019/99020 (chance INFERRED)');
