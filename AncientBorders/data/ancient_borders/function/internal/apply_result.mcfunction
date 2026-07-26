# ancient_borders:internal/apply_result
# After all zones have been checked for this player this pass.

execute if score @s ab_insideflag matches 1 run function ancient_borders:internal/handle_inside
execute if score @s ab_insideflag matches 0 run function ancient_borders:internal/handle_outside
