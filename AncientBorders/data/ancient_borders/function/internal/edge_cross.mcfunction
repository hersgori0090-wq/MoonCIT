# ancient_borders:internal/edge_cross
# Standard even-odd ray cast crossing test (integer math; block-precision, not sub-block).

scoreboard players operation @s ab_dx = @s ab_p2x
scoreboard players operation @s ab_dx -= @s ab_p1x
scoreboard players operation @s ab_dpz = @s ab_pz
scoreboard players operation @s ab_dpz -= @s ab_p1z
scoreboard players operation @s ab_dd = @s ab_p2z
scoreboard players operation @s ab_dd -= @s ab_p1z

scoreboard players set @s ab_num 0
execute unless score @s ab_dd matches 0 run scoreboard players operation @s ab_num = @s ab_dx
execute unless score @s ab_dd matches 0 run scoreboard players operation @s ab_num *= @s ab_dpz
execute unless score @s ab_dd matches 0 run scoreboard players operation @s ab_num /= @s ab_dd

scoreboard players operation @s ab_xint = @s ab_num
scoreboard players operation @s ab_xint += @s ab_p1x
execute if score @s ab_px < @s ab_xint run scoreboard players add @s ab_cnt 1
