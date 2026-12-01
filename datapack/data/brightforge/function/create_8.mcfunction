execute if score @s bf_town matches 0 if score #created8 bf_exists matches 0 run team join BF_Town8 @s
execute if score @s bf_town matches 0 if score #created8 bf_exists matches 0 run scoreboard players set @s bf_town 8
execute if score @s bf_town matches 8 if score #created8 bf_exists matches 0 run scoreboard players set #created8 bf_exists 1
execute if score @s bf_town matches 8 run tellraw @s {"text":"You created Town 8! Its colour is dark_aqua. Open it with /trigger bf_invite set 8.","color":"dark_aqua"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created8 bf_exists matches 1 unless score @s bf_town matches 8 run tellraw @s {"text":"Town 8 has already been created.","color":"red"}
