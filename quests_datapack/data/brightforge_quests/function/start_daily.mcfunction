execute if score @s bfq_type matches 7 run scoreboard players operation @s bfq_base = @s bfq_oak
execute if score @s bfq_type matches 8 run scoreboard players operation @s bfq_base = @s bfq_wheat
execute if score @s bfq_type matches 9 run scoreboard players operation @s bfq_base = @s bfq_zombie
execute if score @s bfq_type matches 7 run scoreboard players set @s bfq_goal 32
execute if score @s bfq_type matches 8 run scoreboard players set @s bfq_goal 24
execute if score @s bfq_type matches 9 run scoreboard players set @s bfq_goal 8
scoreboard players operation @s bfq_scale = @s bfq_level
scoreboard players add @s bfq_scale 100
scoreboard players operation @s bfq_goal *= @s bfq_scale
scoreboard players add @s bfq_goal 99
scoreboard players operation @s bfq_goal /= #100 bfq_const
scoreboard players operation @s bfq_active = @s bfq_type
execute if score @s bfq_type matches 7 run tellraw @s [{"text":"Accepted: collect "},{"score":{"name":"@s","objective":"bfq_goal"}},{"text":" Oak Logs. Progress is automatic."}]
execute if score @s bfq_type matches 8 run tellraw @s [{"text":"Accepted: collect "},{"score":{"name":"@s","objective":"bfq_goal"}},{"text":" Wheat. Progress is automatic."}]
execute if score @s bfq_type matches 9 run tellraw @s [{"text":"Accepted: defeat "},{"score":{"name":"@s","objective":"bfq_goal"}},{"text":" Zombies. Progress is automatic."}]