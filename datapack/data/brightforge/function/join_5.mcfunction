execute if score @s bf_town matches 0 if score #open5 bf_open matches 1 run team join BF_Town5 @s
execute if score @s bf_town matches 0 if score #open5 bf_open matches 1 run scoreboard players set @s bf_town 5
execute if score @s bf_town matches 5 run tellraw @s {"text":"You joined Town 5.","color":"red"}
execute if score @s bf_town matches 0 unless score #open5 bf_open matches 1 run tellraw @s {"text":"Town 5 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 5 run tellraw @s {"text":"Leave your current town first.","color":"red"}
