# ancient_borders:internal/grave_gift
# A small, useless "consolation" item, then the grave is consumed.

execute store result score @s ab_rand run random value 1..3
execute if score @s ab_rand matches 1 run give @s minecraft:pufferfish 1
execute if score @s ab_rand matches 2 run give @s minecraft:rotten_flesh 1
execute if score @s ab_rand matches 3 run give @s minecraft:stick 1
tellraw @s [{"text":"...","italic":true,"color":"dark_gray"}]
kill @e[type=minecraft:armor_stand,tag=ab_grave,distance=..12,sort=nearest,limit=1]
