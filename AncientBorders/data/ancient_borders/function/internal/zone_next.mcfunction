# ancient_borders:internal/zone_next

scoreboard players add @s ab_zidx 1
execute if score @s ab_zidx < @s ab_zcount run execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_zidx
execute if score @s ab_zidx < @s ab_zcount run function ancient_borders:internal/zone_check with storage ancient_borders:ctx
