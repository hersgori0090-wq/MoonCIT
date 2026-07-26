# ancient_borders:internal/add_zone_do
# Macro args (storage ancient_borders:ctx): id, name

$data modify storage ancient_borders:data zones append value {id:$(id),name:"$(name)",closed:0b,particle:"minecraft:sculk_soul",sound:"minecraft:ambient.cave.cave",bx1:0,bx2:0,bz1:0,bz2:0,points:[]}
$tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"New zone '$(name)' opened (id $(id)). Right-click with the marker to add points (max 64), then run /function ancient_borders:border/close","color":"gray"}]
