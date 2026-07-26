# ancient_borders:internal/check_player
# Runs "as <player> at <player>". One pass over every zone for this player.

# Cooldown / grace period after a death or a safety teleport
execute if score @s ab_cool matches 1.. run scoreboard players remove @s ab_cool 1
execute unless score @s ab_cool matches 1.. run execute if score @s ab_pending matches 1 run function ancient_borders:internal/execute_death
execute unless score @s ab_cool matches 1.. run execute if score @s ab_pending matches 1 run return 0
execute if score @s ab_cool matches 1.. run return 0

# Mercy: standing near a grave from a border death suppresses danger this pass
execute if entity @e[type=minecraft:armor_stand,tag=ab_grave,distance=..12,limit=1] run function ancient_borders:internal/grave_nearby
execute if entity @e[type=minecraft:armor_stand,tag=ab_grave,distance=..12,limit=1] run return 0

execute store result score @s ab_px run data get entity @s Pos[0] 1
execute store result score @s ab_pz run data get entity @s Pos[2] 1

scoreboard players set @s ab_mindist 999999
scoreboard players set @s ab_insideflag 0
scoreboard players set @s ab_zidx 0
execute store result score @s ab_zcount run data get storage ancient_borders:data zones

execute if score @s ab_zcount matches 1.. run execute store result storage ancient_borders:ctx zidx int 1 run scoreboard players get @s ab_zidx
execute if score @s ab_zcount matches 1.. run function ancient_borders:internal/zone_check with storage ancient_borders:ctx
execute if score @s ab_zcount matches 1.. run function ancient_borders:internal/apply_result
