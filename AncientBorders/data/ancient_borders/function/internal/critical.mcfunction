# ancient_borders:internal/critical
# Within 10 blocks: warden cue + the nearest zone's own style, then a short beat, then death.

execute if score @s ab_cool matches 1.. run return 0
execute if score @s ab_pending matches 1 run return 0

playsound minecraft:entity.warden.roar hostile @s ~ ~ ~ 1.0 0.6
effect give @s minecraft:darkness 5 0 true
particle minecraft:ash ~ ~1 ~ 1 1 1 0.02 10
execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_nearzone
function ancient_borders:internal/warn_styled with storage ancient_borders:ctx

scoreboard players set @s ab_pending 1
scoreboard players set @s ab_cool 3
