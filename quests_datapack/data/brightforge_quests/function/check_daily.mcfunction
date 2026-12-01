execute if score @s bfq_active matches 7 run scoreboard players operation @s bfq_progress = @s bfq_oak
execute if score @s bfq_active matches 8 run scoreboard players operation @s bfq_progress = @s bfq_wheat
execute if score @s bfq_active matches 9 run scoreboard players operation @s bfq_progress = @s bfq_zombie
scoreboard players operation @s bfq_progress -= @s bfq_base
execute if score @s bfq_progress >= @s bfq_goal run function brightforge_quests:complete_daily