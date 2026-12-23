# HOTEL: LAST FLOOR — Master Recovery Record

This file is the companion game specification for the full source backup. It records the game's identity, systems, controls, environment, and requested future features so recovery does not rely on remembering scattered chat messages.

## Canonical project
- Repository: `bluunbiGaming/RobloxGameCenter`
- Branch: `main`
- Browser source: `web/index.html`
- Browser playtest: https://bluunbigaming.github.io/RobloxGameCenter/
- Source blob SHA at this recovery snapshot: `4b7d9396b31eeb0b5d944c92b4a645d4f81a000f`
- Exact full source backup: [HOTEL_LAST_FLOOR_MASTER_BACKUP.html](./HOTEL_LAST_FLOOR_MASTER_BACKUP.html)

## Game identity and direction
- Game title: **HOTEL: LAST FLOOR**
- First target: a mobile-friendly browser game; later port/transition to Roblox.
- SquadWatch is a movement, camera, and visual-style reference only. Do not replace this hotel game with SquadWatch or modify the SquadWatch project as part of this work.
- Keep the luxury hotel identity, third-person character presentation, smooth movement, dodge action, cinematic elevator arrival, and mobile-first controls.

## Hotel hub / environment requirements
- Huge luxury hotel lobby with a premium grand-hotel look: marble flooring, gold/brass trim, tall atrium ceiling, pillars, large windows, chandeliers, luxury seating, reception/check-in area, elevators, and game-mode portals.
- Large lobby scale and high ceiling; the requested walkable stairs and second-floor balcony/level with railings.
- Reception desk with the stylish receptionist Khloe and a visible nameplate.
- Elevators, boutique/shop, points/cash exchange kiosk, and a private loft entrance.
- Collision boundaries and solid objects so the player cannot walk through walls, furniture, or important fixtures.
- The elevator opening must reveal the actual shared/current hotel lobby scene—not a gray screen or a separate frozen mockup. Future lobby edits should also appear in the elevator reveal.

## Elevator intro / host
- Cinematic elevator cabin, readable floor panel and buttons, metallic doors, cabin mirror/rail, stylish attendant/host character, and welcome text.
- Start interaction runs the elevator camera push/travel, arrival, doors opening, and welcome transition into the lobby.
- Keep the attendant distinct from the player avatar and lobby receptionist.

## Player / movement / camera
- Third-person avatar, centered follow camera, smooth camera interpolation and turning.
- Camera-relative movement and avatar orientation, walking animation/bob, and analog joystick movement.
- Mobile left joystick and right-side drag/swipe camera look; desktop keyboard movement also supported.
- Dodge left and right with quick lateral burst, cooldown, body lean, and visible wind streak/trail effect.
- Wall/object collision with axis-based sliding rather than walking through solid geometry.
- Keep controls usable on iPhone-sized screens; test touch interactions and camera dragging together.

## Cosmetics / progression ideas
- Dodge wind effect color cosmetics: 25 distinct choices with creative/futuristic names, including unusual/nonstandard colors.
- Future cosmetic shop should let players buy/select wind colors and save the chosen cosmetic.
- Lobby points/money machine should eventually connect to shop purchases and progression.

## Game modes requested
1. **Top Floor** — survival race/competition for up to 30 players; only one player reaches the top/wins, Squid-Game-inspired tension without copying protected assets.
2. **Doom Hallway** — separate challenge mode.
3. **Just Wanna Go Home** — separate mode with its own gameplay objective.

## Apartments / social / economy requested
- Each player can have a personal loft/apartment.
- Invite other players to visit.
- Upgrade gear and clothing.
- Buy furniture and home items; place/customize them in the apartment.
- Lobby machine for spending earned points on upgrades, cosmetics, furniture, and clothing.
- Long-term: online multiplayer, player identity/progression, persistent saved purchases/apartment decor, and social invites.

## Recovery checklist / scope truth
- The backup HTML is an exact copy of the `web/index.html` source at the SHA above.
- Latest code changes: corrected the player torso to the requested red material in all avatar source copies; added 3D walkable staircase steps, landing, upper balcony deck, and brass railings; then removed repeated live HTML script blocks. The live page now keeps the original base setup, one Three.js load, the newest 3D lobby/movement script, and one full elevator drop/landing/door-opening handler. The newest scene also retains the red player torso/shirt and added walkable staircase, upper-floor balcony deck, and brass railing geometry. The repeated copies are no longer in the live HTML; the recovery folder keeps the full exact source snapshot.
- This manifest also preserves the full design/feature requests so future rebuilding can follow them.
- **A feature listed as a requirement is not automatically implemented or verified.** The current source is a browser playtest build; online multiplayer, fully playable mode objectives, persistent player saves, real apartment customization/invites, and a complete functioning purchase economy may still need development.
- Before risky changes, create another dated full-source snapshot and update the manifest with its source SHA and commit.
