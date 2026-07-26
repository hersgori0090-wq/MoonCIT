# ancient_borders:load
# Runs once whenever the datapack (re)loads.

# --- editing / building ---
scoreboard objectives add ab_edit dummy
scoreboard objectives add ab_pn dummy

# --- global tick pacing ---
scoreboard objectives add ab_timer dummy
scoreboard objectives add ab_cool dummy
scoreboard objectives add ab_near dummy

# --- geometry loop scratch (per player, reused each check) ---
scoreboard objectives add ab_zidx dummy
scoreboard objectives add ab_zcount dummy
scoreboard objectives add ab_len dummy
scoreboard objectives add ab_idx dummy
scoreboard objectives add ab_next dummy
scoreboard objectives add ab_cnt dummy
scoreboard objectives add ab_p1x dummy
scoreboard objectives add ab_p1z dummy
scoreboard objectives add ab_p2x dummy
scoreboard objectives add ab_p2z dummy
scoreboard objectives add ab_c1 dummy
scoreboard objectives add ab_c2 dummy
scoreboard objectives add ab_cond dummy
scoreboard objectives add ab_dx dummy
scoreboard objectives add ab_dpz dummy
scoreboard objectives add ab_dd dummy
scoreboard objectives add ab_num dummy
scoreboard objectives add ab_xint dummy
scoreboard objectives add ab_px dummy
scoreboard objectives add ab_pz dummy
scoreboard objectives add ab_py dummy
scoreboard objectives add ab_inside dummy
scoreboard objectives add ab_bx1 dummy
scoreboard objectives add ab_bx2 dummy
scoreboard objectives add ab_bz1 dummy
scoreboard objectives add ab_bz2 dummy
scoreboard objectives add ab_mindist dummy
scoreboard objectives add ab_insideflag dummy
scoreboard objectives add ab_ambcool dummy
scoreboard objectives add ab_rand dummy
scoreboard objectives add ab_two dummy
scoreboard objectives add ab_pending dummy
scoreboard objectives add ab_life dummy
scoreboard objectives add ab_bboxd dummy
scoreboard objectives add ab_nearzone dummy

scoreboard players add #global ab_timer 0
scoreboard players set #const ab_two 2

# --- storage skeleton ---
data merge storage ancient_borders:data {}
execute unless data storage ancient_borders:data zones run data modify storage ancient_borders:data zones set value []
execute unless data storage ancient_borders:data next_id run data modify storage ancient_borders:data next_id set value 1

tellraw @a[tag=ab_admin] ["",{"text":"[Ancient Borders] ","color":"dark_gray"},{"text":"datapack loaded.","color":"gray"}]
