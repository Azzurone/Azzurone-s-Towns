execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"You already have a building job active or awaiting review.","color":"red"}
execute unless score @s bfq_active matches 1..6 run scoreboard players set @s bfq_active 3
execute if score @s bfq_active matches 3 if score @s bfq_timer matches 0 run scoreboard players set @s bfq_timer 432000
execute if score @s bfq_active matches 3 run tellraw @s {"text":"Accepted: Medieval House. Minimum time: 6 hours.","color":"gold"}