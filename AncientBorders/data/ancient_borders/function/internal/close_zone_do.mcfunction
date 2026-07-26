# ancient_borders:internal/close_zone_do
# Macro args (storage ancient_borders:ctx): id

$execute store success score @s ab_cond if data storage ancient_borders:data zones[{id:$(id)}].points[2]
execute if score @s ab_cond matches 0 run tellraw @s ["",{"text":"[Ancient Borders] ","color":"red"},{"text":"Need at least 3 points to close a zone.","color":"gray"}]
$execute if score @s ab_cond matches 1 run data modify storage ancient_borders:data zones[{id:$(id)}].closed set value 1b
execute if score @s ab_cond matches 1 run tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Zone closed and is now active.","color":"gray"}]
