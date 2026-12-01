execute if score @s bf_town matches 0 if score #open1 bf_open matches 1 run function brightforge:join_1
execute if score #open1 bf_open matches 0 run tellraw @s {"text":"Town 1 has no open invitations.","color":"red"}
