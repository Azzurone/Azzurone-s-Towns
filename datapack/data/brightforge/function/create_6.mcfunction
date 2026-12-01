execute if score @s bf_town matches 0 if score #created6 bf_exists matches 0 run team join BF_Town6 @s
execute if score @s bf_town matches 0 if score #created6 bf_exists matches 0 run scoreboard players set @s bf_town 6
execute if score @s bf_town matches 6 if score #created6 bf_exists matches 0 run scoreboard players set #created6 bf_exists 1
execute if score @s bf_town matches 6 run tellraw @s {"text":"You created Town 6! Its colour is blue. Open it with /trigger bf_invite set 6.","color":"blue"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created6 bf_exists matches 1 unless score @s bf_town matches 6 run tellraw @s {"text":"Town 6 has already been created.","color":"red"}
