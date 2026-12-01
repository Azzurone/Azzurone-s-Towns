scoreboard objectives add bfq_menu trigger
scoreboard objectives add bfq_accept trigger
scoreboard objectives add bfq_submit trigger
scoreboard objectives add bfq_active dummy
scoreboard objectives add bfq_timer dummy
tellraw @a {"text":"[BrightForge Quests] Loaded. Use /trigger bfq_menu set 1 to open the menu.","color":"gold"}