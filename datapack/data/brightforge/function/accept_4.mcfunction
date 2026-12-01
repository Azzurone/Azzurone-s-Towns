execute if score @s bf_town matches 0 if score #open4 bf_open matches 1 run function brightforge:join_4
execute if score #open4 bf_open matches 0 run tellraw @s {"text":"Town 4 has no open invitations.","color":"red"}
