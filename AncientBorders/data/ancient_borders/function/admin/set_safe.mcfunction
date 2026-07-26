# ancient_borders:admin/set_safe
# Run this standing at the location you want players teleported to when they end up
# inside an active border by accident (portal/bug/command). Overworld only.

execute store result storage ancient_borders:data safe.x int 1 run data get entity @s Pos[0]
execute store result storage ancient_borders:data safe.y int 1 run data get entity @s Pos[1]
execute store result storage ancient_borders:data safe.z int 1 run data get entity @s Pos[2]
tellraw @s ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"Safe point set to your current location.","color":"gray"}]
