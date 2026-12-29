-- Glyph Chasing 8309: the three Glyphed Crystals of the Silithus hives give their rubbing through a gossip line, but the cast row
-- was "no repeat". A crystal is never reset, so only the first player after a restart got the rubbing; everyone after that chose
-- the line and got nothing. Every player now gets it (the rubbings are unique, so nobody gets two).
-- Safe to run again.
UPDATE `smart_scripts` SET `event_flags`=`event_flags`&~1 WHERE `source_type`=1 AND `id`=1 AND `event_type`=61 AND `action_type`=85
  AND ((`entryorguid`=180453 AND `action_param1`=24807) OR (`entryorguid`=180454 AND `action_param1`=24806) OR (`entryorguid`=180455 AND `action_param1`=24805));
