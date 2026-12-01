execute if score @s bf_town matches 0 if score #created3 bf_exists matches 0 run team join BF_Town3 @s
execute if score @s bf_town matches 0 if score #created3 bf_exists matches 0 run scoreboard players set @s bf_town 3
execute if score @s bf_town matches 3 if score #created3 bf_exists matches 0 run scoreboard players set #created3 bf_exists 1
execute if score @s bf_town matches 3 run tellraw @s {"text":"You created Town 3! Its colour is light_purple. Open it with /trigger bf_invite set 3.","color":"light_purple"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created3 bf_exists matches 1 unless score @s bf_town matches 3 run tellraw @s {"text":"Town 3 has already been created.","color":"red"}
