execute if score @s bf_town matches 0 if score #open6 bf_open matches 1 run team join BF_Town6 @s
execute if score @s bf_town matches 0 if score #open6 bf_open matches 1 run scoreboard players set @s bf_town 6
execute if score @s bf_town matches 6 run tellraw @s {"text":"You joined Town 6.","color":"blue"}
execute if score @s bf_town matches 0 unless score #open6 bf_open matches 1 run tellraw @s {"text":"Town 6 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 6 run tellraw @s {"text":"Leave your current town first.","color":"red"}
