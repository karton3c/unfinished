# Unfinished

A 2D action platformer set inside an anime that nobody finished drawing. Early prototype made with Godot 4.

## The idea
You are the heroine of an unfinished anime. Parts of the world are only sketches and it is slowly being erased. The author never appears: you want to find out why he stopped drawing.

## Core mechanic: keyframes
1. Press **K**: your body stays where it is and you continue as a spirit.
2. Move or jump somewhere else.
3. Press **K** again: you snap back to your body, and the path becomes an ink line.

The spirit can only go so far from the body. At full length you stop falling and have half a second to return, otherwise the line snaps and nothing is drawn.

The line:
- is a platform you can stand and jump on (it fades after 4 seconds),
- is a slide when steep, and a solid wall when nearly vertical (75° or more),
- cuts enemies, ropes and webs on the way back,
- blocks ink shots and stops walking blots.

Monsters can still hurt your body while you are away. You get one return until you touch solid ground again.

## The world
One continuous map, no loading screens:
- **Intro:** movement, keyframes and the paint burst.
- **The drop:** a long shaft down to the crossroads. There is no way back up.
- **Crossroads:** the first save spot and ways to the cellar, the attic and one more place (the last two are placeholders).
- **Cellar:** dark, and you can see the faint rings of every sound.
- **Under the Table:** the first cellar path, built around sound.

## Under the Table
- Spiders are blind and react to noise: landing, pebbles, charging the burst, thrown buttons.
- They leave webs across gaps that you can walk on.
- Carry three buttons to the door. Burst next to the sewing kit for more.

## Controls
| Key | Action |
| --- | --- |
| A / D | move |
| Space | jump (hold for higher); press repeatedly to break free from a spider |
| K | keyframe |
| L (hold) | paint burst. You move slowly and cannot jump while charging |
| E | take, throw or insert a button |
| R | restart |
| 1 / 2 / 3 / 4 | start / art room / save spot / near Under the Table (development builds only) |

## Run
    flatpak run org.godotengine.Godot --path .

(or `godot --path .` if you have Godot 4 on your PATH)

## Code
- `world.gd`: layout of the whole world
- `player.gd`: movement, keyframe, ink line
- `main.gd`: camera, enemies, gates
- `stealth.gd`: sound, spiders, webs, buttons, cellar darkness

## Planned
The goal is a game of 4+ hours.
- save points that keep your progress, with teleporting between special ones
- a lamp in the cellar with 6+ paths, each hiding one thing it needs
- spiders walking on walls, and a blind spider boss
- eraser zones, character art, animation, color returning, music
