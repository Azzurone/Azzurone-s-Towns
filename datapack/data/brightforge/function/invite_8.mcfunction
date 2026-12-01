execute if score @s bf_town matches 8 run scoreboard players set #open8 bf_open 1
execute if score @s bf_town matches 8 run tellraw @a[team=BF_Town8] {"text":"Town 8 is now open. Players can join with /trigger bf_accept set 8.","color":"dark_aqua"}
execute unless score @s bf_town matches 8 run tellraw @s {"text":"You must belong to Town 8 to open its invitations.","color":"red"}
