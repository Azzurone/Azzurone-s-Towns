execute if score @s bf_town matches 2 run scoreboard players set #open2 bf_open 1
execute if score @s bf_town matches 2 run tellraw @a[team=BF_Town2] {"text":"Town 2 is now open. Players can join with /trigger bf_accept set 2.","color":"aqua"}
execute unless score @s bf_town matches 2 run tellraw @s {"text":"You must belong to Town 2 to open its invitations.","color":"red"}
