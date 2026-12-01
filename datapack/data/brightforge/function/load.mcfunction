scoreboard objectives add bf_create trigger
scoreboard objectives add bf_join trigger
scoreboard objectives add bf_invite trigger
scoreboard objectives add bf_accept trigger
scoreboard objectives add bf_leave trigger
scoreboard objectives add bf_town dummy
scoreboard objectives add bf_open dummy
scoreboard objectives add bf_exists dummy

team add BF_Town1
team add BF_Town2
team add BF_Town3
team add BF_Town4
team add BF_Town5
team add BF_Town6
team add BF_Town7
team add BF_Town8

team modify BF_Town1 prefix {"text":"[Town 1] ","color":"gold"}
team modify BF_Town2 prefix {"text":"[Town 2] ","color":"aqua"}
team modify BF_Town3 prefix {"text":"[Town 3] ","color":"light_purple"}
team modify BF_Town4 prefix {"text":"[Town 4] ","color":"green"}
team modify BF_Town5 prefix {"text":"[Town 5] ","color":"red"}
team modify BF_Town6 prefix {"text":"[Town 6] ","color":"blue"}
team modify BF_Town7 prefix {"text":"[Town 7] ","color":"yellow"}
team modify BF_Town8 prefix {"text":"[Town 8] ","color":"dark_aqua"}

team modify BF_Town1 color gold
team modify BF_Town2 color aqua
team modify BF_Town3 color light_purple
team modify BF_Town4 color green
team modify BF_Town5 color red
team modify BF_Town6 color blue
team modify BF_Town7 color yellow
team modify BF_Town8 color dark_aqua

scoreboard players set #open1 bf_open 0
scoreboard players set #created1 bf_exists 0
scoreboard players set #open2 bf_open 0
scoreboard players set #created2 bf_exists 0
scoreboard players set #open3 bf_open 0
scoreboard players set #created3 bf_exists 0
scoreboard players set #open4 bf_open 0
scoreboard players set #created4 bf_exists 0
scoreboard players set #open5 bf_open 0
scoreboard players set #created5 bf_exists 0
scoreboard players set #open6 bf_open 0
scoreboard players set #created6 bf_exists 0
scoreboard players set #open7 bf_open 0
scoreboard players set #created7 bf_exists 0
scoreboard players set #open8 bf_open 0
scoreboard players set #created8 bf_exists 0

tellraw @a {"text":"[BrightForge Towns] Loaded. Use /function brightforge:help","color":"gold"}
