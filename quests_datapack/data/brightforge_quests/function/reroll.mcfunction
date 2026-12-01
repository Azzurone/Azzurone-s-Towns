clear @s minecraft:diamond 5
execute if score @s bfq_day matches 1.. run scoreboard players set @s bfq_day 1728000
execute if score @s bfq_day matches 1728000 run function brightforge_quests:daily_refresh
tellraw @s {"text":"[BrightForge Quests] Daily challenge rerolled for 5 diamonds.","color":"aqua"}