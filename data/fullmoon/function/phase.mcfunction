# /function fullmoon:phase -> tells the caller the current moon phase (0 = full moon)
execute store result score #ticks fullmoon run time query time
scoreboard players set #day_length fullmoon 24000
scoreboard players operation #ticks fullmoon /= #day_length fullmoon
scoreboard players set #cycle fullmoon 8
scoreboard players operation #ticks fullmoon %= #cycle fullmoon

execute if score #ticks fullmoon matches 0 run tellraw @s {"text":"Moon: full moon (phantoms can spawn tonight)","color":"yellow"}
execute if score #ticks fullmoon matches 1 run tellraw @s {"text":"Moon: waning gibbous","color":"gray"}
execute if score #ticks fullmoon matches 2 run tellraw @s {"text":"Moon: last quarter","color":"gray"}
execute if score #ticks fullmoon matches 3 run tellraw @s {"text":"Moon: waning crescent","color":"gray"}
execute if score #ticks fullmoon matches 4 run tellraw @s {"text":"Moon: new moon","color":"gray"}
execute if score #ticks fullmoon matches 5 run tellraw @s {"text":"Moon: waxing crescent","color":"gray"}
execute if score #ticks fullmoon matches 6 run tellraw @s {"text":"Moon: first quarter","color":"gray"}
execute if score #ticks fullmoon matches 7 run tellraw @s {"text":"Moon: waxing gibbous","color":"gray"}
tellraw @s [{"text":"Phase number: ","color":"gray"},{"score":{"name":"#ticks","objective":"fullmoon"}},{"text":" (0 = full, 8 days per cycle)"}]
