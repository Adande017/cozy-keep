# Cozy Keep

A 1–4 player cozy survival-crafting prototype: farm, fish, decorate, and rebuild a floating island together — no PvP stress, drop-in/drop-out co-op.

## What's in this starter
- Player movement (WASD) with sprite animation
- Tilling soil → planting seeds → waiting for growth → harvesting
- Crop growth over time (carrot, potato, pumpkin)
- Simple day/night cycle
- UI hotbar & crop status
- Godot 4.x project

## How to run
1. Install **Godot 4.2+** (Standard build is fine).
2. Open Godot → **Import Project** → select this folder (`cozy-keep/`).
3. Press **Play** (F5) or run `Main.tscn`.

## Project layout
```
cozy-keep/
├── project.godot           # Godot project config
├── README.md               # this file
├── scenes/
│   ├── Main.tscn           # world container
│   ├── Player.tscn         # player character
│   ├── FarmTile.tscn       # tilled soil slot
│   ├── Crop.tscn           # growing plant
│   └── UI.tscn             # hotbar + clock
└── scripts/
    ├── player.gd
    ├── farm_tile.gd
    ├── crop.gd
    ├── game_manager.gd
    └── ui_manager.gd
```

## Core gameplay loop (v1)
1. Walk up to grass, press **E** to till soil.
2. Press **E** on tilled soil to plant a seed (select seed with **1/2/3**).
3. Wait — crops grow on a timer (shown in UI).
4. Press **E** on a mature crop to harvest.
5. Decorate your island; invite friends (multiplayer placeholder in `game_manager.gd`).

## Next steps after prototype
- Add a seed inventory & backpack
- Add watering mechanic (crops grow faster when watered)
- Add seasons & weather
- Add multiplayer via Godot's `ENetMultiplayerPeer`
- Add furniture/placement system

Made with [OpenClaw](https://openclaw.ai) 🦞