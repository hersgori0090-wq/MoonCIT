# ancient_borders:internal/close_do

execute store result storage ancient_borders:ctx id int 1 run scoreboard players get @s ab_edit
function ancient_borders:internal/close_zone_do with storage ancient_borders:ctx
execute if score @s ab_cond matches 1 run function ancient_borders:internal/recalc_bbox with storage ancient_borders:ctx
execute if score @s ab_cond matches 1 run scoreboard players set @s ab_edit 0
