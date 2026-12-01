execute if score @s bf_town matches 7 run scoreboard players set #open7 bf_open 1
execute if score @s bf_town matches 7 run tellraw @a[team=BF_Town7] {"text":"Town 7 is now open. Players can join with /trigger bf_accept set 7.","color":"yellow"}
execute unless score @s bf_town matches 7 run tellraw @s {"text":"You must belong to Town 7 to open its invitations.","color":"red"}
