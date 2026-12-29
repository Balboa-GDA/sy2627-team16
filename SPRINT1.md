# Sprint 1 Greybox Checklist

**Sprint 1 goal:** a player can plant seeds across a three-screen level to push back the decay before time runs out, and wind gets in the way.

Build order comes from CLAUDE.md. Simple labeled shapes only. Each part gets its own scene or script, so the game still makes sense if a part never gets built.

**Progress: 1 of 8 parts done.**

---

- [x] **1. Movement and jump**
  - *What it is:* Bonita (a small brown rectangle) walks, jumps and climbs low things, with forgiving controls.
  - *Done when:* she runs, jumps ~64 px, climbs anything up to 56 px, and coyote time plus jump buffering make jumps feel fair. ✅ Done and tested on branch `player-movement`. Merge held for a live demo with students.

- [ ] **2. Lay out the real level** ← **YOU ARE HERE**
  - *What it is:* a level three screens wide (3840 px) in gray rectangles, sized from Bonita's jump, with a camera that follows her. Middle screen: the big closed store's lot, where most of the game happens (street, steps, walls, a low roof). Left and right screens: about a block each way, with a few open spots where neighbors can stand in Sprint 2. Bonita starts in the middle of the lot.
  - *Done when:* you can walk and climb the whole level with nowhere to get stuck, and every piece has a label.
  - **Small steps:**
    1. ✅ Make a branch `block-layout` from `player-movement` (so Bonita comes along).
    2. ✅ In Godot's FileSystem panel, duplicate `main.tscn` and name the copy `gym.tscn`, then move it into the `levels` folder (it lives at `levels/gym.tscn`). Then delete the gym pieces, jump ruler and trap note from `main.tscn`. Keep Bonita, Street and BlockEdges in both.
    3. Sketch the level on paper: the closed store, steps, walls, low roof, and rough spots for good dirt and seeds. Use the rule: climbable is up to 56 px, walls are over 64 px.
       - **Paper:** 3 sheets of graph paper turned sideways, taped into one strip. **1 square = 64 px**, so each screen is 20 squares wide and about 11 tall. Draw a thick line every 20 squares and label the bottom 0, 1280, 2560, 3840. The street runs along the bottom row (its top is y = 680). Bonita is 24 × 16 px.
       - **Height rule:** half a square (32 px) is an easy step. 2 squares or more (128+ px) is a wall. Never draw anything about one square tall, because that's the 56–64 px "maybe" zone.
       - **Middle screen (x = 1280–2560), the store's lot:** the big closed store as a tall wall along the back (3–4+ squares), a mostly open lot, a low roof (loading dock or awning) reached by half-square steps or crates, steps up to a door or dock, and an X at x = 1920 where Bonita starts.
       - **Left and right screens:** sidewalk, a couple of buildings, a stoop or fence, and 2–3 flat open spots on each side marked "neighbor."
       - **In pencil:** "D" for good dirt (about 4–6, more in the lot, one or two up high), "S" for seeds (a little away from the dirt, since she carries 3 at most), and an arrow where wind could push her.
       - **Check:** trace a path with your finger from the X to every D and S. Can she get back down and out of every spot, with no pits or corners she can't leave? Does every piece have a word on it? Those words become the labels. Snap a photo when you're done.
    3b. Make a mood board on the [Team 16 Padlet](https://padlet.com/SFUSD/grow-vs-decay-mood-board-s026sd5oalw70i98sx8j): pictures for how the level and Bonita should look and feel. It guides the Sprint 2 art; nothing from it goes into the greybox. *(Added 2026-12-27: this sprint, after the sketch.)*
    4. ✅ Decide the width: three screens (3840 px) with a camera that follows Bonita. *(Decided 2026-12-27.)* The store's lot runs from x = 1280 to 2560.
    5. Build the pieces from the sketch. For each one: rename it, move it, Make Unique, size the shape, size the look, add a label.
    6. Make room for three screens: add a `Camera2D` as a child of Bonita, and set its Limit Left to 0 and Limit Right to 3840 so it never shows past the ends. Move `BlockEdges`' right wall from x = 1290 to 3850 (the left wall stays at −10). Widen `Street`'s ColorRect to 3840, and its collision shape to 3840 wide, re-centered at x = 1920 (half of 3840). Widen `Background` to 3840. Then move Bonita's start spot in `main.tscn` from (300, 600) to (1920, 600), the middle of the store's lot. Do this after the camera, or she starts off screen.
    7. Mark future spots with labels only ("good dirt here," "seed here"). The real dirt and seeds come in parts 3 and 4.
    8. Walk the whole level: can you reach everything, and get out of everywhere? Fix any traps.
    9. Commit and push.

- [ ] **3. Pick up seeds**
  - *What it is:* small colored circles with labels (collards, tomatoes, beans) that stick in Bonita's fur as colored dots, 3 at most.
  - *Done when:* touching a seed adds a dot on her body; with 3 dots she can't take more and "Fur's full! Go plant!" shows.

- [ ] **4. Plant**
  - *What it is:* good dirt (dark brown rectangles) where Bonita drops a seed to start a garden.
  - *Done when:* at good dirt she can plant one seed from her fur, the dirt turns green, and one dot leaves her fur.

- [ ] **5. Decay number and bar**
  - *What it is:* one number from 0 to 100 that rises over time and drops with each garden, shown as a simple bar; the level gets darker as it rises.
  - *Done when:* the bar fills on its own, planting pushes it back down, and the screen visibly darkens as decay rises. At 100: Decay at 100 is total decay: the game stops and a simple game-over screen shows a message and a Restart button. The button starts the whole game over from the very beginning: decay back at 0, every saved spawn point (like her last garden) cleared, and Bonita at the start (not back at her last garden, which would lose again right away). What game over really looks like, and what happens next, gets decided in a later sprint.

- [ ] **6. Wind**
  - *What it is:* a light blue box that pushes Bonita. It doesn't take her seeds yet.
  - *Done when:* walking into the wind box pushes her sideways hard enough to matter, and its strength is tunable in the Inspector.

- [ ] **7. Restart**
  - *What it is:* when she fails, she goes back to her last living garden; the decay doesn't rewind, so failing costs time.
  - *Done when:* failing puts her at her last garden with decay unchanged. Going back to her last garden only happens before decay reaches 100. At 100 it's game over, and that screen's Restart button starts the whole game over (see part 5).

- [ ] **8. Opening and ending lines**
  - *What it is:* one line of story text opens the game and one line ends it.
  - *Done when:* the game starts with the opening line and shows the ending line when it ends. (The "coming soon" message in `main.tscn` can become the opening line.)
  - *How Bonita wins:* Bonita wins when every good dirt spot in the level is planted. Decay stops and drops to 0, the level goes back to full brightness, then the ending line shows.

---

## Parked
Small things noticed mid-task that don't block the current step. Sweep at the end of a work chunk.

- *(nothing parked)*

---

**Not in Sprint 1** (goes on the ideas list, not in the game): real art and sound, the color-fading shader, garbage and her nose, pigeons, elders, Nancy, wind that takes seeds, more blocks or screens past the three, double jump, real color returning when she wins (Sprint 2).
