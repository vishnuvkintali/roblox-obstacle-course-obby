# Roblox Obby Game

**Status:** In progress (half done)

All the scripts for phases 1 to 5 (obstacles, coins, power-ups, UI, lobby, win screen, DataStore save) are done; badges and the world build (the 50 stages across 5 themed worlds) are not started.

A Roblox obstacle course (obby) written in Lua by Beanz. The goal is a polished obby players come back to: varied obstacles, coins and power-ups, a clear on-screen UI, and saved progress.

## Game Concept

- **50 stages** split into **5 themed worlds** of 10 stages each
- Checkpoints so a fall sends you back to your last stage, not the start
- Coins to collect, power-up pads, and a shield that blocks one death
- Progress (stage and coins) saved between sessions with DataStore
- A lobby to spawn in and a win screen with confetti at the end

| World | Theme | Vibe |
|---|---|---|
| 1 | Green Meadows | Easy, bright, grassy (beginner friendly) |
| 2 | Ice Cavern | Slippery platforms, cold blue colors |
| 3 | Lava Zone | Kill bricks everywhere, moving platforms over lava |
| 4 | Sky Kingdom | High in the clouds, big gaps, wind effects |
| 5 | Space Station | Zero gravity feel, spinning obstacles, final boss stage |

## Folder Structure

```
obby_game/
  ObbyGame.rbxmx           Phase 1 model file
  ObbyGame_Phase2.rbxmx    Phase 2 model file
  ObbyGame_Phase3.rbxmx    Phase 3 model file
  ObbyGame_Phase4.rbxmx    Phase 4 model file
  ObbyGame_Phase5.rbxmx    Phase 5 model file (latest, use this one)
  install.lua              Command Bar installer for the Phase 1 core game
  src/
    ServerScripts/         run on the server (ServerScriptService)
    LocalScripts/          run on each player's screen (StarterPlayerScripts)
    Modules/               shared settings (ReplicatedStorage/Modules)
  assets/                  images and sounds (empty for now)
```

## Phase Files (.rbxmx)

Each phase file is a full snapshot: it contains everything from the phases before it plus the new pieces. All of them include the Checkpoints folder (Checkpoint1 to Checkpoint3) and the StageConfig module.

| File | What it adds |
|---|---|
| `ObbyGame.rbxmx` | Core game: GameManager, CheckpointHandler, KillBrick, MovingPlatform, PlayerGui (stage display) |
| `ObbyGame_Phase2.rbxmx` | Obstacles: SpinningBlade, ShrinkPlatform, BouncePad, DisappearPlatform, ConveyorBelt, plus a DemoObstacles folder with one of each |
| `ObbyGame_Phase3.rbxmx` | Coins and power-ups: Coin, SpeedPad, JumpPad, ShieldPickup, plus a DemoItems folder with one of each |
| `ObbyGame_Phase4.rbxmx` | Polish: LobbySetup (spawn lobby with a PLAY pad) and WinScreen (confetti); PlayerGui gains timer, world name and power-up display. No demo folders |
| `ObbyGame_Phase5.rbxmx` | Save system: DataManager saves and loads Stage and Coins; GameManager now only builds the leaderstats |

## Scripts

Most obstacle scripts work by name: name any Part in Workspace the script's name and it gets that behavior.

**Server scripts** (`src/ServerScripts/`)

| Script | What it does |
|---|---|
| GameManager | Creates each player's leaderstats (Stage, Coins) on join |
| DataManager | Saves and loads Stage and Coins with DataStore (only works in a published game) |
| CheckpointHandler | Uses parts in `Workspace/Checkpoints` to update the player's stage and respawn point |
| LobbySetup | Builds the spawn lobby with a glowing PLAY pad that teleports to the start |
| KillBrick | Glowing red part that kills on touch; a shield absorbs one hit instead |
| MovingPlatform | Slides a platform back and forth |
| SpinningBlade | Rotates and kills on touch |
| ShrinkPlatform | Shrinks away when stepped on, then resets |
| BouncePad | Launches the player high into the air |
| DisappearPlatform | Blinks on and off on a timer |
| ConveyorBelt | Pushes the player; rotate the part to change direction |
| Coin | Spinning gold coin worth +1; respawns after 10 seconds |
| SpeedPad | Super speed for 5 seconds |
| JumpPad | Extra jump height for 5 seconds |
| ShieldPickup | Gives a purple bubble shield that blocks one kill brick |

**Local scripts** (`src/LocalScripts/`)

| Script | What it does |
|---|---|
| PlayerGui | On-screen stage counter, world name, timer and active power-up |
| WinScreen | Big YOU WIN screen with falling confetti at Stage 50 |

**Modules** (`src/Modules/`)

| Module | What it does |
|---|---|
| StageConfig | Shared settings: total stages, checkpoint colors, win message |

## How to Open It in Studio

**Option A: insert a phase file (recommended)**
1. Open Roblox Studio, then New, then Baseplate
2. Right-click Workspace (or use File, then Insert From File) and pick `ObbyGame_Phase5.rbxmx`
3. Move each folder to its home: ServerScripts contents into **ServerScriptService**, LocalScripts contents into **StarterPlayer > StarterPlayerScripts**, the Modules folder into **ReplicatedStorage**, and keep Checkpoints in **Workspace**
4. Press Play to test

**Option B: Command Bar installer (Phase 1 only)**
1. Open Roblox Studio, then New, then Baseplate
2. View, then Command Bar
3. Paste all of `install.lua` and press Enter
4. It builds the core scripts and three checkpoints; press Play

**Option C: by hand from `src/`**
Paste ServerScripts into ServerScriptService, LocalScripts into StarterPlayerScripts, and create a `Modules` folder in ReplicatedStorage for StageConfig. Add a `Checkpoints` folder in Workspace with parts named Checkpoint1, Checkpoint2 and so on.

To save progress in testing, publish the game and turn on **Game Settings > Security > Enable Studio Access to API Services**.

## Status

| Phase | Content | Status |
|---|---|---|
| 1 | Core game: leaderboard, checkpoints, kill bricks, moving platforms, stage display | Done |
| 2 | More obstacles: spinning blades, shrinking, bounce, disappearing, conveyor | Done |
| 3 | Coins, speed and jump pads, shield, coin counter | Done |
| 4 | World name, timer, power-up indicator, win screen, lobby | Done |
| 5 | DataStore save for stage and coins | Done |
| 5 | Badges for each world, Coin Collector and Speedrunner | Planned |
| 6 | World building: all 50 stages across the 5 themed worlds, per-world colors and materials, music and sound effects | Planned |

Also planned: a Rotating Room obstacle and blue Gems (worth 5) hidden in secret spots.

Known mismatch: `StageConfig.TOTAL_STAGES` is still 10 while WinScreen triggers at Stage 50; set StageConfig to 50 when the full world build lands.

The full masterplan lives outside this repo in the owner's workspace docs folder.
