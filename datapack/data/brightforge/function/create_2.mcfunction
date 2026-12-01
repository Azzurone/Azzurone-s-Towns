execute if score @s bf_town matches 0 if score #created2 bf_exists matches 0 run team join BF_Town2 @s
execute if score @s bf_town matches 0 if score #created2 bf_exists matches 0 run scoreboard players set @s bf_town 2
execute if score @s bf_town matches 2 if score #created2 bf_exists matches 0 run scoreboard players set #created2 bf_exists 1
execute if score @s bf_town matches 2 run tellraw @s {"text":"You created Town 2! Its colour is aqua. Open it with /trigger bf_invite set 2.","color":"aqua"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created2 bf_exists matches 1 unless score @s bf_town matches 2 run tellraw @s {"text":"Town 2 has already been created.","color":"red"}
