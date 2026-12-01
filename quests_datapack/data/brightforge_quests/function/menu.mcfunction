tellraw @s {"text":"=== BRIGHTFORGE QUESTS ===","color":"gold","bold":true}
tellraw @s {"text":"Daily quest: choose one of the daily challenges below.","color":"gray"}
tellraw @s {"text":"[Daily challenge] Collect 32 Oak Logs OR 24 Wheat OR defeat 8 Zombies (rotates every 24 hours)","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 1"}}
tellraw @s {"text":"[EASY] Starter Hut - 30 min minimum - moderator review","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 2"}}
tellraw @s {"text":"[NORMAL] Farmhouse - 2 hours minimum - moderator review","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 3"}}
tellraw @s {"text":"[HARD] Medieval House - 6 hours minimum - moderator review","color":"gold","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 4"}}
tellraw @s {"text":"[EXPERT] Mansion - 12 hours minimum - moderator review","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 5"}}
tellraw @s {"text":"[LEGENDARY] Castle/Town Hall - 24 hours minimum - moderator review","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 6"}}
tellraw @s {"text":"[Submit building quest]","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_submit set 1"}}
tellraw @s {"text":"[Reroll daily challenge - 5 diamonds]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_reroll set 1"}}
tellraw @s {"text":"Collection and mob quests complete automatically. Building jobs require moderator review.","color":"gray"}