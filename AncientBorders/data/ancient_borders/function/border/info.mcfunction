# ancient_borders:border/info
# Lists every zone: id, name, point count, closed/active status.

scoreboard players set @s ab_zidx 0
execute store result score @s ab_zcount run data get storage ancient_borders:data zones
tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Zones:","color":"gray"}]
execute if score @s ab_zcount matches ..0 run tellraw @s [{"text":"  (none)","color":"dark_gray"}]
execute if score @s ab_zcount matches 1.. run execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_zidx
execute if score @s ab_zcount matches 1.. run function ancient_borders:internal/info_loop with storage ancient_borders:ctx
