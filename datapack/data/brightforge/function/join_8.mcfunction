execute if score @s bf_town matches 0 if score #open8 bf_open matches 1 run team join BF_Town8 @s
execute if score @s bf_town matches 0 if score #open8 bf_open matches 1 run scoreboard players set @s bf_town 8
execute if score @s bf_town matches 8 run tellraw @s {"text":"You joined Town 8.","color":"dark_aqua"}
execute if score @s bf_town matches 0 unless score #open8 bf_open matches 1 run tellraw @s {"text":"Town 8 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 8 run tellraw @s {"text":"Leave your current town first.","color":"red"}
