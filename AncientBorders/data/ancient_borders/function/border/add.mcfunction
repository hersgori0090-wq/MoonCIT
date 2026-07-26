# ancient_borders:border/add
# Usage:  /function ancient_borders:border/add {name:"pale"}
# Starts a new border zone and hands the caller the marker tool.

$data modify storage ancient_borders:ctx name set value "$(name)"

execute store result score @s ab_edit run data get storage ancient_borders:data next_id
execute store result storage ancient_borders:ctx id int 1 run scoreboard players get @s ab_edit
scoreboard players set @s ab_pn 0

scoreboard players operation @s ab_idx = @s ab_edit
scoreboard players add @s ab_idx 1
execute store result storage ancient_borders:data next_id int 1 run scoreboard players get @s ab_idx

function ancient_borders:internal/add_zone_do with storage ancient_borders:ctx
function ancient_borders:give_tool
