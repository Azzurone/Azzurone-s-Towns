execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute unless score @s bfq_active matches 1..9 run scoreboard players set @s bfq_active 3
execute if score @s bfq_active matches 3 run scoreboard players set @s bfq_build 3
execute if score @s bfq_active matches 3 run scoreboard players set @s bfq_timer 432000
execute if score @s bfq_active matches 3 run tellraw @s {"text":"Accepted: Medieval House. Minimum time: 6 hours.","color":"gold"}