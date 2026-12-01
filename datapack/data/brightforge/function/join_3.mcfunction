execute if score @s bf_town matches 0 if score #open3 bf_open matches 1 run team join BF_Town3 @s
execute if score @s bf_town matches 0 if score #open3 bf_open matches 1 run scoreboard players set @s bf_town 3
execute if score @s bf_town matches 3 run tellraw @s {"text":"You joined Town 3.","color":"light_purple"}
execute if score @s bf_town matches 0 unless score #open3 bf_open matches 1 run tellraw @s {"text":"Town 3 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 3 run tellraw @s {"text":"Leave your current town first.","color":"red"}
