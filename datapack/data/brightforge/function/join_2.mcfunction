execute if score @s bf_town matches 0 if score #open2 bf_open matches 1 run team join BF_Town2 @s
execute if score @s bf_town matches 0 if score #open2 bf_open matches 1 run scoreboard players set @s bf_town 2
execute if score @s bf_town matches 2 run tellraw @s {"text":"You joined Town 2.","color":"aqua"}
execute if score @s bf_town matches 0 unless score #open2 bf_open matches 1 run tellraw @s {"text":"Town 2 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 2 run tellraw @s {"text":"Leave your current town first.","color":"red"}
