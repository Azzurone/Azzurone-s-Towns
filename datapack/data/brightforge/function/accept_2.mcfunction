execute if score @s bf_town matches 0 if score #open2 bf_open matches 1 run function brightforge:join_2
execute if score #open2 bf_open matches 0 run tellraw @s {"text":"Town 2 has no open invitations.","color":"red"}
