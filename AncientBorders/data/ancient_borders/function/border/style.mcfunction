# ancient_borders:border/style
# Usage: /function ancient_borders:border/style {name:"pale",particle:"minecraft:sculk_soul",sound:"minecraft:ambient.cave.cave"}
# Sets the atmospheric particle + sound this zone uses when a player gets close to it.

$data modify storage ancient_borders:data zones[{name:"$(name)"}].particle set value "$(particle)"
$data modify storage ancient_borders:data zones[{name:"$(name)"}].sound set value "$(sound)"
$tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Style updated for '$(name)'.","color":"gray"}]
