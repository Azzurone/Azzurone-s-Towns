execute if score @s bfq_active matches 7 run give @s minecraft:emerald 8
execute if score @s bfq_active matches 7 run give @s minecraft:oak_log 8
execute if score @s bfq_active matches 8 run give @s minecraft:bone 12
execute if score @s bfq_active matches 8 run give @s minecraft:bread 8
execute if score @s bfq_active matches 9 run give @s minecraft:redstone 12
execute if score @s bfq_active matches 9 run give @s minecraft:emerald 6
scoreboard players add @s bfq_level 1
tellraw @s {"text":"[BrightForge Quests] Daily challenge completed! Your reward has been delivered. Future daily targets increase by 1% per completed daily quest.","color":"green"}
scoreboard players set @s bfq_active 0
scoreboard players set @s bfq_claimed 1
scoreboard players set @s bfq_goal 0
scoreboard players set @s bfq_progress 0