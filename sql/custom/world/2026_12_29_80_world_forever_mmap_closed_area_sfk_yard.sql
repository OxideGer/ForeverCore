-- Shadowfang Keep: the terrain grid under the courtyard, the kitchen and the stables (z 66-77.4, real floors 79.8 and 76.2), and the ditch
-- south of the yard. The boxes 1-9 (bug 652) end at y 2176. In full bot runs of 2026-12-29 the tank and the hunter dropped through the
-- paving onto this layer, and the group stood at -209.1 2243.2 75.5, one wall from Razorclaw, until the run timed out.
-- The layer has no polygon in common with the real floor (separate parts of the navmesh of tile 32,27), and no creature spawn stands on
-- it. Each box closes only the polygons with every corner inside it; none of them holds a polygon of the real floor. Two hidden polygons
-- under the stables (#2374 #2455, z 74.0-76.6) stay open: a box around them also holds two triangles of the real stable floor. Box 18 closes
-- the rest of the layer east of the hall in tile 32,28 (boxes 2-4 end at x -191.9). Safe to run again.
DELETE FROM `mmap_closed_area` WHERE `id` BETWEEN 10 AND 18;
INSERT INTO `mmap_closed_area` (`id`,`map`,`min_x`,`max_x`,`min_y`,`max_y`,`min_z`,`max_z`,`comment`) VALUES
(10,33,-249.35,-189.05,2133.32,2257.61,73.15,77.44,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(11,33,-221.35,-172.52,2224.25,2287.21,68.88,75.31,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(12,33,-192.02,-170.65,2175.99,2225.08,74.48,77.44,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(13,33,-241.08,-170.65,2261.32,2279.21,66.21,73.98,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(14,33,-233.88,-175.19,2242.12,2263.75,73.15,77.18,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(15,33,-174.15,-170.65,2218.65,2258.68,73.68,77.44,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(16,33,-249.62,-240.25,2147.45,2157.35,69.15,73.98,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(17,33,-234.68,-220.52,2246.12,2261.35,74.21,77.44,'Shadowfang Keep: the grid under the courtyard, kitchen and stables'),
(18,33,-192.1,-181.8,2107.9,2133.4,77.2,78.15,'Shadowfang Keep: the grid east of the hall, south of the tile border');
