# Drakkenheim — City of the Fallen Star

A dark fantasy Omarchy theme inspired by *Dungeons of Drakkenheim*, featuring a 4K wallpaper, a silent six-second animated intro that settles seamlessly into the still, violet-to-magenta borders, and deep midnight indigo surfaces. Tested on Omarchy 4.6.1.

![Drakkenheim animated intro preview](.github/preview.gif)

![Drakkenheim 4K wallpaper preview](.github/preview.jpg)

> Full-resolution files: [4K Wallpaper (PNG)](backgrounds/1-city-of-the-fallen-star.png) · [4K Animated Intro (MP4)](backgrounds/intros/1-city-of-the-fallen-star.mp4)

## Install

### Option 1 — Standard Omarchy Theme

Install directly through Omarchy's built-in theme installer:

```bash
omarchy theme install https://github.com/MalachiDraven/omarchy-drakkenheim-theme
```

Or paste `https://github.com/MalachiDraven/omarchy-drakkenheim-theme` into **Appearance → Theme → Install** in the Omarchy menu.

Includes the 4K wallpaper, 6-second animated intro, complete colour palette, and violet-to-magenta gradient borders using Omarchy's standard templates.

### Option 2 — Enhanced Install (Full Special Effects)

For security, Omarchy's Git theme installer ignores custom `.lua` files from remote repositories. To enable the focused violet window glow, dark inactive shadows, and animated focus transitions, run the local installer after reviewing [install.sh](install.sh) and [.effects/hyprland.lua](.effects/hyprland.lua):

```bash
git clone https://github.com/MalachiDraven/omarchy-drakkenheim-theme.git /tmp/omarchy-drakkenheim-theme
bash /tmp/omarchy-drakkenheim-theme/install.sh --full
rm -rf /tmp/omarchy-drakkenheim-theme
```

- Installs a local theme copy (backing up any existing copy to `~/.local/state/omarchy/drakkenheim-backups/`).
- Switching themes in Omarchy's normal theme picker automatically loads and unloads the custom effects.
- No continuous background border rotation, extra daemons, or global config edits.
- To switch back to standard effects, re-run with `--standard` or reinstall with `omarchy theme install`.

## Standard vs. Enhanced

| Feature | Standard | Enhanced |
|---|:---:|:---:|
| 4K still wallpaper | ✓ | ✓ |
| 6-second animated intro | ✓ | ✓ |
| Complete shell, launcher & terminal palette | ✓ | ✓ |
| Violet-to-magenta 45° gradient borders | ✓ | ✓ |
| Animated focus border transition | | ✓ |
| Soft violet glow on focused windows | | ✓ |
| Deep shadows on inactive windows | | ✓ |
| Automatic switching via Omarchy theme picker | ✓ | ✓ |

## Palette

| Role | Hex |
|---|---|
| Background | `#0F0B21` |
| Panels | `#261940` |
| Foreground | `#F4E2FB` |
| Accent | `#E846F8` |
| Active border | `#9A54F7` → `#E846F8` |
| Focused window glow | `#922DEF` *(Enhanced)* |

## More Themes in This Collection

- [Drakkenheim](https://github.com/MalachiDraven/omarchy-drakkenheim-theme) — Violet & magenta dark fantasy
- [Deadfall](https://github.com/MalachiDraven/omarchy-deadfall-theme) — Necromantic emerald & blackened steel
- [Icecrown](https://github.com/MalachiDraven/omarchy-icecrown-theme) — Frost blue & saronite black
- [Alliance](https://github.com/MalachiDraven/omarchy-alliance-theme) — Royal blue & sunrise gold
- [Horde](https://github.com/MalachiDraven/omarchy-horde-theme) — Crimson & ember orange
- [Arcane](https://github.com/MalachiDraven/omarchy-arcane-theme) — Obsidian & arcane cyan (two wallpapers)

---

*Unofficial fan artwork inspired by Dungeons of Drakkenheim. Contains brief lightning flashes in the intro; Omarchy's intro and animation preferences apply.*
