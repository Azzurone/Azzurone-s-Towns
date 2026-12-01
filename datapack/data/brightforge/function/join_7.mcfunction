execute if score @s bf_town matches 0 if score #open7 bf_open matches 1 run team join BF_Town7 @s
execute if score @s bf_town matches 0 if score #open7 bf_open matches 1 run scoreboard players set @s bf_town 7
execute if score @s bf_town matches 7 run tellraw @s {"text":"You joined Town 7.","color":"yellow"}
execute if score @s bf_town matches 0 unless score #open7 bf_open matches 1 run tellraw @s {"text":"Town 7 is not open for joining.","color":"red"}
execute unless score @s bf_town matches 0 unless score @s bf_town matches 7 run tellraw @s {"text":"Leave your current town first.","color":"red"}
