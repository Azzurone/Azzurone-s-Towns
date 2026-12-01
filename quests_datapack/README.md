# BrightForge Quests — development build

Separate Java datapack for BrightForge SMP.

## Included
- Clickable chat menu; ordinary players interact using trigger buttons and do not need OP.
- One daily random challenge per player, chosen from: collect 32 Oak Logs, collect 24 Wheat, or defeat 8 Zombies.
- Daily challenge rotates after 24 hours of that player's active server tick time.
- Manual daily reroll costs 5 diamonds.
- Automatic daily rewards: Oak Logs = 8 emeralds + 8 oak logs; Wheat = 12 bones + 8 bread; Zombies = 12 redstone + 6 emeralds.
- Five building jobs with minimum times of 30 minutes, 2 hours, 6 hours, 12 hours and 24 hours.
- Building jobs require moderator review; timer unlocks submission but does not auto-complete the build.
- Moderator approval gives difficulty-based material rewards; rejection clears the pending job.

## Moderator commands
Replace PLAYER with the player's exact username:
- Approve: `/execute as PLAYER run function brightforge_quests:approve_build`
- Reject: `/execute as PLAYER run function brightforge_quests:reject_build`

## Important limitations
- Development build; it has not yet been tested on the live server.
- One quest at a time per player.
- Daily timer counts loaded-player ticks and pauses while the player is offline.
- Building verification is manual.
- Requested 1–2% progressive difficulty scaling is not yet implemented.
- Scoreboard objective creation may print already-exists warnings on reload.
- Function and statistic criteria still require in-game validation on the target server version.

## Install
Use the GitHub Actions artifact named `BrightForgeQuests-Datapack`. Upload the ZIP contents (with `pack.mcmeta` and `data/` at the ZIP root) into the active world's `datapacks` folder. Restart or run `/reload` as an operator. Players open the menu with `/trigger bfq_menu set 1` or a clickable menu message.
