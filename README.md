# Roblox Obstacle Course (Obby) — 5 Phases

A multi-phase obstacle course game built in Roblox with Lua. Players run through 5 increasingly difficult phases collecting coins along the way.

## Folder Structure

```
obby_game/
  src/
    ServerScripts/       ← scripts that run on Roblox's server (the referee)
      GameManager        ← handles players joining/leaving, sets up leaderboard
      CheckpointHandler  ← saves player progress at each checkpoint
      KillBrick          ← makes red bricks that kill the player
      MovingPlatform     ← makes platforms move back and forth
    LocalScripts/        ← scripts that run on the player's screen
      PlayerGui          ← shows "Stage: X" on screen
    Modules/             ← shared settings files
      StageConfig        ← all the settings in one place (stage count, colors, etc.)
  assets/                ← images, sounds, and other files (added later)
```

## How to Use in Roblox Studio

1. Open Roblox Studio → New → Baseplate
2. In Explorer panel, find **ServerScriptService** → paste ServerScripts there
3. Find **StarterPlayerScripts** → paste LocalScripts there
4. Find **ReplicatedStorage** → create a Folder called "Modules" → paste Modules there
5. In Workspace, create a Folder called "Checkpoints" and add parts named Checkpoint1, Checkpoint2, etc.
6. Press Play to test!

## Game Features
- Leaderboard showing each player's current stage
- Checkpoints so you don't restart from the beginning when you fall
- Kill bricks (glowing red parts) that send you back to your last checkpoint
- Moving platforms for extra challenge
