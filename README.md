# Unfinished

A 2D action platformer set inside an anime that nobody finished drawing. Early prototype made with Godot 4.

## The idea
You are the heroine of an unfinished anime. Parts of the world are only sketches and it is slowly being erased. You want to know why the author stopped drawing.

## Core mechanic: keyframes
1. Press **K**: your body stays where it is and you continue as a spirit.
2. Move or jump somewhere else.
3. Press **K** again: you snap back to your body, and the path becomes an ink line.

The spirit can only go so far from the body, so the line has a maximum length.

The line:
- is a platform you can stand and jump on (it fades after 4 seconds),
- cuts enemies and ropes on the way back,
- blocks ink shots,
- stops walking blots.

The catch: monsters can still hurt your body while you are away. The spirit cannot be hurt by them. You get one return until you touch solid ground again.

## World
- **Walking blot:** patrols, and rushes to your body when you leave it.
- **Chaser:** cannot be killed. It follows your body and shoots ink, so run.
- **Rope gate:** cut the rope with your return path to open it.
- **Paint door:** burst near the collected paint and a door draws itself.
- **Checkpoints:** flags where you come back after dying or falling.

## Structure
- **Scene 01:** teaches movement and keyframes.
- **Scene 02:** teaches the paint burst and ends with a paint door.
- **Crossroads (hub):** four long ways. There is no going back to the intro. The cellar, the attic and one more way are placeholders for now.

## Controls
| Key | Action |
| --- | --- |
| A / D | move |
| Space | jump (hold for higher) |
| K | keyframe |
| L (hold) | paint burst, unlocked near the end of Scene 01. You move slowly and cannot jump while charging |
| R | restart |
| E | take / throw (Under the Table) |
| 1 / 2 / 3 / 4 | jump to Scene 01 / Scene 02 / hub / Under the Table in the hub (development builds only) |

## Run
    flatpak run org.godotengine.Godot --path .

(or `godot --path .` if you have Godot 4 on your PATH)

## Code
- `player.gd`: movement, keyframe, ink line
- `scene_01.gd`, `scene_02.gd`, `hub.gd`, `stealth.gd`: level layouts
- `main.gd`: camera, enemies, gates, level switching

## Planned
The goal is a game of 4+ hours. Each way from the crossroads is a long mission, and all of them are needed to finish.

- **The cellar:** a small hub with an old lamp and 6+ paths, each hiding one thing it needs
- **Under the Table:** the first cellar path, built around sound (see below)
- puzzle rooms and secrets
- eraser zones
- first boss: a knight being redrawn mid-fight
- character art, animation, color returning to the world, music

## Level idea: Under the Table (first room playable, key 4)
The vibe is an unfinished drawing. The author never appears: the heroine only finds out why he stopped.

**Spiders**
- react only to sound,
- walk on walls and across gaps, leaving webs behind,
- their webs work like your ink lines but last about a minute; your line cuts them.

**Sound**
- every noise shows a faint ring, like a small shockwave,
- landing on loose pebbles in the floor makes noise, and they cannot be picked up,
- charging the paint burst makes noise too.

**Items**
- loose things glow light beige,
- small ones can be picked up and thrown, big ones pushed.

**Goal:** lure spiders to open the way, then beat the spider boss (Hollow Knight style) on a floor full of pebbles to get one of the 6+ things the cellar needs.
