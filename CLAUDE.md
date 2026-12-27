# Team 16 capstone game (Mr. P's own game)

Mr. P teaches game design and builds this game alongside his students, using the same repo, board and rules they use. Explain things in plain language. The goal is that he understands and can explain every script.

## The game (working title: TBD)
- 2D side view, pixel art later. Mostly exploring with some easy climbing and jumping, not a precision platformer.
- The hero is Bonita (working name), a tiny scruffy dog. She roams a few city blocks around a big closed store, picks up food seeds in her fur and plants them.
- Decay is the one main tension: the color slowly fades out of the whole level. Each garden she plants brings some back. It should feel like a rush, with real risk.
- **Sprint 1 goal:** a player can plant seeds across a three-screen level to push back the decay before time runs out, and wind gets in the way.
- If this file and Mr. P disagree, Mr. P is right. Offer to update this file.

## Sprint 1: build only this
One level, three screens wide (3840 px), in simple labeled shapes. A camera follows Bonita.

| In the game | In the greybox |
|---|---|
| Bonita | Small brown rectangle that walks, jumps and climbs low things. Movement is forgiving |
| The level | Gray rectangles: street, steps, walls, a low roof. Middle screen: the closed store's lot, where most of the game happens. Left and right screens: about a block each way, with a few open spots where neighbors can stand in Sprint 2. Bonita starts in the middle of the lot |
| Food seeds | Small colored circles, one color and label per food: collards, tomatoes, beans. They all work the same way |
| Seeds in her fur | Colored dots on her body, 3 at most. When she's full, show "Fur's full! Go plant!" |
| Good dirt | Dark brown rectangles that turn green when planted |
| Decay | One number from 0 to 100 that rises over time and drops with each garden. A simple bar shows it, and the level gets darker as it rises |
| Wind | Light blue box that pushes her. It doesn't take her seeds yet |
| Restart | She goes back to her last living garden. The decay does not rewind, so failing costs time |
| Story | One line of text opens the game and one line ends it |

**How Bonita wins:** Bonita wins when every good dirt spot in the level is planted. Decay stops and drops to 0, the level goes back to full brightness, then the ending line shows.

Good build order: movement and jump, pick up seeds, plant, decay number and bar, wind, restart, opening and ending lines.

**When decay reaches 100 (decided 2026-12-26):** Decay at 100 is total decay: the game stops and a simple game-over screen shows a message and a Restart button. The button starts the whole game over from the very beginning: decay back at 0, every saved spawn point (like her last garden) cleared, and Bonita at the start (not back at her last garden, which would lose again right away). What game over really looks like, and what happens next, gets decided in a later sprint. Going back to her last garden only happens before decay reaches 100.

**Don't build yet, even if it sounds easy:** real art and sound, the color-fading shader, garbage and her nose, pigeons, elders, Nancy, wind that takes seeds, more blocks or screens past the three. The three screens are the prototype, not a second level. New ideas go on Mr. P's idea list (IDEAS.md), not in the game.

## Class rules
- Simple shapes only. No real art until Sprint 2.
- Put a Label with the story name inside each important thing's own scene.
- Never name the community problem (food deserts) inside the game. The player should feel it.
- Mr. P builds Bonita's movement and jump by hand. Coach him on those; don't write them unless he asks.
- Add one line to CREDITS.md for each asset, and for anything AI helped with.

## Sprint progress (SPRINT1.md)
- At the start of every session, read SPRINT1.md and tell Mr. P which part he's on and what's left.
- Update SPRINT1.md whenever a part is finished or the plan changes: check off the part, move "YOU ARE HERE," update the progress count, and break the new current part into small steps.
- When a part is done, say "Part X of Y done, next is ___."
- **Parked list:** when you notice something small that doesn't block the current step, add it to the "Parked" list in SPRINT1.md and keep going. Raise only blockers right away. Offer to sweep the Parked list at the end of a work chunk.
- **Footer:** end every reply with a short "where you are" box, as a quote block:
  - **Main task:** the current part and step
  - **Side trip:** the tangent we're on, or "none"
  - **Waiting to push:** finished changes not on GitHub yet, or "nothing"
  - **Waiting on you:** questions Mr. P still needs to answer, or "nothing"
  - **Parked: N:** how many items are on the Parked list in SPRINT1.md (count them each time, don't guess)

  Keep "waiting to push" (done, just not pushed) separate from "waiting on you" (needs his answer). After a push, say his desktop app can see it now.

## Where decisions live
Sprint 1 build decisions live in this repo. Story, characters and ideas for later sprints live in the Team 16 doc, which the desktop app updates. If they disagree about Sprint 1, this repo wins.

Only the CLI writes to this repo. The desktop app reads the pushed files and drafts change requests, and Mr. P pastes them here.

## How to work here
- Godot 4.8 only, GDScript, Compatibility renderer (this game runs on the web).
- One small piece at a time: say the plan in a sentence or two, build it, then say how to test it.
- Keep two files updated as you go, without being asked: DEVLOG.md (a short stand-up log, plus a detailed build log students can learn from) and IDEAS.md (ideas for students' handouts, team repos and boards first, then later game ideas and open questions). Mention each update in one line.
- Keep parts separate (seed, garden, wind and decay each in their own scene or script), so the game still makes sense if a part never gets built.
- Folders by thing: each part gets its own lowercase folder holding its scene and script (`bonita/`, then `seeds/`, `garden/`, `wind/`, `decay/`). Test scenes and levels go in `levels/`. `main.tscn` and the `.md` files stay at the top.
- Put numbers Mr. P will want to tune, like decay speed, wind strength and seed limit, in @export variables.
- Before editing a scene (.tscn) or project.godot, ask Mr. P to save and close it in Godot, so nobody's changes get overwritten.
- Keep the project at the top of the repo. Match capital letters exactly in file names.
- Don't change export_presets.cfg, the .github folder or the ci folder.
- Code work goes on a small branch named after its card, like player-jump. Ask before committing, merging or pushing. A push to main puts the game online.
- This repo is public. Don't put anything private in it.

## Template changes
- When Mr. P says "template change," add an entry to the "Template changes" section at the top of IDEAS.md: the date, the file, what to change, why, and a status.
- Status is Maybe, Yes or Sent out. New entries start as Maybe. Only Mr. P changes an entry to Yes.
- Never edit the template repo (Balboa-GDA/capstone-template) or other teams' repos yourself.

## Check for errors
Godot is installed as a Flatpak:

```
flatpak run org.godotengine.Godot --headless --path . --import
flatpak run org.godotengine.Godot --headless --path . --quit-after 120
```

Read the output for ERROR or SCRIPT ERROR lines. This doesn't replace playing it: Mr. P presses Play and says how it feels.
