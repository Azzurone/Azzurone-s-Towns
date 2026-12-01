scoreboard players add @a bf_town 0
scoreboard players enable @a bf_create
scoreboard players enable @a bf_join
scoreboard players enable @a bf_invite
scoreboard players enable @a bf_accept
scoreboard players enable @a bf_leave

execute as @a[scores={bf_create=1}] run function brightforge:create_1
execute as @a[scores={bf_create=2}] run function brightforge:create_2
execute as @a[scores={bf_create=3}] run function brightforge:create_3
execute as @a[scores={bf_create=4}] run function brightforge:create_4
execute as @a[scores={bf_create=5}] run function brightforge:create_5
execute as @a[scores={bf_create=6}] run function brightforge:create_6
execute as @a[scores={bf_create=7}] run function brightforge:create_7
execute as @a[scores={bf_create=8}] run function brightforge:create_8

execute as @a[scores={bf_join=1}] run function brightforge:join_1
execute as @a[scores={bf_join=2}] run function brightforge:join_2
execute as @a[scores={bf_join=3}] run function brightforge:join_3
execute as @a[scores={bf_join=4}] run function brightforge:join_4
execute as @a[scores={bf_join=5}] run function brightforge:join_5
execute as @a[scores={bf_join=6}] run function brightforge:join_6
execute as @a[scores={bf_join=7}] run function brightforge:join_7
execute as @a[scores={bf_join=8}] run function brightforge:join_8

execute as @a[scores={bf_invite=1}] run function brightforge:invite_1
execute as @a[scores={bf_invite=2}] run function brightforge:invite_2
execute as @a[scores={bf_invite=3}] run function brightforge:invite_3
execute as @a[scores={bf_invite=4}] run function brightforge:invite_4
execute as @a[scores={bf_invite=5}] run function brightforge:invite_5
execute as @a[scores={bf_invite=6}] run function brightforge:invite_6
execute as @a[scores={bf_invite=7}] run function brightforge:invite_7
execute as @a[scores={bf_invite=8}] run function brightforge:invite_8

execute as @a[scores={bf_accept=1}] run function brightforge:accept_1
execute as @a[scores={bf_accept=2}] run function brightforge:accept_2
execute as @a[scores={bf_accept=3}] run function brightforge:accept_3
execute as @a[scores={bf_accept=4}] run function brightforge:accept_4
execute as @a[scores={bf_accept=5}] run function brightforge:accept_5
execute as @a[scores={bf_accept=6}] run function brightforge:accept_6
execute as @a[scores={bf_accept=7}] run function brightforge:accept_7
execute as @a[scores={bf_accept=8}] run function brightforge:accept_8

execute as @a[scores={bf_leave=1}] run function brightforge:leave

scoreboard players set @a bf_create 0
scoreboard players set @a bf_join 0
scoreboard players set @a bf_invite 0
scoreboard players set @a bf_accept 0
scoreboard players set @a bf_leave 0
