scoreboard players enable @a bfq_menu
scoreboard players enable @a bfq_accept
scoreboard players enable @a bfq_submit
scoreboard players enable @a bfq_reroll
scoreboard players add @a bfq_active 0
scoreboard players add @a bfq_timer 0
scoreboard players add @a bfq_day 0
scoreboard players add @a bfq_oak 0
scoreboard players add @a bfq_wheat 0
scoreboard players add @a bfq_zombie 0
scoreboard players add @a bfq_claimed 0
scoreboard players add @a bfq_build 0
scoreboard players add @a bfq_level 0
execute as @a[scores={bfq_menu=1..}] run function brightforge_quests:menu
execute as @a[scores={bfq_accept=1}] run function brightforge_quests:accept_daily
execute as @a[scores={bfq_accept=2}] run function brightforge_quests:accept_easy
execute as @a[scores={bfq_accept=3}] run function brightforge_quests:accept_normal
execute as @a[scores={bfq_accept=4}] run function brightforge_quests:accept_hard
execute as @a[scores={bfq_accept=5}] run function brightforge_quests:accept_expert
execute as @a[scores={bfq_accept=6}] run function brightforge_quests:accept_legendary
execute as @a[scores={bfq_submit=1}] run function brightforge_quests:submit
execute as @a[scores={bfq_reroll=1}] run function brightforge_quests:reroll
scoreboard players set @a bfq_menu 0
scoreboard players set @a bfq_accept 0
scoreboard players set @a bfq_submit 0
scoreboard players set @a bfq_reroll 0
execute as @a[scores={bfq_active=1..5,bfq_timer=1..}] run scoreboard players remove @s bfq_timer 1
execute as @a[scores={bfq_active=1..5,bfq_timer=0}] run function brightforge_quests:timer_finished
execute as @a[scores={bfq_active=7..9}] run function brightforge_quests:check_daily
execute as @a[scores={bfq_day=1..}] run scoreboard players remove @s bfq_day 1
execute as @a[scores={bfq_day=0,bfq_active=0}] run function brightforge_quests:daily_refresh