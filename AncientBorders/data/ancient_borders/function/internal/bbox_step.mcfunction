# ancient_borders:internal/bbox_step
# Macro args (storage ancient_borders:ctx): id, idx

$execute store result score @s ab_p1x run data get storage ancient_borders:data zones[{id:$(id)}].points[$(idx)].x
$execute store result score @s ab_p1z run data get storage ancient_borders:data zones[{id:$(id)}].points[$(idx)].z

execute if score @s ab_p1x < @s ab_bx1 run scoreboard players operation @s ab_bx1 = @s ab_p1x
execute if score @s ab_p1x > @s ab_bx2 run scoreboard players operation @s ab_bx2 = @s ab_p1x
execute if score @s ab_p1z < @s ab_bz1 run scoreboard players operation @s ab_bz1 = @s ab_p1z
execute if score @s ab_p1z > @s ab_bz2 run scoreboard players operation @s ab_bz2 = @s ab_p1z

scoreboard players add @s ab_idx 1
execute store result storage ancient_borders:ctx idx int 1 run scoreboard players get @s ab_idx
execute if score @s ab_idx < @s ab_len run function ancient_borders:internal/bbox_step with storage ancient_borders:ctx
execute if score @s ab_idx >= @s ab_len run function ancient_borders:internal/bbox_save with storage ancient_borders:ctx
