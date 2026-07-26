# ancient_borders:internal/teleport_safe

effect give @s minecraft:slow_falling 5 0 true
effect give @s minecraft:fire_resistance 5 0 true
execute unless data storage ancient_borders:data safe run data modify storage ancient_borders:data safe set value {x:0,y:100,z:0}
data modify storage ancient_borders:ctx sx set from storage ancient_borders:data safe.x
data modify storage ancient_borders:ctx sy set from storage ancient_borders:data safe.y
data modify storage ancient_borders:ctx sz set from storage ancient_borders:data safe.z
function ancient_borders:internal/do_teleport_safe with storage ancient_borders:ctx
