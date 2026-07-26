# ancient_borders:border/points
# Usage: /function ancient_borders:border/points {name:"pale"}

$execute store result score @s ab_len run data get storage ancient_borders:data zones[{name:"$(name)"}].points
tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Points: ","color":"gray"},{"score":{"name":"@s","objective":"ab_len"}}]
