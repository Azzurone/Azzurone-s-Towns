execute if score @s bf_town matches 0 if score #created4 bf_exists matches 0 run team join BF_Town4 @s
execute if score @s bf_town matches 0 if score #created4 bf_exists matches 0 run scoreboard players set @s bf_town 4
execute if score @s bf_town matches 4 if score #created4 bf_exists matches 0 run scoreboard players set #created4 bf_exists 1
execute if score @s bf_town matches 4 run tellraw @s {"text":"You created Town 4! Its colour is green. Open it with /trigger bf_invite set 4.","color":"green"}
execute unless score @s bf_town matches 0 run tellraw @s {"text":"You are already in a town.","color":"red"}
execute if score #created4 bf_exists matches 1 unless score @s bf_town matches 4 run tellraw @s {"text":"Town 4 has already been created.","color":"red"}
