# Badmosi (MVP)

**A top-down pixel adventure set on the IIIT-B campus.** The Admin has issued Circular No. 404, brainwashed every club into enforcing it, and put campus on lockdown. You are Badmos, the last one still free.

This is the one-week MVP build: the campus, four clubs, the Admin, and the Corner House party at the end.

[![Godot 4.7.2](https://img.shields.io/badge/Godot-4.7.2-478CBF?style=for-the-badge&logo=godotengine&logoColor=white)](https://godotengine.org/download/archive/4.7.2-stable/)
[![GDScript](https://img.shields.io/badge/GDScript-100%25-355570?style=for-the-badge)](scripts/)
[![384 x 216](https://img.shields.io/badge/Resolution-384%20x%20216-9bdc4b?style=for-the-badge&labelColor=140f1d)](#pixel-rules)
[![4 clubs](https://img.shields.io/badge/Clubs-4%20minigames-5fd3e0?style=for-the-badge&labelColor=140f1d)](#the-clubs)

## The story

Circular No. 404 says fun is pending approval. Every club on campus is enforcing it. Beat a club at its own game and it snaps out of it and joins you. Free all four, then walk into Aryabhatta reception and take on the Admin. The game ends the only way it can: a Corner House party.

## How to play

Pick up where the title screen leaves off, then walk the campus. The map follows the campus Keep Fit board: the main gate beside the football and cricket ground, the koi pond lawn, Aryabhatta, the Visvesvaraya and Lilavati hostels with the throwball court in the corner between them, the courts, and the MPH and Bhaskara block around one courtyard.

Walk into a door to see what is inside. Four doors hold clubs; the rest have something to say.

- **Attendance** is your health. Every minigame mistake and every hit costs some. At 0% you are **DETAINED** and the Admin mails your parents.
- A **Proxy** is an extra life: a friend marks you present.
- **Pixels (px)** are money, earned from clean runs and from the pixels enemies drop.
- Each club card is a **SEM UP**: more fight damage.
- **Security guards** patrol the paths. Get spotted on a path and they chase you. Caught means a fine and a walk back to the gate.
- Nap in **Visvesvaraya V121**, Badmosi's old room, for full Attendance once per visit to campus. The Aikyam volunteer on the lawn does the same.

At any moment in a minigame you can hold **F** to say `F*** IT!`: the minigame shatters into pixels and turns into a beat 'em up fight with the whole club. Beating a club either way frees it.

### Controls

| Action | Keys | Gamepad |
|---|---|---|
| Move | W A S D or arrow keys | Left stick or d-pad |
| Confirm in menus | J, Z or Enter | A / Cross |
| Back in menus | K, X or Esc | B / Circle |
| Attack (3-hit combo) | J, Z or Enter | X / Square |
| Dodge (a dash with a moment of safety) | K or X | A or B |
| Special (Downscale) | L or C | Y / Triangle |
| Campus map | L | Y / Triangle |
| Flip the table | Hold F for 1 second | Hold both triggers |
| Pause | Esc | Start |
| Fullscreen | F11 | |

### The clubs

| Club | Game | Ally perk once freed |
|---|---|---|
| Impulse, the dance club | Dance-off: repeat COUNT EIGHT's arrow phrases on the beat | -20% dodge cooldown |
| Symphony, the music club | Piano tiles: each correct press plays the next note of Ode to Joy | +1 hype on every combo finisher |
| Parvaaz, the theatre club | Stage fright: grab three props without being caught in a spotlight | +1 Proxy |
| 8-Bit, the student magazine | Proofread the cover: find the wrong pixels before the deadline | +10% move speed |
| The Admin | No game. Three phases, and it upscales itself | - |

Every club head telegraphs its attacks. Their name card lists what each one does.

## Where the code is

| Folder | What it holds |
|---|---|
| `scripts/autoload/` | `Px` (palette, sprites drawn from text, font helpers), `Game` (run state, input map, saving), `Audio` (chiptune synth and beat clock), `Fx` (hitstop, shake, bursts, telegraphs) |
| `scripts/fight/` | The player, the enemy archetypes, the club heads and the fight manager |
| `scripts/minigames/` | The base minigame (key card, timer, penalties) and one script per club |
| `scripts/world/` | The room loader and the campus hub |
| `scripts/ui/` | HUD, menus, dialogue, name cards, result cards, pause |
| `scripts/story/` | The opening at the gate and the Corner House ending |
| `scripts/data/clubs.gd` | Every club's data: names, looks, palette, attacks and lines |
| `levels/*.txt` | Club rooms, one character per tile (24 x 12) |
| `tools/` | Script and room checks |

## Running and building

The project uses **Godot 4.7.2** (standard build) with the Compatibility renderer.

1. Install Godot 4.7.2 and its export templates.
2. Open `project.godot` in Godot, then press F5 to play.

Command line:

```
godot --path .
godot --headless --path . --export-release "Web" build/web/index.html
```

Open a screen directly, for testing: `--screen=<title|menu|intro|hub|club|ending>` and `--club=<id>`.

```
godot --path . -- --screen=club --club=impulse
```

### Checks

```
godot --headless --path . --script res://tools/check_scripts.gd
godot --headless --path . --script res://tools/check_levels.gd
```

## Pixel rules

- The game renders into a 384 x 216 viewport scaled up by whole numbers only, so every game pixel stays a sharp square block.
- Nearest-neighbour filtering everywhere, and pixel snapping on.
- One pixel size for sprites, tiles, UI, text and particles. The font is a 5 x 7 bitmap font.

## Credits

See [CREDITS.md](CREDITS.md). Every sprite, tile, sound and music loop is generated in code by the team. Ode to Joy (Beethoven) is in the public domain.

All characters are invented. The Admin is a faceless office, not a person. No real student, faculty or staff member appears in the game.

## License

Code: MIT, see [LICENSE](LICENSE).
