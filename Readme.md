# irlclock

A lightweight **Windower 4** addon for *Final Fantasy XI* that displays a real-world clock overlay in-game.

Supports 12-hour and 24-hour formats, with optional seconds display and simple in-game commands for quick configuration.

## Features

- Real-world clock overlay.
- 12-hour format with AM/PM.
- 24-hour format.
- Toggle between 12-hour and 24-hour formats.
- Toggle seconds display on or off.
- Settings are automatically generated and saved.

## Installation

1. Download or clone this repository.
2. Place the `irlclock` folder into your Windower `addons` directory.
3. Load the addon in-game:

   ```text
   //lua load irlclock
   ```

Settings are automatically generated on first load.

## Commands

All commands use the `//irlclock` prefix.

| Command | Alias | Description |
|---|---|---|
| `//irlclock 12` | — | Switch to 12-hour format (hh:MM:SS AM/PM or hh:MM AM/PM). |
| `//irlclock 24` | — | Switch to 24-hour format (HH:MM:SS or HH:MM). |
| `//irlclock toggle` | — | Toggle between 12-hour and 24-hour formats. |
| `//irlclock seconds` | `sec` | Toggle seconds display on or off. |

## Repository Structure

```text
irlclock/
├── irlclock.lua
├── README.md
└── data/
    └── settings.xml    # Generated automatically on first load
```

## Settings

The addon automatically creates its settings file inside the `data` directory when first loaded.

Configuration changes made through in-game commands are saved automatically.

## Compatibility

- Final Fantasy XI
- Windower 4