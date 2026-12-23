# HOTEL: LAST FLOOR — Roblox Game

A Roblox Luau project for the luxury-hotel social hub + survival game. This repository is the game project; BluunbiRoom is only a visual/style reference and is not modified.

## First playable foundation
- Procedurally builds a luxury hotel lobby with marble-inspired floors, gold trim, chandeliers, three themed mode portals, and a RAM points exchange machine.
- Server-owned leaderstats and point awards; DataStore save/load for points and loft level (DataStores require a published Roblox experience and Studio API access enabled).
- Mode queue touch pads for **TOP FLOOR** (30-player round concept), **DOOM HALLWAY** (20-player / 3 winners concept), and **JUST WANNA GO HOME** (solo challenge concept).
- Starter client HUD and shop/loft panels.
- Architecture separates server logic, shared configuration, and client UI.

## Install into Roblox Studio
1. Install Roblox Studio and create a new Baseplate experience.
2. In Explorer, create the folders and scripts shown in the repository tree.
3. Copy each `.lua` file into the matching Script / LocalScript / ModuleScript.
4. Press Play to test the lobby and HUD.
5. Publish the experience, then enable **Game Settings → Security → Enable Studio Access to API Services** for save testing.

## Repository layout
- `src/ReplicatedStorage/HotelGame/Config.lua` — shared constants and shop catalog
- `src/ServerScriptService/HotelGameServer.server.lua` — map generation, stats, saving, server remotes, mode entry
- `src/StarterPlayer/StarterPlayerScripts/HotelHUD.client.lua` — HUD, shop and loft interface

## Important next steps
This is a starter playable foundation, not the finished live multiplayer game. The full round controllers, persistent loft furnishing placement, friend invite/doorbell flow, avatar clothing purchases, matchmaking across servers, and polished imported graphics need follow-up implementation and Studio testing. Never trust client-submitted currency or purchases; all economy changes must stay server-validated.

## Theme
Premium Roblox hotel social-game atmosphere: warm cream stone, champagne gold, dark teal accents, cinematic lobby scale, and clean modern UI. Adapted as a Roblox-native build inspired by the visual direction of the separate BluunbiRoom project.
