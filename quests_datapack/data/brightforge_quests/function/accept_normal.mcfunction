execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"You already have a building job active or awaiting review.","color":"red"}
execute unless score @s bfq_active matches 1..6 run scoreboard players set @s bfq_active 2
execute if score @s bfq_active matches 2 if score @s bfq_timer matches 0 run scoreboard players set @s bfq_timer 144000
execute if score @s bfq_active matches 2 run tellraw @s {"text":"Accepted: Farmhouse. Minimum time: 2 hours.","color":"yellow"}