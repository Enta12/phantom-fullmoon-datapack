# Total elapsed ticks of the overworld clock -> day number -> moon phase (0 = full moon)
execute store result score #ticks fullmoon run time query time
scoreboard players set #day_length fullmoon 24000
scoreboard players operation #ticks fullmoon /= #day_length fullmoon
scoreboard players set #cycle fullmoon 8
scoreboard players operation #ticks fullmoon %= #cycle fullmoon

# Phase 0 = full moon: phantoms allowed. Any other phase: no natural phantom spawn.
execute if score #ticks fullmoon matches 0 run gamerule minecraft:spawn_phantoms true
execute unless score #ticks fullmoon matches 0 run gamerule minecraft:spawn_phantoms false

schedule function fullmoon:check 600t
