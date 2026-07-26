# ancient_borders:internal/edge_step2
# Macro args (storage ancient_borders:ctx): zidx, idx, next

$execute store result score @s ab_p2x run data get storage ancient_borders:data zones[$(zidx)].points[$(next)].x
$execute store result score @s ab_p2z run data get storage ancient_borders:data zones[$(zidx)].points[$(next)].z

execute store success score @s ab_c1 if score @s ab_p1z > @s ab_pz
execute store success score @s ab_c2 if score @s ab_p2z > @s ab_pz
execute store success score @s ab_cond unless score @s ab_c1 = @s ab_c2
execute if score @s ab_cond matches 1 run function ancient_borders:internal/edge_cross

scoreboard players add @s ab_idx 1
execute store result storage ancient_borders:ctx idx int 1 run scoreboard players get @s ab_idx
execute if score @s ab_idx < @s ab_len run function ancient_borders:internal/edge_step with storage ancient_borders:ctx
execute if score @s ab_idx >= @s ab_len run function ancient_borders:internal/polygon_finish with storage ancient_borders:ctx
