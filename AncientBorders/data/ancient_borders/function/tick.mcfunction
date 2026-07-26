# ancient_borders:tick
# Runs every tick. Heavy work is staggered to run only once every 5 ticks (4/sec).

scoreboard players add #global ab_timer 1
execute if score #global ab_timer matches 5.. run function ancient_borders:internal/run_checks
execute if score #global ab_timer matches 5.. run scoreboard players set #global ab_timer 0

execute as @e[type=minecraft:armor_stand,tag=ab_grave] run function ancient_borders:internal/grave_tick
