execute if score @s bf_town matches 4 run scoreboard players set #open4 bf_open 1
execute if score @s bf_town matches 4 run tellraw @a[team=BF_Town4] {"text":"Town 4 is now open. Players can join with /trigger bf_accept set 4.","color":"green"}
execute unless score @s bf_town matches 4 run tellraw @s {"text":"You must belong to Town 4 to open its invitations.","color":"red"}
