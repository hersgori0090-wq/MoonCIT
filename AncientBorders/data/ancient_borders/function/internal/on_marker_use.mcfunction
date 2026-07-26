# ancient_borders:internal/on_marker_use
# Fired as the advancement reward. Runs "as @s" = the player who used the tool.

advancement revoke @s only ancient_borders:detect_tool_use
give @s echo_shard[consumable={consume_seconds:0.05,animation:"none",has_consume_particles:false,sound:"minecraft:block.sculk.spread"},custom_data={ancient_borders:{tool:1b}},custom_name='{"text":"Border Marker","italic":false,"color":"dark_gray"}',lore=['{"text":"Right-click: place a border point","italic":false,"color":"gray"}','{"text":"Only works while editing a zone","italic":false,"color":"dark_gray"}']] 1

# Only place a point if this player currently has a zone open for editing (ab_edit holds the zone id, 0 = none)
execute if score @s ab_edit matches 1.. run function ancient_borders:internal/add_point
