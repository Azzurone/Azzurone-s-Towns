execute if score @s bfq_active matches 1..9 run tellraw @s {"text":"Finish your current quest before accepting another.","color":"red"}
execute if score @s bfq_claimed matches 1 run tellraw @s {"text":"You have already completed today's daily challenge.","color":"red"}
execute unless score @s bfq_active matches 1..9 unless score @s bfq_claimed matches 1 run function brightforge_quests:start_daily