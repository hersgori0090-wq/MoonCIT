# ancient_borders:internal/handle_outside

execute if score @s ab_mindist matches ..10 run function ancient_borders:internal/critical
execute if score @s ab_mindist matches 11..50 run function ancient_borders:internal/warn
