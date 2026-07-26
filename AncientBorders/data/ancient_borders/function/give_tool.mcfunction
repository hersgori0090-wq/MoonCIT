# ancient_borders:give_tool
# Gives the admin an Echo Shard rigged to fire an advancement on right-click (via a consumable component).
# Right-clicking air with this item places a border point at the player's feet.

give @s echo_shard[consumable={consume_seconds:0.05,animation:"none",has_consume_particles:false,sound:"minecraft:block.sculk.spread"},custom_data={ancient_borders:{tool:1b}},custom_name='{"text":"Border Marker","italic":false,"color":"dark_gray"}',lore=['{"text":"Right-click: place a border point","italic":false,"color":"gray"}','{"text":"Only works while editing a zone","italic":false,"color":"dark_gray"}']] 1
tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"You were given the Border Marker.","color":"gray"}]
