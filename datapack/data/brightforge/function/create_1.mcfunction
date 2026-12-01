execute if score @s bf_town matches 0 if score #created1 bf_exists matches 0 run team join BF_Town1 @s
execute if score @s bf_town matches 0 if score #created1 bf_exists matches 0 run scoreboard players set @s bf_town 1
execute if score @s bf_town matches 1 if score #created1 bf_exists matches 0 run scoreboard players set #created1 bf_exists 1
execute if score @s bf_town matches 1 run tellraw @s {"text":"You created Town 1! Its colour is gold. Open it with /trigger bf_invite set 1.","color":"gold"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created1 bf_exists matches 1 unless score @s bf_town matches 1 run tellraw @s {"text":"Town 1 has already been created.","color":"red"}
