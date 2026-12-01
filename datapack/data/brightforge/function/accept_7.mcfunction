execute if score @s bf_town matches 0 if score #open7 bf_open matches 1 run function brightforge:join_7
execute if score #open7 bf_open matches 0 run tellraw @s {"text":"Town 7 has no open invitations.","color":"red"}
