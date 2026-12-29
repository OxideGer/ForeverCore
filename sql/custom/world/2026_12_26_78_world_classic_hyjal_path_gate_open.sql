-- The Hyjal path gate in Darkwhisper Gorge (Doodad_HyjalGate01 177307, VMaNGOS spawn 49094): VMaNGOS has it shut, as the way
-- into Hyjal was in 1.12. On live WoW Forever the Hyjal Summit raid is open since 9 Dec 2026 and its portal (630537, our
-- areatrigger 48181900 at 4867.9 -3377.8) lies about 600 yd past the gate, so the gate stands open: a shut gate could keep
-- players from walking to the raid. Live still shows the object (EG Link sightings). Undo: set `state` back to 1.
UPDATE `gameobject` SET `state` = 0 WHERE `guid` = 30049094 AND `id` = 177307;
