# ancient_borders:internal/zone_check
# Macro args (storage ancient_borders:ctx): zidx
# Skips zones that are not closed/active. Otherwise runs the bbox pre-check.

$execute store success score @s ab_cond if data storage ancient_borders:data zones[$(zidx)]{closed:1b}

execute if score @s ab_cond matches 1 run function ancient_borders:internal/zone_check_bbox with storage ancient_borders:ctx
execute if score @s ab_cond matches 0 run function ancient_borders:internal/zone_next
