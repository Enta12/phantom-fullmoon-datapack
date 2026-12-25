# Full Moon Phantoms — datapack

Phantoms only spawn naturally during the night of a **full moon**. On the other seven nights of the moon cycle they do not appear.

## How it works

Every 30 seconds, `fullmoon:check` reads the overworld clock, computes the moon phase (day number modulo 8, where 0 is the full moon) and sets the `minecraft:spawn_phantoms` gamerule accordingly. The gamerule is `true` only on full moon days and `false` otherwise.

Phantoms that already exist are not removed, and phantoms from spawners, commands or eggs are unaffected.

## Install

Copy this folder into `<world>/datapacks/` (or zip it so `pack.mcmeta` is at the root) and run `/reload`.

## Notes

- Targets the same pack format as the other datapacks in this account (`pack_format` 88, up to 129.0).
- The datapack owns the `spawn_phantoms` gamerule while it is enabled: changing it by hand is overwritten at the next check.
- Moon phase is derived from `time query time` (total ticks of the default clock) / 24000 mod 8. It has not been tested in-game yet.

## Check the moon

`/function fullmoon:phase` tells you the current moon phase and whether phantoms can spawn tonight.
