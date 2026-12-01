execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute unless score @s bfq_active matches 1..9 run scoreboard players set @s bfq_active 2
execute if score @s bfq_active matches 2 run scoreboard players set @s bfq_build 2
execute if score @s bfq_active matches 2 run scoreboard players set @s bfq_timer 144000
execute if score @s bfq_active matches 2 run tellraw @s {"text":"Accepted: Farmhouse. Minimum time: 2 hours.","color":"yellow"}