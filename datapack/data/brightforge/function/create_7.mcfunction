execute if score @s bf_town matches 0 if score #created7 bf_exists matches 0 run team join BF_Town7 @s
execute if score @s bf_town matches 0 if score #created7 bf_exists matches 0 run scoreboard players set @s bf_town 7
execute if score @s bf_town matches 7 if score #created7 bf_exists matches 0 run scoreboard players set #created7 bf_exists 1
execute if score @s bf_town matches 7 run tellraw @s {"text":"You created Town 7! Its colour is yellow. Open it with /trigger bf_invite set 7.","color":"yellow"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created7 bf_exists matches 1 unless score @s bf_town matches 7 run tellraw @s {"text":"Town 7 has already been created.","color":"red"}
