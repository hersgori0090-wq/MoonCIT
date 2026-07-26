# ancient_borders:internal/edge_loop_start
# Macro args (storage ancient_borders:ctx): zidx

$execute store result score @s ab_len run data get storage ancient_borders:data zones[$(zidx)].points
scoreboard players set @s ab_idx 0
scoreboard players set @s ab_cnt 0
execute store result storage ancient_borders:ctx idx int 1 run scoreboard players get @s ab_idx
function ancient_borders:internal/edge_step with storage ancient_borders:ctx
