# Top‑Down Shooter (Processing)

A small, arcade‑style top‑down shooter built with the Processing IDE (Java mode). You control a rotating player sprite that automatically faces the mouse. Press **Space** to fire bullets towards the mouse; avoid colliding with the animated “chicken” obstacles. When you collide, the game ends; press **Space** again on the Game Over screen to restart.

## Features
- Smooth rotation to face the mouse using a `Rotatable` helper class
- Animated obstacles cycling through three frames
- Bullet–obstacle collision and clean removal
- Simple game states: **PLAYING** and **GAMEOVER**
- Scrolling background effect

## Controls
- **Mouse**: aim (the player faces the cursor)
- **Space**: shoot (spawns bullets aimed at the cursor)
- **Space** on “You Lost”: restart the game

## Tech Stack
- Processing (Java mode)
- Core classes: `Player`, `Obstacles`, `Bullet`, `Rotatable`, and abstract `objectsInGame` base class
- Main sketch file: `sketch_241126b.pde`

## Project Structure
```
/ (Processing sketch root)
├─ sketch_241126b.pde         # main loop (setup/draw), game state, spawns & input
├─ classPlayer.pde            # player sprite, rotation & collision check
├─ classObstacles.pde         # obstacle frames, motion, boundary handling
├─ classBullet.pde            # bullet rotation, movement, collision with obstacles
├─ ObjectsInGame.pde          # abstract base class (x, y, size, display())
├─ Rotatable.pde              # rotation maths & helpers
└─ data/                      # images (see below)
```
> **Note:** Processing expects all assets in a `data/` folder next to the sketch. Create it if it does not exist.

## Required Assets (place in `data/`)
- `chicken1.png`, `chicken2.png`, `chicken3.png` — obstacle animation frames
- `gamebackground.png` — scrolling background
- `skyBlanc.png` — player sprite
- `bullet.png` — projectile sprite

## How to Run
1. Install the **Processing IDE** (Java mode).
2. Put all `.pde` files into a single sketch folder (folder name must match the main `.pde` file name or open the main file directly and Processing will handle it).
3. Create a `data/` folder and copy the required images above into it.
4. Click **Run** ▶ in Processing.

## How it Works (brief)
- **Rotation:** `Rotatable.headingToRotationAngle()` computes the angle towards the mouse; `Player.display()` and `Bullet.display()` use `pushMatrix/translate/rotate` to draw rotated sprites.
- **Game Loop:** `draw()` updates background, spawns obstacles on a frame timer, updates bullets in reverse order (safe removal), checks for collisions, and switches between `PLAYING` and `GAMEOVER`.
- **Shooting:** In `keyPressed()`, pressing Space spawns bullets at the player’s position, aimed using the stored rotation.
- **Restart:** In `GAMEOVER`, pressing Space re‑creates the player and lists, re‑seeding obstacles.

## Notes for Markers/Reviewers
- **No code changes** were made; this README and other repo hygiene files are provided to prepare the project for GitHub.
- Images are referenced by filename; ensure they are present under `data/` when running.

## Roadmap
- [ ] Add sound effects for shooting and collisions
- [ ] Add score and increasing difficulty
- [ ] Export platform builds via Processing’s “Export Application”
- [ ] Unit tests for rotation maths (via Processing test harness or Java extraction)

## Licence
This project is released under the MIT Licence (see `LICENSE`).

_Last updated: 2025-11-01_
