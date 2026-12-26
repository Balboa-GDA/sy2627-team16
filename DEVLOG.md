# Dev Log

Mr. P builds this game alongside his classes, using the same repo, board and rules students use. This log records each step: what was built, why, and how it was tested.

- **Stand-up log** (short): quick notes for stand-ups and weekly reviews.
- **Build log** (detailed): step-by-step notes students can borrow for their own projects.

Claude (an AI assistant) coaches Mr. P and helps write this log. Mr. P builds Bonita's movement and jump by hand.

---

## Stand-up log

Newest first. Each entry: **Did / Next / Stuck on.**

### 2026-12-26
- **Did:** Planned Bonita's movement in 5 steps. Finished Step 1: Bonita's scene in shapes, placed in main. Chose to keep Godot's Basic Movement template and rework it. Changed main's root to Node2D, added the street: Bonita falls, lands, walks and jumps. Drafted GREYBOX-START.md for students. Read the whole template line by line, then reworked it: preset B tuning (frenetic), edge walls, own controls (WASD + arrows). Set up this dev log and the first AI credit.
- **Next:** Step 5: make movement forgiving (coyote time, then jump buffering).
- **Stuck on:** Nothing yet.

---

## Build log

### Card: Bonita's movement and jump

**Goal:** Bonita walks, jumps and climbs low things. Movement is forgiving: this is an exploring game, not a precision platformer.

**The plan, one small step at a time (press Play after each):**
1. Make Bonita's scene (shapes only, no code) ✅
2. Gravity, so she falls and lands ✅ (from Godot's template, read and reworked)
3. Walking left and right ✅ (template)
4. Jumping ✅ (template)
5. Make it forgiving (coyote time and jump buffering)

---

### Step 1: Make Bonita's scene (done)

**What to do**

1. Make a branch first, so the work stays off `main`. A push to main puts the game online.
   ```
   git switch -c player-movement
   ```
2. In Godot: **Scene → New Scene → Other Node → `CharacterBody2D`**. Rename it `Bonita`.
3. Add a child `ColorRect`: size `24 × 16`, brown, position `(-12, -16)`.
4. Add a child `CollisionShape2D`: shape is a new `RectangleShape2D`, size `24 × 16`, position `(0, -8)`.
5. Add a child `Label` with the text `Bonita`, placed just above her.
6. Save as `res://bonita.tscn`.

**How to test**

Open `main.tscn`, drag in `bonita.tscn`, and add a floor: a `StaticBody2D` named `Street` with a gray `ColorRect` (`1280 × 40`) and a matching `CollisionShape2D`. Press Play. Bonita should sit still in the air. That's correct, because she has no code yet.

**Why it's built this way**

- **`CharacterBody2D`** moves only when your code tells it to. `RigidBody2D` is pushed around by physics (like a kicked ball) and `StaticBody2D` never moves (like the street). A player needs full control, so the movement feels designed instead of simulated.
- **Her origin point is at her feet.** "Put Bonita here" then means "put her feet here," which makes placing her on steps and respawning her at a garden simple. Decide where an object's origin goes on purpose.
- **What you see and what the physics feels are separate nodes.** The `ColorRect` is the look and the `CollisionShape2D` is the body. In Sprint 2 the box gets swapped for pixel art, and the collision doesn't change.
- **The Label** is a class rule: every important thing carries its story name, so anyone testing the greybox knows what they're looking at.

**What went wrong / what I learned**

- The `Bonita` label looked huge inside `bonita.tscn` but normal in `main.tscn`. Nothing was wrong: Godot zooms in to fit a tiny 24 × 16 scene, and the label's 16 px text is as tall as Bonita. Check sizes in the scene where the object lives (or press Play), not in its own zoomed-in scene.
- I hadn't actually added the street to `main.tscn` yet, so that moved to the start of Step 2.
- Idea for later (Sprint 2): Bonita is about 2% of a 1280 × 720 screen. With pixel art, a smaller game resolution scaled up (like 320 × 180) may read better.

---

### Step 2a: Set up main and add the street (done)

**What I did**

1. Changed `main.tscn`'s root from `Control` (a UI node, from the template repo) to `Node2D`.
2. Fixed the background and message, which lost their size and position (see below).
3. Added `Street`: a `StaticBody2D` with a gray `ColorRect` (1280 × 40) and a `CollisionShape2D` (1280 × 40 at its center, (640, 20)), placed at (0, 680).
4. Placed Bonita at (300, 600), above the street.
5. Attached `bonita.gd` (Godot's Basic Movement template) and saved.

**How I tested it**

Pressed Play: Bonita drops onto the street, walks with the arrow keys and jumps with Space. Godot's headless check showed no errors.

**What went wrong / what I learned**

- I first thought a ColorRect plus a CollisionShape2D would make a floor. A collision shape needs a physics body parent: `StaticBody2D` for things that never move.
- After changing the root to `Node2D`, the background vanished. It was anchored to "fill my parent," and a `Node2D` has no size. Giving it a fixed size (1280 × 720) fixed it.
- Then everything landed in the wrong place: the background covered a quarter of the screen, the message was off-screen, the street was at the top and Bonita was under it. One cause: **(0, 0) is the top-left corner of the screen and y grows downward.**
- New nodes come with defaults that don't line up: ColorRect is 40 × 40 and white, RectangleShape2D is 20 × 20. And a ColorRect is placed by its top-left corner, a collision shape by its center.

---

### Step 2b: Read the movement template, part 1: gravity (done)

Read the top half of Godot's Basic Movement template by answering one question per line.

| Line | What it means (in my words, sharpened) |
|---|---|
| `extends CharacterBody2D` | The script *is* a CharacterBody2D, so it gets everything that node type has: `velocity`, `is_on_floor()`, `move_and_slide()`. This is called inheritance. Ctrl+click the name to see the docs. |
| `JUMP_VELOCITY = -400.0` | Negative because y grows downward, so up is negative. Jump height ≈ speed² ÷ (2 × gravity) = 400² ÷ 1960 ≈ 82 px, about 5 Bonitas tall. Climbable things must be lower than that. |
| `const SPEED = 300.0` | A `const` never changes. An `@export var` can change during play and shows in the Inspector. Keep tunable numbers as exports for good. |
| `_physics_process(delta)` | Runs 60 times a second: physics *ticks*, steady on every computer (not drawn frames, which vary). `delta` ≈ 0.0167 seconds. |
| `if not is_on_floor(): velocity += get_gravity() * delta` | Every tick: if she's in the air, add a tick-sized piece of gravity (980 × 0.0167 ≈ 16) to her velocity. `delta` stays the same; her *velocity* grows, because `+=` adds to last tick's speed. |

**What went wrong / what I learned**

- I wasn't sure whether to remove `@export` once a number is tuned. Keep it: it's the game's control panel, and art changes will force retuning. Watch out: a value changed in the Inspector beats the script's number (look for the revert arrow).
- I said "60 fps." Close: `_physics_process` runs 60 *physics ticks* per second, separate from how often the screen draws.
- I thought `delta` grows. It doesn't. It splits "per second" into tick-sized pieces, and the velocity is what grows.

---

### Step 2b: Read the movement template, part 2: jump and walking (done)

| Line | What it means (in my words, sharpened) |
|---|---|
| `if Input.is_action_just_pressed("ui_accept") and is_on_floor():` | `just_pressed` is true only on the tick the key goes down, so holding Space doesn't pogo. `and is_on_floor()` stops mid-air jumps. (Step 5's coyote time loosens this.) |
| `velocity.y = JUMP_VELOCITY` | `=` *replaces* her up-speed, so every jump is the same height. `+=` would make jumps weaker while falling. |
| `Input.get_axis("ui_left", "ui_right")` | −1 for left, +1 for right, 0 for nothing or both. In between on a controller stick. |
| `velocity.x = direction * SPEED` | Instantly walking at ±300. No speed-up. |
| `move_toward(velocity.x, 0, SPEED)` | Moves sideways speed toward 0 by at most SPEED. Since that's the full speed, she **stops dead in one tick**. A smaller step (with `* delta`) would make her slide to a stop: a feel decision. |
| `move_and_slide()` | Last, because everything above decides the velocity. This moves her, handles collisions, and updates `velocity` and `is_on_floor()` for the next tick. |

**What went wrong / what I learned**

- I missed what `and is_on_floor()` does on the jump line: without it she could jump forever in mid-air.
- I thought `direction` was between 0 and 1. Left is negative (x grows right), so it's −1 to 1.
- The `move_toward` question was unclear (Claude's fault). The key point: the template's walking starts and stops instantly. Accelerating and skidding are tuning choices.

---

### Step 2c: Turn the numbers into exports (code done, tuning next)

**What I did**

- `const SPEED` and `const JUMP_VELOCITY` became `@export var speed` and `@export var jump_velocity`, and I updated every line that uses them.
- Added `@export var gravity = 980.0` and replaced `get_gravity()` with it.
- Added `##` comments, which show as tooltips in the Inspector.

**What went wrong / what I learned**

- First try: `velocity += gravity * delta` gave `SCRIPT ERROR: Invalid operands 'Vector2' and 'float' in operator '+'`. `velocity` is a pair (x, y). `get_gravity()` was a pair too, but my `gravity` is one number, so I have to say which part: `velocity.y += gravity * delta`. Down is y.
- `gravity = 980` without `.0` made it a whole number, so the Inspector would only take whole numbers. Fixed to `980.0`.
- The editor didn't catch the error before Play because `gravity` had no type. `@export var gravity := 980.0` would have flagged it early. Still deciding whether to ask students for types; `:=` is the cheap middle path.

**Tuning (ballpark, will change over time)**

Bonita is based on a real chihuahua: snappy, responsive, even frenetic. Tried three presets:

| Preset | Speed | Gravity | Jump velocity | Height | Air time | Verdict |
|---|---|---|---|---|---|---|
| A: Snappy | 320 | 1500 | −490 | ~80 px | 0.65 s | |
| **B: Frenetic** | **380** | **1800** | **−480** | **~64 px** | **0.53 s** | **Chosen**: fits the time pressure of the decay |
| C: Springy | 340 | 1300 | −510 | ~100 px | 0.78 s | Nice jump, less "her" |

Saved in `bonita.tscn`. Speed 150 felt too slow.

- Tuning order that made mixing make sense: pick jump height → pick gravity for snappiness → jump velocity = −√(2 × gravity × height).
- Raising gravity alone made her jump lower. That's why it felt snappy but short.
- My first "reset" didn't save in `bonita.tscn` (gravity stayed 1500). The which-value-wins gotcha, live.
- Double jump and short acceleration/deceleration: later, not Sprint 1.
- Walked her off-screen and fell forever: the street was only as wide as the window. Fix: invisible edge walls. Falling back to safety is the Restart card's job.- Built `BlockEdges`: one `StaticBody2D`, two tall shapes (`LeftEdge`, `RightEdge`) just past each side of the screen. She stops at both edges. Learned that duplicated nodes share their shape (Make Unique to split them).

---

### Step 2d: Bonita's own controls (done)

**What I did**

- Project Settings → Input Map: added `move_left` (A, Left), `move_right` (D, Right) and `jump` (Space, W, Up).
- Swapped `ui_accept`, `ui_left` and `ui_right` in `bonita.gd` for the new actions.

**Why**

`ui_` actions belong to Godot's menus. With a pause menu later, the same keys would drive both. Godot saves keys as *physical* positions, so WASD keeps its shape on other keyboard layouts.

**Result:** the template is fully reworked. Every line read and explained, her own numbers, her own controls. Steps 2–4 are done.
