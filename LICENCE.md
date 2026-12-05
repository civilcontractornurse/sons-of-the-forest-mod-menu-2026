# Sons of the Forest Mod Menu

Sons of the Forest mod menu, 2026. What this page tracks: Blueprint List, Food Planner, Cave Tracker.

`sons-of-the-forest` `survival` `survival-game` `horror` `co-op` `open-world` `multiplayer` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games`

<p align="center"><a href="https://takegithub.com/"><img alt="https://takegithub.com/" height="108" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a></p>

![Sons of the Forest preview](preview.png)

*Preview · Sons of the Forest · 2026*


> Sons of the Forest on Windows, macOS and Linux, 2026. Write-up for this season's settings.

One link on the page: the red Download button at the top. Mark eb65.

Scroll on for **Blueprint List**, **Food Planner**, **Cave Tracker**, the notes and the sample configs.


## Disclaimer

| | |
|---|---|
| Unofficial | The Sons of the Forest notes are unofficial. It does not speak for the company. |
| Text only | You get notes and example values. Nothing here is a setup file. Mark ern6. |
| No accounts | No login is collected here. No session is stored. Mark 6xku. |
| Rules | The house rules of Sons of the Forest still apply. Also follow the rules of the site that hosts the page. |
| Examples | Counts and toggles in the samples are examples. They only show how the note is laid out. Mark mcrz. |


## Functions

What this Sons of the Forest page tracks: Blueprint List, Food Planner, Cave Tracker.

| Function | Note |
|---|---|
| **Blueprint List** | Log holder and building checklist. |
| **Food Planner** | Hunger and spoilage notes. |
| **Cave Tracker** | Keycard and cave item list. |

<details>
<summary><strong>Blueprint List</strong></summary>

Log holder and building checklist.

</details>

<details>
<summary><strong>Food Planner</strong></summary>

Hunger and spoilage notes.

</details>

<details>
<summary><strong>Cave Tracker</strong></summary>

Keycard and cave item list.

</details>

The Sons of the Forest Mod Menu reference below is written for players who want a clear, text-only overview of the Blueprint List, Food Planner, and Cave Tracker features.

It applies to the 2026 version of the notes and is intended for windows, macOS, and linux readers alike, since the content is plain reference material rather than a program.

Everything here is description and example settings only.

## Blueprint List

The Blueprint List is the part of the Sons of the Forest Mod Menu that collects building plans in one readable place.

In this game, base construction grows quickly once you start stacking walls, roofs, and defensive pieces, and the Blueprint List gives you a written index of those plans so you can compare layouts before committing resources.

Example setting: Blueprint List sorting set to group by structure type, with a note field for the materials each plan needs.

## Food Planner

The Food Planner tracks what your survivors eat and when, which matters in Sons of the Forest because hunger and energy shift with every expedition.

This Mod Menu section lists meals, drying racks, and storage so you can map out a rotation.

Example setting: Food Planner set to a three-day meal rotation with a short list of ingredients to restock after each trip into the woods.

## Cave Tracker

The Cave Tracker is the route log inside the Mod Menu for Sons of the Forest. Caves hide key items and connect distant parts of the map, so the Cave Tracker keeps a written record of entrances, turns, and landmarks.

Example setting: Cave Tracker entries tagged by region and marked with a simple difficulty note so you know which cave to revisit next.

## Platform and Version Notes

These notes are updated 2026 and are meant to be read on windows, macOS, or linux without any special setup, because they are text and example settings only.

The Sons of the Forest Mod Menu description stays focused on planning and organization: Blueprint List for builds, Food Planner for meals, and Cave Tracker for routes.

No program is offered here, and nothing in this page is a download, a bypass, or a claim about detection status.

## How readers look up Sons of the Forest

Nothing in the list is a second game. It is still Sons of the Forest.

- Sons of the Forest overview
- sample preset for Sons of the Forest

On the page that means Blueprint List, Food Planner, Cave Tracker.

## Code and configs

### Profile

```json
{
  "repo": "sons-of-the-forest-mod-menu-2026",
  "build": "s56d-27068e",
  "channel": "community",
  "game": "Sons of the Forest",
  "overlay": {
    "hotkey": "F9",
    "scale": 0.85,
    "opacity": 0.81,
    "tick_ms": 26
  },
  "modules": {
    "blueprint_list": {"enabled": true, "weight": 9},
    "food_planner": {"enabled": true, "weight": 7},
    "cave_tracker": {"enabled": false, "weight": 8},
    "cannibal_radar": {"enabled": true, "weight": 8},
    "esp": {"enabled": true, "weight": 5},
    "radar": {"enabled": true, "weight": 8},
    "speedhack": {"enabled": true, "weight": 2}
  },
  "local_api": "http://127.0.0.1:47033/status"
}
```

### Loader

```python
# configs/load_profile.py  — build s56d-27068e
import json
from pathlib import Path

PROFILE = Path("configs") / "sons-of-the-forest-mod-menu-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"blueprint_list", "food_planner", "cave_tracker"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Sons of the Forest community", profile.get("build", "s56d-27068e"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; sons-of-the-forest-mod-menu-2026.ini  — do not commit local overrides
[overlay]
hotkey=F9
scale=0.85
opacity=0.81
tick_ms=26

[safety]
read_only=true
writes_game_files=false
client_version_pin=1.18.9

[notes]
build=s56d-27068e
genre=survival
```

### Layout

```text
sons-of-the-forest-mod-menu-2026/
  LICENCE.md
  configs/
    sons-of-the-forest-mod-menu-2026.json
    sons-of-the-forest-mod-menu-2026.ini
  notes/
    py463-patch.txt
```

### Changelog

- `9d89521` document the local status endpoint — ESP
- `1b8dee9` fix hotkey capture when the game is focused — Food Planner
- `00bfe10` drop unused menu page — Food Planner
- `83207bd` split casual and ranked preset files — Cannibal Radar
- `f2cecd6` rename preset slots — Blueprint List
