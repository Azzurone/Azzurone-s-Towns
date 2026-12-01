execute if score @s bf_town matches 1 run scoreboard players set #open1 bf_open 1
execute if score @s bf_town matches 1 run tellraw @a[team=BF_Town1] {"text":"Town 1 is now open. Players can join with /trigger bf_accept set 1.","color":"gold"}
execute unless score @s bf_town matches 1 run tellraw @s {"text":"You must belong to Town 1 to open its invitations.","color":"red"}
