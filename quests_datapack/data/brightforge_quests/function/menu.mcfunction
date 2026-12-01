tellraw @s {"text":"=== BRIGHTFORGE BUILDING QUESTS ===","color":"gold","bold":true}
tellraw @s {"text":"Choose one job. Only one building job can be active at a time in this prototype.","color":"gray"}
tellraw @s {"text":"[EASY] Starter Hut - 30 min - reward: 16 oak logs + 8 bones","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 1"}}
tellraw @s {"text":"[NORMAL] Farmhouse - 2 hours - reward: 12 emeralds","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 2"}}
tellraw @s {"text":"[HARD] Medieval House - 6 hours - reward: 24 emeralds + 16 redstone","color":"gold","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 3"}}
tellraw @s {"text":"[EXPERT] Mansion - 12 hours - reward: 32 emeralds + 32 redstone","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 4"}}
tellraw @s {"text":"[LEGENDARY] Castle or Town Hall - 24 hours - reward: 48 emeralds + 32 redstone","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bfq_accept set 5"}}
tellraw @s {"text":"[Submit completed build]","color":"green","clickEvent":{"action":"run_command","value":"/trigger bfq_submit set 1"}}
tellraw @s {"text":"The timer only unlocks submission. A moderator must inspect the build before rewards are given.","color":"gray"}