# ancient_borders:internal/info_loop
# Macro args (storage ancient_borders:ctx): zidx

$execute store result score @s ab_len run data get storage ancient_borders:data zones[$(zidx)].points
$tellraw @s [{"text":"  #","color":"dark_gray"},{"nbt":"zones[$(zidx)].id","storage":"ancient_borders:data"},{"text":" ","color":"gray"},{"nbt":"zones[$(zidx)].name","storage":"ancient_borders:data","color":"white"},{"text":" - ","color":"dark_gray"},{"score":{"name":"@s","objective":"ab_len"},"color":"gray"},{"text":" pts - closed:","color":"dark_gray"},{"nbt":"zones[$(zidx)].closed","storage":"ancient_borders:data","color":"gray"}]

scoreboard players add @s ab_zidx 1
execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_zidx
execute if score @s ab_zidx < @s ab_zcount run function ancient_borders:internal/info_loop with storage ancient_borders:ctx
