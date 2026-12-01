execute if score @s bf_town matches 0 if score #open6 bf_open matches 1 run function brightforge:join_6
execute if score #open6 bf_open matches 0 run tellraw @s {"text":"Town 6 has no open invitations.","color":"red"}
