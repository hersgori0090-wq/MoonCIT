# ancient_borders:internal/grave_tick
# Runs "as" each grave marker entity (see tick.mcfunction). Graves expire after 5 minutes.

scoreboard players remove @s ab_life 1
execute if score @s ab_life matches ..0 run kill @s
