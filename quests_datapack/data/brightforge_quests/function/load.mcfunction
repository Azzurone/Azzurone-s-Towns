scoreboard objectives add bfq_menu trigger
scoreboard objectives add bfq_accept trigger
scoreboard objectives add bfq_submit trigger
scoreboard objectives add bfq_reroll trigger
scoreboard objectives add bfq_active dummy
scoreboard objectives add bfq_timer dummy
scoreboard objectives add bfq_type dummy
scoreboard objectives add bfq_build dummy
scoreboard objectives add bfq_goal dummy
scoreboard objectives add bfq_progress dummy
scoreboard objectives add bfq_base dummy
scoreboard objectives add bfq_day dummy
scoreboard objectives add bfq_claimed dummy
scoreboard objectives add bfq_level dummy
scoreboard objectives add bfq_scale dummy
scoreboard objectives add bfq_const dummy
scoreboard players set #100 bfq_const 100
scoreboard objectives add bfq_oak minecraft.picked_up:minecraft.oak_log
scoreboard objectives add bfq_wheat minecraft.picked_up:minecraft.wheat
scoreboard objectives add bfq_zombie minecraft.killed:minecraft.zombie
tellraw @a {"text":"[BrightForge Quests] Loaded. Use /trigger bfq_menu set 1 to open the menu.","color":"gold"}