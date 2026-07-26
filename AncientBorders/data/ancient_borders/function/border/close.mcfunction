# ancient_borders:border/close
# Closes the zone currently being edited (turns it into an active polygon).

execute unless score @s ab_edit matches 1.. run tellraw @s ["",{"text":"[Ancient Borders] ","color":"red"},{"text":"You have no zone open. Use /function ancient_borders:border/add {name:\"...\"} first.","color":"gray"}]
execute if score @s ab_edit matches 1.. run function ancient_borders:internal/close_do
