execute if score @s bf_town matches 3 run scoreboard players set #open3 bf_open 1
execute if score @s bf_town matches 3 run tellraw @a[team=BF_Town3] {"text":"Town 3 is now open. Players can join with /trigger bf_accept set 3.","color":"light_purple"}
execute unless score @s bf_town matches 3 run tellraw @s {"text":"You must belong to Town 3 to open its invitations.","color":"red"}
