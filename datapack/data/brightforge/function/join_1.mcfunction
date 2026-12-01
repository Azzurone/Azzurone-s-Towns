execute if score @s bf_town matches 0 if score #open1 bf_open matches 1 run team join BF_Town1 @s
execute if score @s bf_town matches 0 if score #open1 bf_open matches 1 run scoreboard players set @s bf_town 1
execute if score @s bf_town matches 1 run tellraw @s {"text":"You joined Town 1.","color":"gold"}
execute if score @s bf_town matches 0 unless score #open1 bf_open matches 1 run tellraw @s {"text":"Town 1 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 1 run tellraw @s {"text":"Leave your current town first.","color":"red"}
