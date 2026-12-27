# Start Your Greybox

> **Draft.** Tested by Mr. P while building Team 16's game (2026-12-26). It may change before it goes to class.

A greybox is your game built from plain shapes: boxes, circles and labels. No art yet. You're testing whether the game is *fun* before anyone spends hours drawing it.

By the end of this guide you'll have: a player that falls and lands on a floor, in a scene that's set up the right way for the rest of the semester.

---

## Before you start: two ideas that save hours

**1. Where (0, 0) is.** In Godot 2D, (0, 0) is the **top-left corner** of the screen. x grows to the **right**. y grows **down**, so a bigger y means lower on the screen. The game screen is the thin purple box in the editor, from (0, 0) to (1280, 720).

```
(0, 0) ────────────── x grows → ──────── (1280, 0)
  │                                          │
  │  y grows ↓                               │
  │                                          │
(0, 720) ─────────────────────────────── (1280, 720)
```

**2. What you see and what you bump into are separate.** A `ColorRect` is what the player *sees*. A `CollisionShape2D` is what physics *feels*. You need both, and they must line up. Watch out:
- A ColorRect's position is its **top-left corner**.
- A CollisionShape2D's position is its **center**.

---

## Step 0: Make a branch

All code work goes on a small branch named after its card. A push to `main` puts the game online.

```
git switch -c your-card-name
```

---

## Step 1: Set up your main scene

Your repo's `main.tscn` starts with a **UI root** (a `Control` node) so the "coming soon" message can center itself. A game world works better under a `Node2D`.

1. Open `main.tscn`. Right-click the root node `Main` → **Change Type** → `Node2D`.
2. **The background will seem to disappear.** It isn't deleted: it was set to "fill my parent," and a `Node2D` has no size to fill. Select `Background`, and under **Layout** set Position `(0, 0)` and Size `(1280, 720)`.
3. The message moves off-center for the same reason. Select `Message` and set its Position and Size so it sits in the middle of the purple box, for example Position `(212, 300)`, Size `(855, 120)`.
4. **Ctrl+S** to save.

Keep the message. Later it can become your game's opening story line.

---

## Step 2: Make your player's scene

1. **Scene → New Scene → Other Node →** `CharacterBody2D`. Rename it after your player.
   - `CharacterBody2D` moves only when your code tells it to, which is what you want for a player.
2. Add a child `ColorRect`. Set its size and color. To put the player's **origin at their feet**, set its position to (−half the width, −the height). For example, a 24 × 16 player gets position `(-12, -16)`.
3. Add a child `CollisionShape2D`. In the Inspector set **Shape → New RectangleShape2D**, give it the same size as the ColorRect, and position it at (0, −half the height), for example `(0, -8)`.
4. Add a child `Label` with your player's **story name**, just above them. (Class rule: every important thing gets a label.)
5. Make a folder for your player (right-click `res://` in the FileSystem panel → **New → Folder…**, for example `player`) and save the scene inside it: `res://player/player.tscn`. Its script goes in the same folder later. Match capital letters exactly.
   - **Moving files later?** Always drag them inside Godot's FileSystem panel, never in your computer's file browser. Godot fixes every scene that points to the file; outside Godot, scenes break.

**Tip:** in its own scene, a small player looks huge and so does the label, because Godot zooms in to fit. That's normal. Judge sizes in `main.tscn` or by pressing Play.

---

## Step 3: Add a floor

1. In `main.tscn`, right-click `Main` → **Add Child Node** → `StaticBody2D`. Name it what it is in your story (Street, Ground, Deck...).
   - A `CollisionShape2D` does nothing by itself. It needs a body as its parent, and `StaticBody2D` is the body for things that never move.
2. Give it a child `ColorRect`: Position `(0, 0)`, Size `(1280, 40)`, and a color. **New ColorRects start 40 × 40 and white**, so set both.
3. Give it a child `CollisionShape2D` with a new `RectangleShape2D` of Size `(1280, 40)`. **Position `(640, 20)`**, the center of the box. New shapes start at 20 × 20, so set the size.
4. Move the floor itself to the bottom of the screen: Position `(0, 680)`.
5. Add a `Label` with the floor's story name.

---

## Step 3b: Block the edges

Players always try to walk off the edge first. Without walls, they fall forever.

1. In `main.tscn`, add a `StaticBody2D` named after your level's edges (like `BlockEdges`).
2. Give it two `CollisionShape2D` children, each a new `RectangleShape2D` of size `(20, 720)`:
   - Left: position `(-10, 360)`
   - Right: position `(1290, 360)`
3. Rename the shapes `LeftEdge` and `RightEdge`. No node should keep a default name like `CollisionShape2D2`.
4. No ColorRect needed: they're invisible walls. Turn on **Debug → Visible Collision Shapes** to see them while testing.

When your level gets wider than the screen, slide the walls out to its new ends.

---

## Step 4: Put your player in the world

1. Drag `player.tscn` (from its folder) in the FileSystem panel into `main.tscn`.
2. Set its Position **above** the floor, for example `(300, 600)`. Remember: smaller y is higher.
3. **Ctrl+S.**

---

## Step 5: Give your player a script

Right-click your player's root node → **Attach Script**.

- **Template:** follow your assignment's directions. Godot offers a "CharacterBody2D: Basic Movement" template that writes gravity, walking and jumping for you. If you use it, you must be able to explain every line, and it gets a row in `CREDITS.md`.
- Save the script in the player's folder, next to the scene (for example `res://player/player.gd`).
- Save the scene again after attaching, or the script won't be connected.

---

**Tuning numbers:** put numbers you'll want to adjust (speed, jump, gravity) in `@export var` so they show in the Inspector, and keep them as exports. Tune them on your player's own scene, not on the copy in `main.tscn`. **Gotcha:** a value changed in the Inspector beats the number in the script. If you change the script and nothing happens, look for the circular revert arrow next to that property in the Inspector.

---

## Step 6: Test it

1. Turn on **Debug → Visible Collision Shapes**. Now you can see what physics really feels.
2. Press **Play**.

**What you should see:** your player falls and lands on the floor. (With the Basic Movement template, the arrow keys walk and Space jumps.)

**If it goes wrong:**

| What happens | Probably why |
|---|---|
| Player falls through the floor | Floor's collision shape isn't under the gray box (check Position is the *center*), or it's still 20 × 20 |
| Player starts under the floor and falls forever | Player's y is bigger than the floor's y. Move the player up (smaller y) |
| Background covers only part of the screen | Background isn't at (0, 0) with Size (1280, 720) |
| Player stands on air, or sinks into the floor | Player's ColorRect and CollisionShape2D don't line up |
| Player walks off the screen and falls forever | No edge walls. See Step 3b |
| You resized a copy and the original changed too | Duplicated nodes share their shape. Inspector → right-click Shape → Make Unique |
| Nothing works, even walking | A parse error stops the whole script. Read the red line at the bottom of the script editor |
| Player doesn't move at all | Script not attached, or the scene wasn't saved after attaching |

---

## Step 6b (optional): Make jumping forgiving

If players press jump a split second *after* running off a ledge, nothing happens, and it feels unfair. Coyote time gives a short grace period. It's named after the cartoon coyote who hangs in the air before falling.

Write the plan as comments first, then turn each one into code:

```gdscript
## How long after leaving a ledge you can still jump, in seconds.
@export var coyote_time = 0.1      # the setting
var coyote_jump_timer = 0.0        # the countdown
```

Inside `_physics_process`, **before** the jump check:

```gdscript
	if is_on_floor():
		coyote_jump_timer = coyote_time      # on the floor, fill the clock
	else:
		coyote_jump_timer -= delta           # in the air, let it run down
```

Then change the jump check:

```gdscript
	if Input.is_action_just_pressed("jump") and coyote_jump_timer > 0:
		velocity.y = jump_velocity
		coyote_jump_timer = 0.0              # empty it, so there's no free second jump
```

**Read it out loud:** *"On the floor, fill the grace clock. In the air, let it run down. When jump is pressed and there's time on the clock, jump, and empty the clock."*

**Test it:** set `coyote_time` to `1.0` so you can feel it, walk off a ledge, wait, and press jump. Then set it back to about `0.1`.

**Watch out:**
- No `$` in front of `coyote_jump_timer`. `$` means a node in the Scene panel; this is just a number in your script.
- Count down by `delta`, not a number like `5`: `delta` is the seconds since the last tick.

### Add jump buffering too (same pattern, the other side)

Coyote time forgives pressing jump a bit *late*. Jump buffering forgives pressing a bit *early*, just before landing.

```gdscript
## How long a jump press is remembered before landing, in seconds.
@export var jump_buffer_time = 0.1   # the setting
var jump_buffer_timer = 0.0          # the countdown
```

In `_physics_process`, after the coyote block and before the jump check, in **its own block** (not inside `if is_on_floor()`, because presses in the air must be remembered):

```gdscript
	jump_buffer_timer -= delta                    # every tick, the memory fades
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = jump_buffer_time      # a press: remember it
```

Then, in the jump check, swap `Input.is_action_just_pressed("jump")` for the buffer, and empty it when used:

```gdscript
	if jump_buffer_timer > 0 and coyote_jump_timer > 0:
		velocity.y = jump_velocity
		coyote_jump_timer = 0.0
		jump_buffer_timer = 0.0                   # use it, then empty it: one tap, one jump
```

**Read it out loud:** *"Remember jump presses for a moment. Keep a grace clock full while on the floor. When there's a remembered press and grace time left, jump, and empty both."*

**Test the edges:** with `jump_buffer_time = 0.5`, press jump just before landing. She should bounce right back up. Pressing at the very start of a jump should *not* re-jump: the press is forgotten before she lands. Then set it back to about `0.1`.

---

## Step 7: Write it down

- Add a row to `CREDITS.md` for anything you didn't make yourself, and for anything AI helped with.
- Tell your team at stand-up what you built, what's next, and what you're stuck on.
