# ancient_borders:internal/run_checks
# Survival/adventure players only. Creative & spectator are exempt (builders/admins).

execute as @a[gamemode=survival] at @s run function ancient_borders:internal/check_player
execute as @a[gamemode=adventure] at @s run function ancient_borders:internal/check_player
