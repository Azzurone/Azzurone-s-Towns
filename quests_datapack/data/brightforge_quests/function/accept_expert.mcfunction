execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute unless score @s bfq_active matches 1..9 run scoreboard players set @s bfq_active 4
execute if score @s bfq_active matches 4 run scoreboard players set @s bfq_build 4
execute if score @s bfq_active matches 4 run scoreboard players set @s bfq_timer 864000
execute if score @s bfq_active matches 4 run tellraw @s {"text":"Accepted: Mansion. Minimum time: 12 hours.","color":"light_purple"}