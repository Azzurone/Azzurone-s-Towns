execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute unless score @s bfq_active matches 1..9 run scoreboard players set @s bfq_active 5
execute if score @s bfq_active matches 5 run scoreboard players set @s bfq_build 5
execute if score @s bfq_active matches 5 run scoreboard players set @s bfq_timer 1728000
execute if score @s bfq_active matches 5 run tellraw @s {"text":"Accepted: Castle or Town Hall. Minimum time: 24 hours.","color":"aqua"}