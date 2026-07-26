# ancient_borders:internal/edge_step
# Macro args (storage ancient_borders:ctx): zidx, idx
# Ray-casting point-in-polygon test, one edge (points[idx] -> points[next]) per call.

scoreboard players operation @s ab_next = @s ab_idx
scoreboard players add @s ab_next 1
execute if score @s ab_next >= @s ab_len run scoreboard players set @s ab_next 0

$execute store result score @s ab_p1x run data get storage ancient_borders:data zones[$(zidx)].points[$(idx)].x
$execute store result score @s ab_p1z run data get storage ancient_borders:data zones[$(zidx)].points[$(idx)].z
execute store result storage ancient_borders:ctx next int 1 run scoreboard players get @s ab_next
function ancient_borders:internal/edge_step2 with storage ancient_borders:ctx
