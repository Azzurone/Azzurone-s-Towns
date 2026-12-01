execute if score @s bf_town matches 0 if score #open3 bf_open matches 1 run function brightforge:join_3
execute if score #open3 bf_open matches 0 run tellraw @s {"text":"Town 3 has no open invitations.","color":"red"}
