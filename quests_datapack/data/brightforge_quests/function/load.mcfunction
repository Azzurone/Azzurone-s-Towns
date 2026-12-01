scoreboard objectives add bfq_menu trigger
scoreboard objectives add bfq_accept trigger
scoreboard objectives add bfq_submit trigger
scoreboard objectives add bfq_reroll trigger
scoreboard objectives add bfq_active dummy
scoreboard objectives add bfq_timer dummy
scoreboard objectives add bfq_type dummy
scoreboard objectives add bfq_goal dummy
scoreboard objectives add bfq_progress dummy
scoreboard objectives add bfq_base dummy
scoreboard objectives add bfq_day dummy
scoreboard objectives add bfq_oak minecraft.picked_up:minecraft.oak_log
scoreboard objectives add bfq_wheat minecraft.picked_up:minecraft.wheat
scoreboard objectives add bfq_zombie minecraft.killed:minecraft.zombie
tellraw @a {"text":"[BrightForge Quests] Daily collection and hunting quests are ready. Use the clickable chat menu or /trigger bfq_menu set 1.","color":"gold"}