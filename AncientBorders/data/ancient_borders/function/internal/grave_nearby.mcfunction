# ancient_borders:internal/grave_nearby
# Player is near a grave: they are spared, and rarely get a small mocking "gift".

execute store result score @s ab_rand run random value 1..100
execute if score @s ab_rand matches 1..15 run function ancient_borders:internal/grave_gift
