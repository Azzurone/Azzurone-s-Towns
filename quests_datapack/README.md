# BrightForge Quests prototype

This is a separate Java datapack for BrightForge SMP.

## Included
- Clickable chat menu for ordinary players.
- Five building-job tiers with minimum timers: 30 minutes, 2 hours, 6 hours, 12 hours and 24 hours.
- One active building job per player.
- Submission unlocks only after the minimum timer.
- Submission is announced for moderator review. After checking the build and manually issuing its reward, an operator can reset the player's job with /execute as PLAYER run function brightforge_quests:reset_job.

## Not implemented yet
Daily quest selection and 24-hour rotations, diamond rerolls, collection quests, mob-hunting quests, automatic progress, moderator approval commands and automatic rewards are not included in this prototype. Building verification is manual because vanilla datapacks cannot reliably judge the quality or completion of a structure.

## Timer behaviour
The timer uses server ticks at 20 ticks per second. It pauses whenever the world stops ticking, so time spent while an empty server is paused may not count.

## Install
Put the ZIP contents in the active world's datapacks folder, restart or run reload as an operator, then use /trigger bfq_menu set 1. The clickable menu options do not require operator permissions.