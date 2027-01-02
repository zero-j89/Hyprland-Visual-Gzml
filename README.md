
# GZML Visual Tools  - v0.9.7.1 alpha is LIVE!!! Run those update commands!
<img width="1006" height="575" alt="Screenshot_03-Jun_16-25-03_19526" src="https://github.com/user-attachments/assets/3a673a04-c439-414e-b151-52d87a3b3d02" />



https://github.com/user-attachments/assets/149fa88b-ebe8-4920-acbc-d4ce77f7a250




(New!)The Current installer gives users the options to install a bevy of preconfigured animation/theme/wallpaper-effect files or to start with a blank slate!(Minor update didnt push a minor version for this fix...wallpaperbackend logic now works across noctalia v5/v4/aww/and imagemagik without needing to change any modular lines)

GZML Visual Tools is a lightweight system tray application for Hyprland that provides quick access to visual customization features without requiring users to constantly edit configuration files.

The project was originally built for my own desktop workflow but has since grown into a modular customization toolkit focused on Hyprland's modern Lua configuration system.

Using the tray menu, users can:

- Switch animation presets
- Switch entire system themes
- Apply wallpaper effects
- Adjust blur intensity
- Adjust border sizes
- Import custom presets
- Reload Hyprland
- Manage visual settings from a single location
- MORE TO COME!!!
- Now supports hyprimate plugin and custom animations/shaders. (installer includes dependancies)

Most functionality is handled through small, readable scripts that can easily be modified or expanded by users.

The long-term goal is to provide a centralized visual management utility for Hyprland while remaining lightweight, modular, and easy to customize.

---
<img width="908" height="1440" alt="Screenshot_27-May_15-59-33_29636" src="https://github.com/user-attachments/assets/c6115390-037e-425b-ad34-d799c1082688" />


## Why GZML Visual Tools?

Many Hyprland users enjoy tweaking their desktops, but even simple changes often require:

- Editing configuration files
- Reloading Hyprland

- Remembering configuration syntax
- Searching through multiple folders

GZML Visual Tools reduces that friction by exposing commonly modified visual settings through an easy-to-access tray interface.

Instead of editing configuration files every time you want to experiment, most actions can be performed directly from the tray.

---

## Current Features

---

### 🎞 Animations

Load and switch between Hyprland animation presets directly from the tray.

- Active preset checkmark support
- One click Hyprland reload
- Lua preset support
- Easy preset expansion
- Now comes pre-loaded with a bunch of animations!

---
<img width="1114" height="1075" alt="Screenshot_25-May_23-09-05_25541" src="https://github.com/user-attachments/assets/f3ae0a1f-3346-4078-8330-712fc5343ec5" />

### 🖼 Wallpaper Effects

Apply Noctalia v5, ImageMagick, awww powered wallpaper effects directly from the tray!

Current effects include:

- Black & White
- Charcoal
- Edge Detect
- Emboss
- Frame Raised
- Frame Sunk
- Negate
- Oil Paint
- Posterize
- Polaroid
- Sepia Tone
- Sharpen
- Solarize
- Vignette
- Vignette Black
- Zoomed

Wallpaper effects are self-contained scripts and can easily be modified, replaced, or expanded by users.

---

# Wallpaper Handler Support

Wallpaper effects now are compatiable across Noctalia v5,imagemagik, and aww!

---
<img width="1174" height="990" alt="Screenshot_25-May_23-09-16_31430" src="https://github.com/user-attachments/assets/4e2cd2aa-bdf1-4a3a-8a9d-063aff630b16" />

### 🌫 Blur Controls

Control Hyprland blur levels directly from the tray.

Available levels:

```text
Off
Level 1 - Level 10
```

---
<img width="853" height="741" alt="Screenshot_25-May_23-03-56_24873" src="https://github.com/user-attachments/assets/4c6ad1eb-b7a6-4a47-b265-d58b7e7c0bf4" />
### 🔲 Border Controls

Adjust Hyprland border size without manually editing configuration files.

```text
0px - 10px
```

---

### 📦 Preset Injector

Import custom presets directly from the tray.

Supports:

- Animations
- Wallpaper Effects
- Themes
- Tools

---

## Requirements

### Required

- Python 3
- python-gobject
- GTK3
- AppIndicator3
- Hyprland
- ImageMagick
- wallust
- jq

### Optional

- Noctalia Shell
- AWWW
- GZML Shell

---

# Hyprland Lua Setup

GZML Visual Tools was designed around the newer Hyprland Lua configuration system.

To enable Blur and Animation Controls, add the following line/s at the end of each corresponding configuration file.
Example:

```lua

local home = os.getenv("HOME")
local gzml = home .. "/.config/gzml-visual-tools/hypr/"
dofile(gzml .. "theme.lua")
dofile(gzml .. "animations.lua")
dofile(gzml .. "blur.lua")
dofile(gzml .. "borders.lua")


Place each or all at the end of the above file/s


---

# Startup

Example using the Hyprland Lua startup system:

run("gzml-visual-tools")


different example (older logic)



hl.on("hyprland.start", function()
   hl.exec_cmd("pgrep -f gzml-visual-tools >/dev/null || gzml-visual-tools")
   or
   hl.exec_cmd("gzml-visual-tools")
end)
```




---

# Project Philosophy

GZML Visual Tools is intentionally simple.

Rather than requiring large desktop frameworks or complicated configuration systems, most functionality is exposed through small standalone scripts that can be modified and extended by the user.

The goal is:

- Flexibility
- Readability
- Simplicity
- Ease of customization

---

# About The Author

My name is J (zer0-j89).

I am primarily a mycologist and technology enthusiast who began my Linux journey Arch Linux right out the gate snd fell in love ever since.

GZML Visual Tools started as a personal learning project to explore:

- Python
- GTK
- .Lua
- Linux desktop customization

while creating something useful for both myself and the wider Hyprland community.
This project remains a work in progress and will continue evolving as I learn.

---

# Current Status

```text
GZML Visual Tools
Version: 0.9.7.1 alpha
Author: zer0-j89
Status: Work In Progress
```

---

# Roadmap

## Planned

- Automatic dependency detection -- added
- Theme management -- added
- Additional wallpaper effects -- added
- Additional visual controls -- added
- Improved tray interactions --added + w.i.p.
- Better support for non-Noctalia environments -added

---
<img width="2560" height="1440" alt="Screenshot_03-Jun_16-23-24_26613" src="https://github.com/user-attachments/assets/36da0435-9792-4761-bf26-78bcbee7d4f3" />

<img width="2560" height="1440" alt="Screenshot_25-May_23-03-38_20800" src="https://github.com/user-attachments/assets/dc4f5f03-4b90-47e5-ad10-8c7a0ce2d9f0" />


## Quick Install

```bash
git clone https://github.com/zero-j89/Hyprland-Visual-Gzml.git
cd Hyprland-Visual-Gzml
chmod +x installer/install.sh
./installer/install.sh
```
To update type:
```
gzml-visual-tools-update 
```
Directly in your terminal if your version doesn't match the repo header version. 

***Note if installed prior to beta v0.5.5 you will need to run the original repo clone line above before the updater will work. 


# License

This project is licensed under the MIT License.

You are free to use, copy, modify, merge, publish, distribute, sublicense, and sell copies of this software, provided that the original copyright notice and permission notice are included in all copies or substantial portions of the software.

The MIT License applies to original code and materials created for this project. Third-party assets, resources, and dependencies remain subject to their respective licenses and copyright terms.

See the [LICENSE](LICENSE) file for the full license text.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)






> ⚠️ Early Release Notice
>
> GZML Visual Tools is currently in active development.
> Expect bugs, rough edges, and occasional breaking changes between versions.

12/29/26 - Added Better logic for blur instead of a temporary write. Added full system theme files. Updated installer logic. 
Fixed logic in a few areas.
5/26/26 - Fixed animations path in gzml-tray.py had accidently left testing logic to my personal system.

5/29/26 - v0.35 now live! fixed a bunch of logic + added notifications to the users terminal as checks. - Added several new animations including QuantumDrift and PopSlideNstall

6/3/26 - Beta is now live!! New features and logic changes + more animations!
