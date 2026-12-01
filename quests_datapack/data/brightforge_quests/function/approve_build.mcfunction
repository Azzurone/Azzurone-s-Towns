execute unless score @s bfq_active matches 6 run tellraw @s {"text":"No building quest is awaiting approval.","color":"red"}
execute if score @s bfq_active matches 6 if score @s bfq_build matches 1 run give @s minecraft:emerald 6
execute if score @s bfq_active matches 6 if score @s bfq_build matches 1 run give @s minecraft:oak_log 16
execute if score @s bfq_active matches 6 if score @s bfq_build matches 2 run give @s minecraft:emerald 12
execute if score @s bfq_active matches 6 if score @s bfq_build matches 2 run give @s minecraft:bone 12
execute if score @s bfq_active matches 6 if score @s bfq_build matches 3 run give @s minecraft:emerald 20
execute if score @s bfq_active matches 6 if score @s bfq_build matches 3 run give @s minecraft:redstone 16
execute if score @s bfq_active matches 6 if score @s bfq_build matches 4 run give @s minecraft:emerald 28
execute if score @s bfq_active matches 6 if score @s bfq_build matches 4 run give @s minecraft:redstone 24
execute if score @s bfq_active matches 6 if score @s bfq_build matches 5 run give @s minecraft:emerald 40
execute if score @s bfq_active matches 6 if score @s bfq_build matches 5 run give @s minecraft:redstone 32
execute if score @s bfq_active matches 6 run function brightforge_quests:reset_job
