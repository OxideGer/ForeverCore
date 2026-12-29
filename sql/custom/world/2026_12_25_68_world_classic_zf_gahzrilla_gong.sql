-- Zul'Farrak, Gong of Zul'Farrak (event 2488): Gahz'rilla left after 5 minutes out of combat, so a wipe or a slow pull lost him
-- for the run (the gong is gone for the instance's life once struck). VMaNGOS keeps him an hour and puts the plain gong (20901)
-- back in its place while the struck one is away. Safe to run again.
DELETE FROM `event_scripts` WHERE `id`=2488;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`,`Comment`) VALUES
(2488,0,9,30209001,3600,0,0,0,0,0,'Gong of Zul''Farrak - Respawn the plain gong (VMaNGOS)'),
(2488,2,10,7273,3600000,0,1665.56,1187.32,6.64,3.9,'Gong of Zul''Farrak - Summon Gahz''rilla for an hour (VMaNGOS)');
