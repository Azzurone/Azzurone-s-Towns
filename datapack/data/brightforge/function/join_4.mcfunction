execute if score @s bf_town matches 0 if score #open4 bf_open matches 1 run team join BF_Town4 @s
execute if score @s bf_town matches 0 if score #open4 bf_open matches 1 run scoreboard players set @s bf_town 4
execute if score @s bf_town matches 4 run tellraw @s {"text":"You joined Town 4.","color":"green"}
execute if score @s bf_town matches 0 unless score #open4 bf_open matches 1 run tellraw @s {"text":"Town 4 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 4 run tellraw @s {"text":"Leave your current town first.","color":"red"}
