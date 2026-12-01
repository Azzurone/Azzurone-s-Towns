execute if score @s bf_town matches 0 if score #created5 bf_exists matches 0 run team join BF_Town5 @s
execute if score @s bf_town matches 0 if score #created5 bf_exists matches 0 run scoreboard players set @s bf_town 5
execute if score @s bf_town matches 5 if score #created5 bf_exists matches 0 run scoreboard players set #created5 bf_exists 1
execute if score @s bf_town matches 5 run tellraw @s {"text":"You created Town 5! Its colour is red. Open it with /trigger bf_invite set 5.","color":"red"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created5 bf_exists matches 1 unless score @s bf_town matches 5 run tellraw @s {"text":"Town 5 has already been created.","color":"red"}
