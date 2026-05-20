# World-Class Obby Game — Master Plan

**Goal:** Build a Roblox obby game so fun and polished that players keep coming back and share it with friends.

---

## What Makes a World-Class Obby?

The best obby games on Roblox have:
- **Fun and varied obstacles** — not just jumping over blocks
- **A polished look** — themed worlds, good colors, cool effects
- **A reason to keep playing** — coins, badges, leaderboards, secrets
- **Satisfying progression** — starts easy, gets harder, feels rewarding
- **Great UI** — players always know their stage, time, and coins

---

## Game Overview

| Feature | Details |
|---|---|
| Total Stages | 50 |
| Worlds | 5 themed worlds × 10 stages each |
| Save System | Progress saved — come back and continue anytime |
| Leaderboard | Stage reached + Coins collected |
| Badges | Awarded for reaching each world |

---

## The 5 Worlds

| World | Theme | Vibe |
|---|---|---|
| 1 | Green Meadows | Easy, bright, grassy — beginner friendly |
| 2 | Ice Cavern | Slippery platforms, cold blue colors |
| 3 | Lava Zone | Kill bricks everywhere, moving platforms over lava |
| 4 | Sky Kingdom | High up in clouds, big gaps, wind effects |
| 5 | Space Station | Zero gravity feel, spinning obstacles, final boss stage |

---

## Obstacles (Full List)

| Obstacle | Description |
|---|---|
| Moving Platform | Slides left/right or up/down |
| Kill Brick | Glowing red — instant death on touch |
| Spinning Blade | Rotates around a center point |
| Shrinking Platform | Slowly disappears after you step on it |
| Bounce Pad | Launches you high into the air |
| Speed Boost Pad | Makes you run super fast for 3 seconds |
| Jump Boost Pad | Makes you jump extra high for 3 seconds |
| Disappearing Platform | Blinks on and off on a timer |
| Conveyor Belt | Pushes you forward or sideways |
| Rotating Room | Whole section spins slowly |

---

## Power-Ups & Collectibles

| Item | What It Does |
|---|---|
| Coin (Gold) | Worth 1 point — scattered around every stage |
| Gem (Blue) | Worth 5 points — hidden in secret spots |
| Speed Boost | Run fast for 3 seconds |
| Jump Boost | Jump higher for 3 seconds |
| Shield | Survive one kill brick without dying |

---

## UI (What Players See on Screen)

| Element | Position | What It Shows |
|---|---|---|
| Stage Counter | Top center | "Stage 12 / 50" |
| World Name | Below stage | "World 2 — Ice Cavern" |
| Coin Counter | Top right | Coin icon + number |
| Timer | Top left | How long they've been playing |
| Power-up indicator | Bottom center | Active power-up + time remaining |

---

## Save System

Player progress is saved using **DataStoreService** so:
- Stage reached is remembered between sessions
- Coins collected are saved
- Players can quit and come back where they left off

---

## Badges

| Badge | How to Earn It |
|---|---|
| First Steps | Complete Stage 1 |
| World 1 Complete | Finish Green Meadows (Stage 10) |
| World 2 Complete | Finish Ice Cavern (Stage 20) |
| World 3 Complete | Finish Lava Zone (Stage 30) |
| World 4 Complete | Finish Sky Kingdom (Stage 40) |
| World 5 Complete | Finish Space Station (Stage 50) |
| Coin Collector | Collect 100 coins |
| Speedrunner | Finish the whole obby in under 30 minutes |

---

## Build Phases

### Phase 1 — Core Game (DONE)
- [x] Player joins, gets leaderboard
- [x] Checkpoints save progress
- [x] Kill bricks
- [x] Moving platforms
- [x] Stage display on screen

### Phase 2 — More Obstacles
- [ ] Spinning blades
- [ ] Shrinking platforms
- [ ] Bounce pads
- [ ] Disappearing platforms
- [ ] Conveyor belts

### Phase 3 — Power-Ups & Coins
- [ ] Coins to collect
- [ ] Speed boost pads
- [ ] Jump boost pads
- [ ] Shield power-up
- [ ] Coin counter on screen

### Phase 4 — Polish & UI
- [ ] World name display
- [ ] Timer
- [ ] Power-up indicator
- [ ] Win screen with confetti
- [ ] Lobby/waiting area

### Phase 5 — Save System & Badges
- [ ] DataStore save/load progress
- [ ] DataStore save/load coins
- [ ] Badges for completing each world

### Phase 6 — World Building
- [ ] Design all 50 stages across 5 themed worlds
- [ ] Add theme colors and materials per world
- [ ] Add background music per world
- [ ] Add sound effects (jump, coin, checkpoint, death)
