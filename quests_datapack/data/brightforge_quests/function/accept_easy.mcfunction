execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"You already have a building job active or awaiting review.","color":"red"}
execute unless score @s bfq_active matches 1..6 run scoreboard players set @s bfq_active 1
execute if score @s bfq_active matches 1 if score @s bfq_timer matches 0 run scoreboard players set @s bfq_timer 36000
execute if score @s bfq_active matches 1 run tellraw @s {"text":"Accepted: Starter Hut. Minimum time: 30 minutes.","color":"green"}