execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute unless score @s bfq_active matches 1..9 run scoreboard players set @s bfq_active 1
execute if score @s bfq_active matches 1 run scoreboard players set @s bfq_build 1
execute if score @s bfq_active matches 1 run scoreboard players set @s bfq_timer 36000
execute if score @s bfq_active matches 1 run tellraw @s {"text":"Accepted: Starter Hut. Minimum time: 30 minutes.","color":"green"}