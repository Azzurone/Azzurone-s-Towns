tellraw @s {"text":"=== BRIGHTFORGE QUESTS ===","color":"gold","bold":true}
tellraw @s {"text":"Your daily challenge (changes every 24 hours):","color":"gray"}
execute if score @s bfq_type matches 7 run tellraw @s {"text":"[DAILY] Collect your Oak Log target - reward: 8 emeralds + 8 oak logs","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 1"}}
execute if score @s bfq_type matches 8 run tellraw @s {"text":"[DAILY] Collect your Wheat target - reward: 12 bones + 8 bread","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 1"}}
execute if score @s bfq_type matches 9 run tellraw @s {"text":"[DAILY] Defeat your Zombie target - reward: 12 redstone + 6 emeralds","color":"gold","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 1"}}
tellraw @s {"text":"[EASY] Starter Hut - 30 min minimum - moderator review","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 2"}}
tellraw @s {"text":"[NORMAL] Farmhouse - 2 hours minimum - moderator review","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 3"}}
tellraw @s {"text":"[HARD] Medieval House - 6 hours minimum - moderator review","color":"gold","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 4"}}
tellraw @s {"text":"[EXPERT] Mansion - 12 hours minimum - moderator review","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 5"}}
tellraw @s {"text":"[LEGENDARY] Castle/Town Hall - 24 hours minimum - moderator review","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 6"}}
tellraw @s {"text":"[Submit building quest]","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_submit set 1"}}
tellraw @s {"text":"[Reroll daily challenge - 5 diamonds]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_reroll set 1"}}
tellraw @s {"text":"Only one quest can be active at a time. Building quests require moderator review.","color":"gray"}