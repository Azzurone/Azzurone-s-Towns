# BrightForge Towns

A social-only town datapack for **Minecraft Java 26.3**. The Aternos-compatible datapack is in the `datapack/` folder.

## Important limitations

Vanilla datapacks cannot register normal custom commands such as `/town new Midnapore`, cannot privately target another player's invitation, and do not provide arbitrary town-name input through a simple trigger command. This first datapack version therefore uses **eight fixed town slots** (Town 1–Town 8), each with a fixed colour. A town member can open the town for anyone to join; these are public invitations, not private player-targeted invites.

## Commands

- `/function brightforge:help` — show help.
- `/trigger bf_create set 1` through `8` — create the corresponding town slot (only once).
- `/trigger bf_invite set 1` through `8` — a member opens that town to joiners.
- `/trigger bf_join set 1` through `8` — join a town that is open.
- `/trigger bf_accept set 1` through `8` — accept the town's currently open invitation.
- `/trigger bf_leave set 1` — leave your current town.

Players can belong to only one town at a time. Town membership and team tags are stored in scoreboard/team data and persist with the world.

## Install on Aternos

1. Let the GitHub Actions workflow finish successfully.
2. Download the `BrightForgeTowns-Datapack` artifact ZIP from the workflow run.
3. Upload the ZIP to the world's datapacks folder using Aternos' supported datapack upload flow (do not upload the Paper plugin JAR).
4. Restart the server, then run `/reload` and `/datapack list` to confirm it is enabled.

This is a first conversion and should be tested on a backup world before use on the main server.

## Scope

No land claims, block protection, economy, shops, or gameplay advantages.
