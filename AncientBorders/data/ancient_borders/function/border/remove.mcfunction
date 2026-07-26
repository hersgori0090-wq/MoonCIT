# ancient_borders:border/remove
# Usage: /function ancient_borders:border/remove {name:"pale"}

$data remove storage ancient_borders:data zones[{name:"$(name)"}]
$tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Removed zone '$(name)' (if it existed).","color":"gray"}]
