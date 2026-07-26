# ancient_borders:internal/recalc_bbox
# Macro args (storage ancient_borders:ctx): id
# Computes and caches a bounding box for the zone, used as a cheap early-out before the full polygon test.

$execute store result score @s ab_len run data get storage ancient_borders:data zones[{id:$(id)}].points
scoreboard players set @s ab_idx 0
$execute store result score @s ab_bx1 run data get storage ancient_borders:data zones[{id:$(id)}].points[0].x
$execute store result score @s ab_bx2 run data get storage ancient_borders:data zones[{id:$(id)}].points[0].x
$execute store result score @s ab_bz1 run data get storage ancient_borders:data zones[{id:$(id)}].points[0].z
$execute store result score @s ab_bz2 run data get storage ancient_borders:data zones[{id:$(id)}].points[0].z
execute store result storage ancient_borders:ctx idx int 1 run scoreboard players get @s ab_idx
function ancient_borders:internal/bbox_step with storage ancient_borders:ctx
