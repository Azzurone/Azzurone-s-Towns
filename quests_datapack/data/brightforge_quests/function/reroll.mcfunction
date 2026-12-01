execute if score @s bfq_active matches 1..6 run tellraw @s {"text":"Finish your current building quest before rerolling.","color":"red"}
execute unless score @s bfq_active matches 1..6 run execute store result score @s bfq_progress run clear @s minecraft:diamond 0
execute if score @s bfq_progress matches 5.. unless score @s bfq_active matches 1..6 run clear @s minecraft:diamond 5
execute if score @s bfq_progress matches 5.. unless score @s bfq_active matches 1..6 run function brightforge_quests:daily_refresh
execute unless score @s bfq_progress matches 5.. run tellraw @s {"text":"You need 5 diamonds to reroll your daily challenge.","color":"red"}