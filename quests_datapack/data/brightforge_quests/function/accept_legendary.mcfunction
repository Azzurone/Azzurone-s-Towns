execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"You already have a building job active or awaiting review.","color":"red"}
execute unless score @s bfq_active matches 1..6 run scoreboard players set @s bfq_active 5
execute if score @s bfq_active matches 5 if score @s bfq_timer matches 0 run scoreboard players set @s bfq_timer 1728000
execute if score @s bfq_active matches 5 run tellraw @s {"text":"Accepted: Castle or Town Hall. Minimum time: 24 hours.","color":"aqua"}