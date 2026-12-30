# Creature Health

Separate creature health for the open world, for dungeons and for raids. The server's own `Rate.Creature.HP.*` settings apply
everywhere at once: tougher mobs in the open world also make the helpers of raid bosses tougher.

* Build: `-DBUILD_CREATURE_HEALTH=1`
* Switch on: `CreatureHealth.Enable = 1` in `worldserver.conf.d/creature_health.conf`
* Values: `CreatureHealth.World.<Rank>`, `CreatureHealth.Dungeon.<Rank>` and `CreatureHealth.Raid.<Rank>`, ranks `Normal`, `Elite`, `Rare`, `RareElite`, `Boss`
  (1 = the health of WoW Forever)
* `.reload config` is enough; a creature takes the new value at its next spawn.

With Dungeon Ascension on, the dungeon values multiply its health for tier and group size. Battlegrounds keep the server's rates. Damage, and everything that belongs
to a player, stays as it is. No core changes: the module uses the `AllCreatureScript::OverrideCreatureRates` hook.
