# ancient_borders:internal/polygon_finish
# Macro args (storage ancient_borders:ctx): zidx
# Odd crossing count = inside the polygon.

scoreboard players operation @s ab_cnt %= #const ab_two
execute if score @s ab_cnt matches 1 run scoreboard players set @s ab_insideflag 1

execute if score @s ab_cnt matches 0 run execute store success score @s ab_cond if score @s ab_bboxd < @s ab_mindist
execute if score @s ab_cnt matches 0 run execute if score @s ab_cond matches 1 run scoreboard players operation @s ab_mindist = @s ab_bboxd
execute if score @s ab_cnt matches 0 run execute if score @s ab_cond matches 1 run scoreboard players operation @s ab_nearzone = @s ab_zidx

function ancient_borders:internal/zone_next
