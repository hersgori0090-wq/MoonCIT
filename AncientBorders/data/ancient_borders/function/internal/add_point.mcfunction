# ancient_borders:internal/add_point
# Reads @s position and appends it to the zone (by id, stored in ab_edit) they are editing.

execute store result storage ancient_borders:ctx id int 1 run scoreboard players get @s ab_edit
execute store result storage ancient_borders:ctx x int 1 run data get entity @s Pos[0]
execute store result storage ancient_borders:ctx y int 1 run data get entity @s Pos[1]
execute store result storage ancient_borders:ctx z int 1 run data get entity @s Pos[2]

scoreboard players add @s ab_pn 1
execute store result storage ancient_borders:ctx n int 1 run scoreboard players get @s ab_pn

function ancient_borders:internal/add_point_do with storage ancient_borders:ctx
