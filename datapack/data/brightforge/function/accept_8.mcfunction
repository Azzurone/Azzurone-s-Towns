execute if score @s bf_town matches 0 if score #open8 bf_open matches 1 run function brightforge:join_8
execute if score #open8 bf_open matches 0 run tellraw @s {"text":"Town 8 has no open invitations.","color":"red"}
