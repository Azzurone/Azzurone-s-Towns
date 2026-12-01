execute unless score @s bfq_active matches 6 run tellraw @s {"text":"No building quest is awaiting review.","color":"red"}
execute if score @s bfq_active matches 6 run tellraw @s {"text":"Your building quest was not approved. Please speak with a moderator before resubmitting.","color":"red"}
execute if score @s bfq_active matches 6 run function brightforge_quests:reset_job
