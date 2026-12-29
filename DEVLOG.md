# Dev Log

Mr. P builds this game alongside his classes, using the same repo, board and rules students use. This log records each step: what was built, why, and how it was tested.

- **Stand-up log** (short): quick notes for stand-ups and weekly reviews.
- **Build log** (detailed): step-by-step notes students can borrow for their own projects.

Claude (an AI assistant) coaches Mr. P and helps write this log. Mr. P builds Bonita's movement and jump by hand.

---

## Stand-up log

Newest first. Each entry: **Did / Next / Stuck on.**

### 2026-12-28
- **Did:** Wrote detailed sketch directions into SPRINT1.md, part 2, step 3. Changed the grid from 16 px to **64 px a square** (60 × 11 squares on 3 taped sheets), because 64 px is Bonita's jump: half a square is an easy step, 2 squares is a wall, and nothing should be about 1 square tall.
- **Changed plan:** No graph paper. Mr. P took photos of the real blocks, used AI tools to make idea pictures, and is drawing the three screens freehand: Block 1, the closed store's lot, Block 2. Heights get written on the drawings as numbers (32 = step, 128+ = wall).
- **Next:** Freehand sketches, then the mood board (step 3b).
- **Stuck on:** Nothing.

### 2026-12-27
- **Did:** Decided the level width: three screens (3840 px) with a camera that follows Bonita. The middle screen is the closed store's lot, where most of the game happens. The left and right screens are about a block each way, with open spots for neighbors in Sprint 2. Set up a way to stay on track across the CLI and desktop app: a "where you are" footer, a Parked list, and a rule for where decisions live. Added a mood board to part 2, after the sketch.
- **Next:** Part 2, step 3: sketch all three screens on paper (240 × 45 squares at 16 px each). Then step 6: camera, wider street, edges and background.
- **Stuck on:** Nothing.

### 2026-12-26
- **Did:** Planned Bonita's movement in 5 steps. Finished Step 1: Bonita's scene in shapes, placed in main. Chose to keep Godot's Basic Movement template and rework it. Changed main's root to Node2D, added the street: Bonita falls, lands, walks and jumps. Drafted GREYBOX-START.md for students. Read the whole template line by line, then reworked it: preset B tuning (frenetic), edge walls, own controls (WASD + arrows). Wrote coyote time and jump buffering from scratch: both work. Movement card's Sprint 1 list is done. Built a movement gym (5 test pieces) and found the climbing rule: up to 56 px. Set up this dev log and the first AI credit.
- **Next:** Labels look fine. Holding the merge: will use it to show teams how to merge. (Merging doesn't move a card on the Class Dashboard. Dragging the card to Done does.) Decide when to merge.

### 2026-12-26 (later)
- **Did:** Wrote SPRINT1.md (the Sprint 1 checklist) and the win condition. Started part 2 on branch `block-layout`: made `levels/gym.tscn` from main and cleared the gym out of `main.tscn`. Reorganized files into folders by thing (`bonita/`, `levels/`).
- **Next:** Part 2, step 3: sketch the block on paper (1 square = 16 px), and decide how many good dirt spots.
- **Stuck on:** Nothing.

---

## Build log

### Card: Bonita's movement and jump

**Goal:** Bonita walks, jumps and climbs low things. Movement is forgiving: this is an exploring game, not a precision platformer.

**The plan, one small step at a time (press Play after each):**
1. Make Bonita's scene (shapes only, no code) ✅
2. Gravity, so she falls and lands ✅ (from Godot's template, read and reworked)
3. Walking left and right ✅ (template)
4. Jumping ✅ (template)
5. Make it forgiving (coyote time and jump buffering) ✅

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

---

### Step 5a: Coyote time (done)

**The problem:** Bonita could only jump while touching the floor, so pressing jump a split second after running off a ledge did nothing. In a frenetic game, that feels unfair.

**The fix:** a grace period. For 0.1 seconds after leaving the ground, she can still jump.

**The code** (`bonita.gd`, lines 12–15 and 24–32), with each line read out loud:

| Code | Read it out loud |
|---|---|
| `@export var coyote_time = 0.1` | The setting: how long the grace lasts, tunable in the Inspector. |
| `var coyote_jump_timer = 0.0` | The countdown: how much grace is left right now. Starts empty. |
| `if is_on_floor(): coyote_jump_timer = coyote_time` | On the floor, fill the clock. |
| `else: coyote_jump_timer -= delta` | In the air, let it run down by the time since the last tick. |
| `if Input.is_action_just_pressed("jump") and coyote_jump_timer > 0:` | If jump was just pressed, and there's still grace time left... |
| `velocity.y = jump_velocity` | ...jump... |
| `coyote_jump_timer = 0.0` | ...and empty the clock, so the leftover grace can't become a second jump. |

All together: *"On the floor, fill the grace clock. In the air, let it run down. When jump is pressed and there's time on the clock, jump, and empty the clock."*

**How I tested it:** added `ShortLedge`, a 40 px step. With `coyote_time = 1.0`: walked off, waited, jumped in mid-air ✅. Pressed jump twice off the ledge: only one jump ✅. Ground jumps unchanged ✅. Back to `0.1`: it just feels fair.

**What went wrong / what I learned**

- Made the ledge by duplicating the street: the copy shared the street's 1280-wide shape, making an invisible wall. Tried resizing the parent body to fix it, but a body has no size (only Scale, which physics doesn't like). Fix: Make Unique, then size the ColorRect *and* the shape.
- Wrote `$CoyoteTimer = 0.0`. `$` means "find a child node with this name," so it was a parse error that stopped the *whole* script. A number I count down myself is already a timer, so I used the variable's name without `$`.
- Filled the clock with `0.0` (empty) instead of `coyote_time` (full), and counted down by `5.0` instead of `delta`.
- Wrote `and not is_on_floor()`, which flipped the rule: jumps only in mid-air, never from the ground.
- Got stuck turning my own English comments (`#is there time left?`, `#timer reset`) into code. The logic was right. Translating one line at a time, with a read-aloud sentence for each, got me unstuck.
- **Pattern to reuse:** an `@export` for *how long* plus a `var` for *how much is left*: fill it, count it down by `delta`, check `> 0`. Jump buffering is next and uses the same shape.

---

### Step 5b: Jump buffering (done)

**The problem:** the mirror image of coyote time. Pressing jump a split second *before* landing did nothing, because she wasn't on the floor yet. Frenetic players press early all the time.

**The fix:** remember a jump press for 0.1 seconds. If she lands while it's remembered, she jumps.

**The code** (`bonita.gd`, lines 16–18 and 34–44):

| Code | Read it out loud |
|---|---|
| `@export var jump_buffer_time = 0.1` | The setting: remember a press for a tenth of a second. |
| `var jump_buffer_timer = 0.0` | The countdown: how much memory is left. Starts at none. |
| `jump_buffer_timer -= delta` | Every tick, the memory fades a little. (No `if`: it always fades.) |
| `if Input.is_action_just_pressed("jump"): jump_buffer_timer = jump_buffer_time` | When jump is pressed, remember it. |
| `if jump_buffer_timer > 0 and coyote_jump_timer > 0:` | If there's a remembered press, and there's still grace time... |
| `jump_buffer_timer = 0.0` | ...jump, then forget the press, so one tap is one jump. ("Use it then empty it.") |

All together: *"Remember jump presses for a moment. Keep a grace clock full while on the floor. When there's a remembered press and grace time left, jump, and empty both."*

**How I tested it:** with `jump_buffer_time = 0.5`, pressing jump just before landing bounced her right back up ✅. One tap is one jump ✅. Pressing at the *start* of a jump never re-jumped after landing. That's correct: her jump lasts ~0.53 s, so the press is forgotten before she lands. Pressing near the end did re-jump. At 0.1 I couldn't tell buffered presses from normal ones, and that's the point: early feels the same as on time.

**What went wrong / what I learned**

- Didn't know whether to copy the coyote block or add lines inside its `if`. Test: *does this line only make sense when the `if` is true?* The buffer fills on any press and fades all the time, so it gets its own block. Inside `if is_on_floor()`, mid-air presses would never be remembered.
- "Model it on line 32" meant nothing to me. "Copy line 32, paste it, change the names" did.
- Typed just `jump_buffer_timer` with nothing after it: a line needs *what*, *do what*, *with what* (`jump_buffer_timer` `-=` `delta`).
- Thought I'd added `-= delta`, but it wasn't saved. The script tab shows `(*)` for unsaved changes.
- First time building by *changing* working code: swapping `Input.is_action_just_pressed("jump")` for `jump_buffer_timer > 0` on one line made the whole feature work.
- **Test the edges, not just the middle:** where does it stop working, and is that where it *should* stop?

---

### Step 6: Movement gym (done)

**Why:** testing on one ledge wasn't enough. Each gym piece answers one question, so when something feels wrong, I know which number to tune.

| Piece | Size | Question | Result |
|---|---|---|---|
| TallStep | 60 × 56 | Is ~56 px really climbable? | ✅ From a standstill, every time |
| TooTallWall | 30 × 100 | Does a tall wall block her? | ✅ Held |
| Step1 → Step2 | 40, then 80 | Does climbing in a row flow? | ✅ Step2 is too tall alone, so you *must* use Step1 |
| Step2 → LowRoof | same height, 40 px gap | Can she hop across? | ✅ |
| Under LowRoof | 60 px headroom | Head bonk? | ✅ Bonks and drops |

**Level design rule from Bonita's jump (preset B):** climbable = up to **56 px**. Her true limit is 56–64 (avoid it: it feels unfair). Over 64 = a wall, or a double-jump spot later.

**Recipe for a box sitting on the street:** body at (x, 680 − height), ColorRect (width, height), shape the same size at (width ÷ 2, height ÷ 2).

**What went wrong / what I learned**

- First duplicate (TallStep) kept ShortLedge's position and look, so it sat on top of it. A duplicate needs three changes: *move it* (body position), *size the look* (ColorRect), *size the feel* (Make Unique, then the shape).
- Typed the body's position into the CollisionShape2D, then overwrote it. Two "positions": the body's is where the piece sits in the world, a child's is measured from the body. Click the parent row to move the piece.
- A click-by-click table (node / field / value) with "rename first" made the last three pieces go right the first time.
- **Found a trap (softlock):** once Bonita drops into the space right of Step2, she can't get back. Step2 is 80 px (too tall), and the roof is 80 px up. In the real block, every place she can fall into needs a way out, or Restart has to cover it.
- Students design objects at any size and fit them in later. So the gym now shows the sizes on screen (Claude added these): each piece is labeled with its height and verdict, plus a **jump ruler** with lines at 64 px (max jump) and 56 px (climbable), and a note marking the trap.
