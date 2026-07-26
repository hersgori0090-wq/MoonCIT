# ancient_borders:internal/zone_check_bbox
# Macro args (storage ancient_borders:ctx): zidx
# Cheap bounding-box early-out. If the player is nowhere near this zone's box, skip
# the expensive exact polygon test entirely. Buffer of 60 covers the 50-block warn radius.

$execute store result score @s ab_bx1 run data get storage ancient_borders:data zones[$(zidx)].bx1
$execute store result score @s ab_bx2 run data get storage ancient_borders:data zones[$(zidx)].bx2
$execute store result score @s ab_bz1 run data get storage ancient_borders:data zones[$(zidx)].bz1
$execute store result score @s ab_bz2 run data get storage ancient_borders:data zones[$(zidx)].bz2

scoreboard players operation @s ab_dx = @s ab_bx1
scoreboard players operation @s ab_dx -= @s ab_px
execute if score @s ab_dx matches ..0 run scoreboard players set @s ab_dx 0
scoreboard players operation @s ab_num = @s ab_px
scoreboard players operation @s ab_num -= @s ab_bx2
execute if score @s ab_num matches ..0 run scoreboard players set @s ab_num 0
execute if score @s ab_num > @s ab_dx run scoreboard players operation @s ab_dx = @s ab_num

scoreboard players operation @s ab_dpz = @s ab_bz1
scoreboard players operation @s ab_dpz -= @s ab_pz
execute if score @s ab_dpz matches ..0 run scoreboard players set @s ab_dpz 0
scoreboard players operation @s ab_num = @s ab_pz
scoreboard players operation @s ab_num -= @s ab_bz2
execute if score @s ab_num matches ..0 run scoreboard players set @s ab_num 0
execute if score @s ab_num > @s ab_dpz run scoreboard players operation @s ab_dpz = @s ab_num

scoreboard players operation @s ab_bboxd = @s ab_dx
execute if score @s ab_dpz > @s ab_bboxd run scoreboard players operation @s ab_bboxd = @s ab_dpz

execute if score @s ab_bboxd matches ..60 run function ancient_borders:internal/edge_loop_start with storage ancient_borders:ctx
execute if score @s ab_bboxd matches 61.. run function ancient_borders:internal/zone_next
