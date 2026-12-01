execute if score @s bf_town matches 0 if score #open5 bf_open matches 1 run function brightforge:join_5
execute if score #open5 bf_open matches 0 run tellraw @s {"text":"Town 5 has no open invitations.","color":"red"}
