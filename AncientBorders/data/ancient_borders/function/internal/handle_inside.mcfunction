# ancient_borders:internal/handle_inside
# The player somehow ended up inside an active zone (portal, bug, command). No death —
# just disorientation and a teleport back out to a configured safe point.

effect give @s minecraft:darkness 6 0 true
particle minecraft:sculk_soul ~ ~1 ~ 0.3 0.5 0.3 0 15
playsound minecraft:entity.warden.tendril_clicks player @s ~ ~ ~ 0.4 1.0
function ancient_borders:internal/teleport_safe
scoreboard players set @s ab_cool 100
