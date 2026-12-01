execute store result score @s bfq_progress run clear @s minecraft:diamond 0
execute if score @s bfq_progress matches 5.. run clear @s minecraft:diamond 5
execute if score @s bfq_progress matches 5.. run function brightforge_quests:daily_refresh
execute unless score @s bfq_progress matches 5.. run tellraw @s {"text":"You need 5 diamonds to reroll your daily challenge.","color":"red"}
execute if score @s bfq_progress matches 5.. run tellraw @s {"text":"Daily challenge rerolled for 5 diamonds.","color":"aqua"}