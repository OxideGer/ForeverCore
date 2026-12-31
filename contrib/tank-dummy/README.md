# Tank Dummy (optional)

A training dummy that hits back like a raid boss, for testing tanks and healers, players or bots, without a raid.

- Level 63 elite with a raid boss's armor. It hits as hard as Garr: 1977 to 2621 every 2 seconds before armor.
- It can't be killed and never moves. It fights only when attacked and gives no experience or loot.
- One stands beside the Boss Dummies outside Stormwind, one outside Orgrimmar.
- Bots don't attack dummies on their own. Order them to attack it.

It is data only: no build, no core change. The original dummies stay as they are.

**Install:** copy `tank_dummy.sql` to the server's `sql/custom/world` as `2027_02_08_08_world_tank_dummy.sql` and restart the
worldserver. To change the damage, edit the three values at the top of the file and restart.

**Remove:** delete the file from `sql/custom/world`, run `tank_dummy_uninstall.sql` on the world database and restart.
