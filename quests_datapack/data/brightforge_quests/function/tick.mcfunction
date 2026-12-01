scoreboard players add @a bfq_active 0
scoreboard players add @a bfq_timer 0
scoreboard players enable @a bfq_menu
scoreboard players enable @a bfq_accept
scoreboard players enable @a bfq_submit
execute as @a[scores={bfq_menu=1..}] run function brightforge_quests:menu
execute as @a[scores={bfq_accept=1}] run function brightforge_quests:accept_easy
execute as @a[scores={bfq_accept=2}] run function brightforge_quests:accept_normal
execute as @a[scores={bfq_accept=3}] run function brightforge_quests:accept_hard
execute as @a[scores={bfq_accept=4}] run function brightforge_quests:accept_expert
execute as @a[scores={bfq_accept=5}] run function brightforge_quests:accept_legendary
execute as @a[scores={bfq_submit=1}] run function brightforge_quests:submit
scoreboard players set @a bfq_menu 0
scoreboard players set @a bfq_accept 0
scoreboard players set @a bfq_submit 0
execute as @a[scores={bfq_active=1..5,bfq_timer=1..}] run scoreboard players remove @s bfq_timer 1
execute as @a[scores={bfq_active=1..5,bfq_timer=0}] run scoreboard players set @s bfq_active 6
execute as @a[scores={bfq_active=6,bfq_timer=0}] run tellraw @s {"text":"[BrightForge Quests] Minimum build time finished! Open the menu and submit your build for moderator review.","color":"green"}