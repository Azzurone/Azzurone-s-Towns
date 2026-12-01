execute if score @s bfq_type matches 7 run scoreboard players operation @s bfq_base = @s bfq_oak
execute if score @s bfq_type matches 8 run scoreboard players operation @s bfq_base = @s bfq_wheat
execute if score @s bfq_type matches 9 run scoreboard players operation @s bfq_base = @s bfq_zombie
execute if score @s bfq_type matches 7 run scoreboard players set @s bfq_goal 32
execute if score @s bfq_type matches 8 run scoreboard players set @s bfq_goal 24
execute if score @s bfq_type matches 9 run scoreboard players set @s bfq_goal 8
scoreboard players operation @s bfq_active = @s bfq_type
execute if score @s bfq_type matches 7 run tellraw @s {"text":"Accepted: collect 32 Oak Logs. Progress is tracked automatically.","color":"green"}
execute if score @s bfq_type matches 8 run tellraw @s {"text":"Accepted: collect 24 Wheat. Progress is tracked automatically.","color":"green"}
execute if score @s bfq_type matches 9 run tellraw @s {"text":"Accepted: defeat 8 Zombies. Progress is tracked automatically.","color":"green"}