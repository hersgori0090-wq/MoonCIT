# ancient_borders:internal/execute_death
# The delayed payoff of internal/critical. Not a normal death: warden cues, a grave the
# player can return to for their items, then a generic "was killed" message rather than
# a location-revealing one.

scoreboard players set @s ab_pending 0
playsound minecraft:entity.warden.dig hostile @s ~ ~ ~ 1.0 0.5
particle minecraft:sculk_soul ~ ~1 ~ 0.3 0.6 0.3 0.02 25

execute at @s run summon minecraft:armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,Invulnerable:1b,NoGravity:1b,Tags:["ab_grave"]}
execute as @e[type=minecraft:armor_stand,tag=ab_grave,sort=nearest,limit=1] run scoreboard players set @s ab_life 6000

damage @s 1000 minecraft:generic_kill
scoreboard players set @s ab_cool 100
