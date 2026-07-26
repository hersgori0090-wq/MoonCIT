# ancient_borders:internal/warn
# 10-50 blocks out: rare, quiet dread using the nearest zone's own particle/sound style.
# Never constant - throttled and randomized.

execute if score @s ab_ambcool matches 1.. run scoreboard players remove @s ab_ambcool 1
execute if score @s ab_ambcool matches 1.. run return 0
scoreboard players set @s ab_ambcool 30

execute store result score @s ab_rand run random value 1..20
execute if score @s ab_rand matches 1 run effect give @s minecraft:darkness 4 0 true
execute if score @s ab_rand matches 1..7 run execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_nearzone
execute if score @s ab_rand matches 1..7 run function ancient_borders:internal/warn_styled with storage ancient_borders:ctx
