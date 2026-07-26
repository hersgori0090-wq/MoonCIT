# ancient_borders:internal/bbox_save
# Macro args (storage ancient_borders:ctx): id

$execute store result storage ancient_borders:data zones[{id:$(id)}].bx1 int 1 run scoreboard players get @s ab_bx1
$execute store result storage ancient_borders:data zones[{id:$(id)}].bx2 int 1 run scoreboard players get @s ab_bx2
$execute store result storage ancient_borders:data zones[{id:$(id)}].bz1 int 1 run scoreboard players get @s ab_bz1
$execute store result storage ancient_borders:data zones[{id:$(id)}].bz2 int 1 run scoreboard players get @s ab_bz2
$tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Bounding box recalculated for zone id $(id).","color":"gray"}]
