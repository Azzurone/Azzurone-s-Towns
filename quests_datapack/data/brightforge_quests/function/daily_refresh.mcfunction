execute store result score @s bfq_type run random value 7..9
scoreboard players set @s bfq_goal 0
scoreboard players set @s bfq_progress 0
scoreboard players set @s bfq_active 0
scoreboard players set @s bfq_claimed 0
scoreboard players set @s bfq_day 1728000
tellraw @s {"text":"[BrightForge Quests] Your daily challenge has refreshed! Open the menu to accept it.","color":"gold"}