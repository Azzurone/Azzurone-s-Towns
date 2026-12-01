execute if score @s bf_town matches 6 run scoreboard players set #open6 bf_open 1
execute if score @s bf_town matches 6 run tellraw @a[team=BF_Town6] {"text":"Town 6 is now open. Players can join with /trigger bf_accept set 6.","color":"blue"}
execute unless score @s bf_town matches 6 run tellraw @s {"text":"You must belong to Town 6 to open its invitations.","color":"red"}
