execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"You already have a building job active or awaiting review.","color":"red"}
execute unless score @s bfq_active matches 1..6 run scoreboard players set @s bfq_active 4
execute if score @s bfq_active matches 4 if score @s bfq_timer matches 0 run scoreboard players set @s bfq_timer 864000
execute if score @s bfq_active matches 4 run tellraw @s {"text":"Accepted: Mansion. Minimum time: 12 hours.","color":"light_purple"}