# ancient_borders:internal/add_point_do
# Macro args (from storage ancient_borders:ctx): id, x, y, z, n
# Caps a zone at 64 points (index 63 = point 64).

$execute unless data storage ancient_borders:data zones[{id:$(id)}].points[63] run data modify storage ancient_borders:data zones[{id:$(id)}].points append value {x:$(x),y:$(y),z:$(z)}

$execute unless data storage ancient_borders:data zones[{id:$(id)}].points[63] run particle minecraft:squid_ink $(x).5 $(y) $(z).5 0.1 0.3 0.1 0 10
$execute unless data storage ancient_borders:data zones[{id:$(id)}].points[63] run playsound minecraft:block.sculk.spread block @s ~ ~ ~ 0.6 0.7
$execute unless data storage ancient_borders:data zones[{id:$(id)}].points[63] run tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Point ","color":"gray"},{"score":{"name":"@s","objective":"ab_pn"}},{"text":" placed.","color":"gray"}]

$execute if data storage ancient_borders:data zones[{id:$(id)}].points[63] run tellraw @s ["",{"text":"[Ancient Borders] ","color":"red"},{"text":"This zone already has the maximum of 64 points. Run /function ancient_borders:border/close.","color":"gray"}]
