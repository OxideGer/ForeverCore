-- Dalaran city guides (Darthalia Ebonscorch 32679 and the other guides on gossip menu 10043) point to Northrend.
-- Their directions (points_of_interest of menu 10043 and every menu under it, 53 places) still carry the Northrend
-- Dalaran coordinates (x 5600-6000 on map 571), so in our Dalaran over the Alterac crater the map flag never shows.
-- Our Dalaran is the same city turned and moved: 9 citizens that stand at the same spot in both (Amisi Azuregaze,
-- Karandonna, Anthony Durain, Christi Stockton, Darahir and others, TDB 335 map 571 vs our map 0) give a fit of
-- rotation -65.97 degrees, x' = 0.40720 x + 0.91334 y - 2705.47, y' = -0.91334 x + 0.40720 y + 5352.48, z' = z - 551.3,
-- off by 0.1-3.2 yd on those 9. Check on the result: the stable master place lands 0.5 yd from Talia Softglen, the
-- inn 3 yd from Amisi Azuregaze, the two banks next to their tellers. INFERRED from the city fit (no live guide capture).
-- Each row only changes while it still has the Northrend coordinates.

UPDATE `points_of_interest` SET `PositionX`=284.94, `PositionY`=152.74, `PositionZ`=99.33 WHERE `ID`=2158 AND `PositionX`>5000; -- Dalaran Northern Bank
UPDATE `points_of_interest` SET `PositionX`=219.5, `PositionY`=480.31, `PositionZ`=100.69 WHERE `ID`=2159 AND `PositionX`>5000; -- Dalaran Southern Bank
UPDATE `points_of_interest` SET `PositionX`=381.29, `PositionY`=381.1, `PositionZ`=110.57 WHERE `ID`=2161 AND `PositionX`>5000; -- Dalaran Violet Citadel
UPDATE `points_of_interest` SET `PositionX`=331.63, `PositionY`=315.41, `PositionZ`=90.7 WHERE `ID`=2162 AND `PositionX`>5000; -- Dalaran Enchanting Trainer
UPDATE `points_of_interest` SET `PositionX`=322.64, `PositionY`=285.76, `PositionZ`=91.97 WHERE `ID`=2163 AND `PositionX`>5000; -- Dalaran Inscription Trainer
UPDATE `points_of_interest` SET `PositionX`=318.44, `PositionY`=267.58, `PositionZ`=93.51 WHERE `ID`=2164 AND `PositionX`>5000; -- Dalaran Herbalism Trainer
UPDATE `points_of_interest` SET `PositionX`=360.82, `PositionY`=300.41, `PositionZ`=89.26 WHERE `ID`=2165 AND `PositionX`>5000; -- Dalaran First Aid Trainer
UPDATE `points_of_interest` SET `PositionX`=371.11, `PositionY`=283.46, `PositionZ`=89.07 WHERE `ID`=2166 AND `PositionX`>5000; -- Dalaran Tailoring Trainer
UPDATE `points_of_interest` SET `PositionX`=383.53, `PositionY`=266.56, `PositionZ`=89.73 WHERE `ID`=2167 AND `PositionX`>5000; -- Dalaran Skinning Trainer
UPDATE `points_of_interest` SET `PositionX`=383.44, `PositionY`=266.5, `PositionZ`=89.73 WHERE `ID`=2168 AND `PositionX`>5000; -- Dalaran Leatherworking Trainer
UPDATE `points_of_interest` SET `PositionX`=370.5, `PositionY`=241.41, `PositionZ`=90.84 WHERE `ID`=2169 AND `PositionX`>5000; -- Dalaran Engineering Trainer
UPDATE `points_of_interest` SET `PositionX`=353.11, `PositionY`=234.97, `PositionZ`=91.22 WHERE `ID`=2170 AND `PositionX`>5000; -- Dalaran Mining Trainer
UPDATE `points_of_interest` SET `PositionX`=320.65, `PositionY`=237.1, `PositionZ`=92.2 WHERE `ID`=2171 AND `PositionX`>5000; -- Dalaran Blacksmithing Trainer
UPDATE `points_of_interest` SET `PositionX`=336.4, `PositionY`=258.72, `PositionZ`=91.94 WHERE `ID`=2172 AND `PositionX`>5000; -- Dalaran Alchemy Trainer
UPDATE `points_of_interest` SET `PositionX`=345.56, `PositionY`=281.54, `PositionZ`=91.79 WHERE `ID`=2173 AND `PositionX`>5000; -- Dalaran Jewelcrafting Trainer
UPDATE `points_of_interest` SET `PositionX`=334.4, `PositionY`=190.85, `PositionZ`=90.15 WHERE `ID`=2174 AND `PositionX`>5000; -- Dalaran Antonidas Memorial
UPDATE `points_of_interest` SET `PositionX`=260.99, `PositionY`=226.86, `PositionZ`=98.08 WHERE `ID`=2175 AND `PositionX`>5000; -- Dalaran Barber
UPDATE `points_of_interest` SET `PositionX`=246.35, `PositionY`=225.45, `PositionZ`=98.99 WHERE `ID`=2176 AND `PositionX`>5000; -- Dalaran Wine & Cheese
UPDATE `points_of_interest` SET `PositionX`=193.48, `PositionY`=243.03, `PositionZ`=101.36 WHERE `ID`=2177 AND `PositionX`>5000; -- Dalaran Pet Store
UPDATE `points_of_interest` SET `PositionX`=190.7, `PositionY`=284.03, `PositionZ`=101.42 WHERE `ID`=2178 AND `PositionX`>5000; -- Dalaran Mage Trainer
UPDATE `points_of_interest` SET `PositionX`=158.28, `PositionY`=300.37, `PositionZ`=100.34 WHERE `ID`=2179 AND `PositionX`>5000; -- Dalaran Ranged Weapons
UPDATE `points_of_interest` SET `PositionX`=205.72, `PositionY`=347.29, `PositionZ`=98.79 WHERE `ID`=2180 AND `PositionX`>5000; -- Dalaran Visitor Center
UPDATE `points_of_interest` SET `PositionX`=178.08, `PositionY`=367.31, `PositionZ`=97.23 WHERE `ID`=2181 AND `PositionX`>5000; -- Dalaran Melee Weapons
UPDATE `points_of_interest` SET `PositionX`=172.9, `PositionY`=412.41, `PositionZ`=96.94 WHERE `ID`=2182 AND `PositionX`>5000; -- Dalaran General & Trade Store
UPDATE `points_of_interest` SET `PositionX`=178.99, `PositionY`=428.55, `PositionZ`=96.81 WHERE `ID`=2183 AND `PositionX`>5000; -- Dalaran Leather & Mail Armor
UPDATE `points_of_interest` SET `PositionX`=191.91, `PositionY`=438.7, `PositionZ`=96.68 WHERE `ID`=2184 AND `PositionX`>5000; -- Dalaran Staves & Wands
UPDATE `points_of_interest` SET `PositionX`=281.69, `PositionY`=344.71, `PositionZ`=95.8 WHERE `ID`=2185 AND `PositionX`>5000; -- Dalaran Cloth Armor & Clothing
UPDATE `points_of_interest` SET `PositionX`=293.09, `PositionY`=323.23, `PositionZ`=95.75 WHERE `ID`=2186 AND `PositionX`>5000; -- Dalaran Toy Store
UPDATE `points_of_interest` SET `PositionX`=257.45, `PositionY`=270.29, `PositionZ`=96.21 WHERE `ID`=2187 AND `PositionX`>5000; -- Dalaran Inn
UPDATE `points_of_interest` SET `PositionX`=271.25, `PositionY`=383.58, `PositionZ`=92.03 WHERE `ID`=2188 AND `PositionX`>5000; -- Dalaran Fruit Vendor
UPDATE `points_of_interest` SET `PositionX`=273.36, `PositionY`=213.78, `PositionZ`=95.35 WHERE `ID`=2189 AND `PositionX`>5000; -- Dalaran Pie, Pastry & Cake
UPDATE `points_of_interest` SET `PositionX`=357.19, `PositionY`=349.65, `PositionZ`=89.17 WHERE `ID`=2190 AND `PositionX`>5000; -- Dalaran Western Sewer Entrance
UPDATE `points_of_interest` SET `PositionX`=161.84, `PositionY`=277.48, `PositionZ`=98.34 WHERE `ID`=2191 AND `PositionX`>5000; -- Dalaran Eastern Sewer Entrance
UPDATE `points_of_interest` SET `PositionX`=69.29, `PositionY`=358.05, `PositionZ`=101.36 WHERE `ID`=2192 AND `PositionX`>5000; -- Dalaran Violet Hold
UPDATE `points_of_interest` SET `PositionX`=223.43, `PositionY`=245.27, `PositionZ`=99.55 WHERE `ID`=2193 AND `PositionX`>5000; -- Dalaran Sunreaver's Sanctuary
UPDATE `points_of_interest` SET `PositionX`=167.72, `PositionY`=189.38, `PositionZ`=90.8 WHERE `ID`=2194 AND `PositionX`>5000; -- Dalaran Horde Inn
UPDATE `points_of_interest` SET `PositionX`=292.86, `PositionY`=384.78, `PositionZ`=90.38 WHERE `ID`=2195 AND `PositionX`>5000; -- Dalaran Silver Enclave
UPDATE `points_of_interest` SET `PositionX`=247.81, `PositionY`=393.88, `PositionZ`=94.84 WHERE `ID`=2196 AND `PositionX`>5000; -- Dalaran Alliance Inn
UPDATE `points_of_interest` SET `PositionX`=242.3, `PositionY`=311.34, `PositionZ`=96.49 WHERE `ID`=2197 AND `PositionX`>5000; -- Dalaran Runeweaver Square
UPDATE `points_of_interest` SET `PositionX`=171.67, `PositionY`=314.34, `PositionZ`=99.15 WHERE `ID`=2198 AND `PositionX`>5000; -- Dalaran Flowers
UPDATE `points_of_interest` SET `PositionX`=178.31, `PositionY`=392.03, `PositionZ`=95.4 WHERE `ID`=2271 AND `PositionX`>5000; -- Dalaran Fishing Fountain
UPDATE `points_of_interest` SET `PositionX`=285.04, `PositionY`=247.95, `PositionZ`=93.91 WHERE `ID`=2287 AND `PositionX`>5000; -- Dalaran Well
UPDATE `points_of_interest` SET `PositionX`=209.25, `PositionY`=399.82, `PositionZ`=97.36 WHERE `ID`=2288 AND `PositionX`>5000; -- Dalaran Eventide
UPDATE `points_of_interest` SET `PositionX`=377.21, `PositionY`=319.96, `PositionZ`=89.54 WHERE `ID`=2289 AND `PositionX`>5000; -- Dalaran Cemetary
UPDATE `points_of_interest` SET `PositionX`=309.97, `PositionY`=223.07, `PositionZ`=92.2 WHERE `ID`=2290 AND `PositionX`>5000; -- Dalaran Plate Armor & Shields
UPDATE `points_of_interest` SET `PositionX`=312.98, `PositionY`=385.55, `PositionZ`=90.38 WHERE `ID`=2291 AND `PositionX`>5000; -- Dalaran Reagents
UPDATE `points_of_interest` SET `PositionX`=362.38, `PositionY`=261.29, `PositionZ`=88.39 WHERE `ID`=2293 AND `PositionX`>5000; -- Dalaran Trade District
UPDATE `points_of_interest` SET `PositionX`=72.17, `PositionY`=225.23, `PositionZ`=107.45 WHERE `ID`=2294 AND `PositionX`>5000; -- Dalaran Flight Master
UPDATE `points_of_interest` SET `PositionX`=133.67, `PositionY`=233.44, `PositionZ`=106.4 WHERE `ID`=2295 AND `PositionX`>5000; -- Dalaran Krasus' Landing
UPDATE `points_of_interest` SET `PositionX`=190.03, `PositionY`=227.67, `PositionZ`=101.36 WHERE `ID`=2296 AND `PositionX`>5000; -- Dalaran Stable Master
UPDATE `points_of_interest` SET `PositionX`=226.28, `PositionY`=361.7, `PositionZ`=98.84 WHERE `ID`=2297 AND `PositionX`>5000; -- Dalaran Trinkets
UPDATE `points_of_interest` SET `PositionX`=236.62, `PositionY`=167.07, `PositionZ`=58.49 WHERE `ID`=2328 AND `PositionX`>5000; -- Dalaran Locksmith
UPDATE `points_of_interest` SET `PositionX`=273.34, `PositionY`=269.77, `PositionZ`=96.21 WHERE `ID`=2540 AND `PositionX`>5000; -- Dalaran Archaeology Trainer
