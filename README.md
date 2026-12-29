# Unfinished (Niedorysowana)

A 2D action platformer set inside an anime that nobody finished drawing. Made with Godot 4. Early prototype.

**Status:** ✅ in the game · 🚧 partly there · 📝 planned

## Story
You are the heroine of an unfinished anime. The author stopped drawing: parts of the world are only sketches, and it is slowly being erased.

- You come from a **colored world** and are only traveling through the uncolored one.
- The author **never appears**. He is unavailable, and your task is to find out **why he stopped drawing**.
- You learn about him only from what he left behind: notes, sketches, unfinished places.

## The vibe
The whole game should feel like **an unfinished drawing**: paper, ink, pencil lines, half-drawn things. It is not a "tiny person in a giant world" game, even when a level takes place under a table.

## What we want to achieve
- A game of **4+ hours**.
- A connected world in the spirit of **Ori and the Will of the Wisps**: long, separate ways that you do not see from each other and that rarely meet again.
- Missions and puzzles in the spirit of **Ori** and **Little Nightmares**: each area asks you to get something working, and you need **all of them** to finish the game.
- No loading screens: one continuous road.

## The heroine
Concept: muted purple palette, X hairclip, school uniform, oversized jacket, ink and glitch effects, a melancholic look, pixel art in game. 📝 Character art is on hold, so the game uses simple graphics for now.

## Core mechanic: keyframes ✅
1. Press **K**: your body stays where it is and you continue as a spirit.
2. Move or jump somewhere else.
3. Press **K** again: you snap back to your body, and the path becomes an ink line.

Rules:
- The spirit can only go so far. At full length you stop falling and have half a second to return, otherwise the line snaps and nothing is drawn.
- One return until you touch solid ground again.
- Monsters can hurt your body while you are away.

The line:
- is a platform you can stand and jump on, and it fades after 4 seconds,
- is a slide when steep, and a solid wall when nearly vertical (75° or more),
- cuts enemies, ropes and webs on the way back,
- blocks ink shots and stops walking blots.

## Paint burst ✅
Hold **L** to charge, then burst. It breaks paint doors and hurts blots nearby. While charging you move slowly and cannot jump. It is loud.

## Enemies and obstacles
- ✅ **Walking blot:** patrols, and rushes to your body when you leave it.
- ✅ **Chaser:** cannot be killed. It follows you and shoots ink.
- ✅ **Rope gate:** cut the rope to open it.
- ✅ **Paint door:** blow it up with the burst.
- ✅ **Spider:** see below.
- 📝 **Eraser zones.**
- 📝 **First boss idea:** a knight being redrawn mid-fight.

## The world
### Intro ✅
Teaches movement, keyframes and the paint burst, from the bedroom to the art room.

### The drop ✅
A long shaft down to the crossroads. There is no way back to the intro.

### Crossroads (hub) 🚧
- **Upper left:** where you came from. It can't be reached again.
- **Lower left:** the cellar. 🚧
- **Upper right:** the attic. 📝 The entrance needs a jump from your own line.
- **Lower right:** not decided yet. 📝

## The cellar 🚧
A big chapter of its own, with **6+ paths**, each leading to one thing needed to finish the cellar. Paths go under furniture, into holes in the wall and so on. It is dark, and sounds show up as faint rings, like small shockwaves.

📝 Idea for the center: an old lamp that you bring back to life with the things you collect.

## Under the Table 🚧
The first cellar path. It runs from right to left, and the first room should take 3-4 minutes.

**Spiders**
- They are blind and react only to sound.
- They leave webs that work like your ink lines, but last about a minute. Your line cuts them.
- ✅ They cross gaps. 📝 They will also walk on walls.
- Lure them with noise so their webs open your way.

**Sound** ✅
- Landing, loose pebbles, charging the burst and thrown buttons all make noise.
- Pebbles are stuck in the floor: you can't pick them up, only jump over them.

**Items**
- Loose things glow light beige.
- ✅ Buttons can be picked up, thrown and used again.
- 📝 Big things can be pushed.
- ✅ In rooms that need buttons, a burst next to the **sewing kit** makes more, so you can't get stuck.

**First room** ✅
Get across the wide gap on a spider web and carry three buttons to the door.

**Later** 📝
More rooms, several spiders whose webs you shape into a path, and at the end a **spider boss** (Hollow Knight style) in an arena full of pebbles. She gives one of the cellar's things.

## Saving 🚧
- ✅ Checkpoints bring you back after death. Progress is lost when you close the game.
- 📝 **Save spots** in set places. The first one is at the bottom of the crossroads.
- 📝 Special save spots, for example after a boss, let you **teleport** between each other.

## Controls
| Key | Action |
| --- | --- |
| A / D | move |
| Space | jump (hold for higher); press repeatedly to break free from a spider |
| K | keyframe |
| L (hold) | paint burst |
| E | take, throw or insert a button |
| R | restart |
| 1 / 2 / 3 / 4 | start / art room / hub / Under the Table (development builds only) |

## Run
    flatpak run org.godotengine.Godot --path .

(or `godot --path .` if you have Godot 4 on your PATH)

## Code
- `world.gd`: layout of the whole world
- `player.gd`: movement, keyframe, ink line
- `main.gd`: camera, enemies, gates
- `stealth.gd`: sound, spiders, webs, buttons, cellar darkness

## Next steps
1. Play through the whole road and fix rough places.
2. Room 2 under the table: two spiders and wall walking.
3. Save spots that keep progress.
4. The other cellar paths, as placeholders first.
5. The spider boss.
