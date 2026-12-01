execute if score @s bf_town matches 5 run scoreboard players set #open5 bf_open 1
execute if score @s bf_town matches 5 run tellraw @a[team=BF_Town5] {"text":"Town 5 is now open. Players can join with /trigger bf_accept set 5.","color":"red"}
execute unless score @s bf_town matches 5 run tellraw @s {"text":"You must belong to Town 5 to open its invitations.","color":"red"}
