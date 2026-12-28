<div align="center">

<img src=".github/screenshots/logo.gif" alt="yasbelestia" width="520">

# yasbelestia

**A [Caelestia](https://github.com/caelestia-dots/shell)-style shell for Windows, built on [YASB](https://github.com/amnweb/yasb) 3.0**

A thin frame around your screen, panels that grow out of it, and colours taken from your wallpaper.

> **Windows virtual desktop fork**
> This branch uses native Windows desktops. By default, the main wallpaper sets the palette and the light or dark mode for both YASB and Windows. Turn off **Sync Windows** in **Colours & wallpaper** to control Windows separately. This branch omits tiling manager controls, Claude usage and the in-place theme updater.
>
> To run this checkout with YASB 3, set `YASB_CONFIG_HOME` to its root. Before the first launch, run `.\matugen\apply.ps1` in PowerShell with Matugen installed, or copy `themes/matugen.qml` to `themes/Wallpaper.qml` for neutral colours. The generated palette stays local.

[![YASB](https://img.shields.io/badge/YASB-3.0%20alpha-8aadf4?style=for-the-badge&logo=qt&logoColor=white)](https://github.com/amnweb/yasb)
[![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078d4?style=for-the-badge&logo=windows11&logoColor=white)](https://www.microsoft.com/windows)
[![komorebi](https://img.shields.io/badge/komorebi-tiling-a6da95?style=for-the-badge)](https://github.com/LGUG2Z/komorebi)
[![matugen](https://img.shields.io/badge/matugen-Material%20You-f5a97f?style=for-the-badge)](https://github.com/InioX/matugen)
[![License: MIT](https://img.shields.io/badge/License-MIT-eed49f?style=for-the-badge)](LICENSE)

![Desktop](.github/screenshots/desktop.png)

</div>

## ✨ Features

- 🖼️ **Frame** – four bars drawn as one frame with rounded inner corners, on the main screen or on every screen.
- 🧩 **Workspaces** – workspaces of [komorebi](https://github.com/LGUG2Z/komorebi),
  [GlazeWM](https://github.com/glzr-io/glazewm) or [LeopardWM](https://github.com/jcardama/LeopardWM) as pills; the
  active one shows its windows' icons. With komorebi, above them, a live drawing of the layout that opens a layout
  picker and start/stop/reload/pause. Without one, Windows' virtual desktops in the same pills (or nothing, in the
  guide's settings).
- 📌 **App bar** – your favourite apps, then the other open ones, one icon per app with a dot for its windows: in the
  launcher's panel or under the workspaces, as the guide's settings say; right-click one, or the active window, for
  its details.
- 🪟 **Active window** – icon and title, with a live thumbnail on hover.
- 💿 **Media widget** – optional bar pill with the active track, a spinning vinyl cover and a radial audio visualizer on hover (off by default, under Apps & taskbar in the guide's settings).
- 🔊 **Status pill** – sound and microphone, network, Bluetooth (hidden without an adapter), battery and
  notifications, each with its own panel.
- 📊 **Dashboard** – hover the top edge for an overview, media with synced lyrics ([lrclib](https://lrclib.net)),
  performance graphs with your disks' space and health, and a wallpaper gallery. Choose Auto, Light or Dark
  on the overview. Right-click the large sun or moon for the full forecast, then click Dashboard to go back.
- 🎛️ **Right edge** – notification toasts, a volume/brightness OSD, a session menu and a utilities panel with a control
  centre like Windows' quick settings (tiles and the battery), updates (Windows, winget, Scoop and the theme),
  power mode and a Pomodoro timer.
- 🔎 **Launcher** – `Alt+Space` or a click on the bottom edge's middle: apps with their icons, `/` files, `=` maths, `>` system
  commands, `?` the web, and `:` the theme's actions (colour scheme and mode), under the app bar, with favourites
  you pin and your own icons if you like; the guide's settings show the search, the app bar or both.
- 🪟 **Window switcher** – press `Alt+Q` for live previews. Type part of a window title or process name to filter the list.
- 📅 **Agenda** – the clock's calendar keeps your events, with times, repeats, reminders and colours, shows Google's or
  any calendar from its iCal link, imports and exports `.ics` files, and puts a dot on the clock before an event.
- 📝 **Notes and tasks** – hover the top edge's right end: quick notes to pin or edit in place, and tasks to tick
  off, shared with the Notes and Todo addons.
- 🌄 **Wallpapers** – a picker for pictures in your folders or a [Wallpaper Engine](https://www.wallpaperengine.io)
  playlist, drawn on the screen over the bottom bar: angled slices, a grid, a wall or a honeycomb, with favourites, a
  search, colour filters, shuffling, YASB's transitions and [Wallhaven](https://wallhaven.cc)'s pictures.
- 🎨 **Dynamic colours** – [matugen](https://github.com/InioX/matugen) turns the wallpaper into a Material You scheme
  for the bar, komorebi's window borders and, when installed, [tacky-borders](https://github.com/lukeyou05/tacky-borders).
- 🤖 **Claude usage** – your Claude plan limits on the dashboard, from Claude Code's sign-in.

## 📸 Screenshots

| Dashboard | Media |
|---|---|
| ![Dashboard](.github/screenshots/dashboard.png) | ![Media](.github/screenshots/media.png) |
| **Performance** | **Weather** |
| ![Performance](.github/screenshots/performance.png) | ![Weather](.github/screenshots/weather.png) |
| **Utilities** | **Wallpapers** |
| ![Utilities](.github/screenshots/utilities.png) | ![Wallpapers](.github/screenshots/wallpapers.png) |
| **Launcher** | **Small player** |
| ![Launcher](.github/screenshots/launcher.png) | ![Small player](.github/screenshots/player.png) |
| **Notes** | **Tasks** |
| ![Notes](.github/screenshots/notes.png) | ![Tasks](.github/screenshots/tasks.png) |
| **Welcome** | **Settings** |
| ![Welcome](.github/screenshots/welcome.gif) | ![Settings](.github/screenshots/settings.png) |

| komorebi | Tray | Sound |
|---|---|---|
| ![komorebi](.github/screenshots/komorebi.png) | ![Tray](.github/screenshots/systray.png) | ![Sound](.github/screenshots/sound.png) |
| **Network** | **Notifications** | **Clock** |
| ![Network](.github/screenshots/network.png) | ![Notifications](.github/screenshots/notifications.png) | ![Clock](.github/screenshots/clock.png) |

![Power menu](.github/screenshots/power.png)

## 📦 Requirements

- YASB 3.0 (the QML rewrite, alpha)
- Optional, a tiling window manager: komorebi with whkd, GlazeWM, or LeopardWM with its GlazeWM compatibility on
  (Settings, or `[glazewm_compat]` `enabled = true` in its config) for the workspaces; without one they're Windows'
  virtual desktops
- Fonts: [Rubik](https://fonts.google.com/specimen/Rubik) and [Material Symbols Rounded](https://fonts.google.com/icons),
  downloaded from Google's repositories and installed in Windows for your user on the first start, without
  administrator rights
- Windows' "Automatically hide the taskbar" on, as the frame takes the taskbar's place (the guide turns it on)
- matugen – `cargo install matugen` (looked up on the `PATH`, then in `~/.cargo/bin`)
- Optional: Wallpaper Engine, tacky-borders, Claude Code signed in for the Claude card, and
  [PawnIO](https://pawnio.eu) for the temperatures, clocks and voltages (see below)

## 🚀 Install

```powershell
yasbc addons install https://github.com/AshbornXS/yasbelestia
```

It replaces your config folder, which YASB first saves as a ZIP file in `~\.config\yasb-backups`, and restarts YASB.
YASB warns first, as the theme isn't in YASB's reviewed addons. The bars appear on the main screen, and the welcome
guide opens. Update it from the utilities panel, or with `yasbc addons update ashbornxs.yasbelestia`.

Or with git, after backing up `~\.config\yasb`:

```powershell
git clone https://github.com/AshbornXS/yasbelestia "$env:USERPROFILE\.config\yasb"
yasbc reload
```

## 👋 First start

A welcome guide opens on the first start. It checks what the theme needs, picks the settings, shows where things are
and offers the extras. The settings come in sections:

- **Weather & time**: the place, the units and the clock.
- **Colours & wallpaper**: automatic or fixed brightness, Windows sync, colour scheme, picture sources, picker layout and
  YASB's transition.
- **Apps & taskbar**: where the app bar shows and what it holds, what the bottom panel opens, opening the launcher on
  hover, and Windows' taskbar, shown, hiding itself or hidden while YASB runs.
- **Workspaces** controls window icons, empty workspaces and Windows virtual desktops.
- **General**: the screens the frame is on, how long notification pop-ups stay, the screen recorder and YASB's update
  check.
- **Shortcuts** covers desktops, the launcher, window switching, wallpapers, the session menu and the dashboard.

After an update it shows what changed instead. The bar menu opens the guide, its settings and the changes again.
The settings (the colour scheme included), notes, tasks and what the theme remembers are kept in YASB's data folder,
`%LOCALAPPDATA%\YASB\data`, so updates of the theme keep them.

The version is `version` in [manifest.json](manifest.json) and the notes are in [changelog.json](changelog.json): for a
new release, raise the one and add an entry to the other.

## ⌨️ Usage

| Where / key | What |
|---|---|
| Top edge, middle | Dashboard |
| Top edge, right end | Notes and tasks (click in the panel to type) |
| Right edge, middle | Volume and brightness |
| Right edge, bottom | Utilities |
| `Alt+Space`, or a click on the bottom edge's middle | Launcher (opening on hover is in the guide's settings) |
| `Alt+Q` | Search and switch between open windows |
| `Alt+1` to `Alt+9` | Switch to the numbered Windows desktop |
| `Alt+Shift+1` to `Alt+Shift+9` | Send the foreground window to that desktop |
| `Alt+H` / `Alt+L` | Previous / next desktop, wrapping at either end |
| `Alt+N` | Create a new Windows desktop |
| `Alt+Shift+U` | Session menu |
| `Alt+B` | Local pictures on the screen under the pointer |
| `Alt+W` | Wallpaper Engine projects on the screen under the pointer |
| Right-click a bar | Bar menu, with the welcome guide and what's new |

The shortcuts change in the guide's settings, under Shortcuts, where the dashboard can have one too.

Desktop numbers follow Windows Task View, including empty desktops. Only existing desktops claim number
keys. Turn off **Numbered desktops** to release both sets of number keys to other apps. The three letter
shortcuts can be changed or disabled separately. Desktop shortcuts are active while virtual desktops are enabled.

## 🪟 Window switcher

Press `Alt+Q` and release both keys. The switcher stays open with the previous window selected when available.
Use `Alt+Q` again, `Tab`, the arrow keys or the mouse wheel to move the selection. Use `Page Up` and `Page Down`
to browse pages. Press `Enter` or click a preview to switch, or press `Esc` to cancel. The switcher requests
previews for minimized windows too. If no preview is available, it shows the process name. Windows still handles `Alt+Tab`.

## 🌄 Wallpapers

Press `Alt+B` for local pictures or `Alt+W` for Wallpaper Engine projects. Press the same shortcut again to
close the picker, or the other one to switch sources. Search, favourites and shuffle stay within that source.
The shuffle timer remembers the source in which you set it.

Open **Wallpapers** in the dashboard for the combined library. To use both sources, select
**Automatic** in **Colours & wallpaper** and choose a wallpaper folder. **All** shows pictures from that
folder and its subfolders first, followed by Wallpaper Engine projects. **Local** and **Engine** filter
the library, and the star shows favourites from both sources.

In the dashboard, scroll to browse, hover to preview a GIF, click to apply a wallpaper or right-click to
toggle a favourite. **Shuffle** picks another wallpaper from the current list. **Full picker** carries the
current filter over. Applying a local picture closes the Engine wallpaper on the targeted screens. Selecting
an Engine project starts it again.

The guide's settings pick the source, the folder, the layout (slices, grid, wall or honeycomb) and the transition, both
also in the picker. Or set
`source` at the top of [FrameWallpapers.qml](widgets/FrameWallpapers/FrameWallpapers.qml):

| `source` | Shows |
|---|---|
| `auto` (default) | The selected folder plus Wallpaper Engine when available. With no folder chosen, Windows Pictures is used only if no Engine projects are found. |
| `folders` | Pictures in `folders` (your Pictures folder when empty) |
| `wallpaperengine` | The Wallpaper Engine playlist named in `playlist` (`YASB`; every wallpaper until it exists) |

Arrows or the wheel move, Enter or a click on the picked one sets it, F or a right-click makes it a favourite, F2
renames and Delete (twice) moves your own picture files to the Recycle Bin. In the dashboard's **Full picker**,
the globe searches Wallhaven (safe for work only). Use the tune button to filter by category, sorting,
ratio and minimum size. Pictures you set or save go to a `Wallhaven` subfolder in your wallpaper folder.

## 🌡️ Sensors

Windows only gives the processor's sensors to administrators. With [PawnIO](https://pawnio.eu) installed
(`winget install namazso.PawnIO`), the guide's extras, or

```powershell
& "$env:USERPROFILE\.config\yasb\widgets\FrameDashboard\sensors.ps1" -Install
```

ask for administrator rights once, download [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor)'s
library (a pinned release, checked by its SHA256), copy it and the script to `%ProgramFiles%\yasbelestia` and register
a startup task that runs the script as SYSTEM. It writes the temperature, clock, voltage and power of the CPU (Intel or
AMD), the GPU (NVIDIA, AMD or Intel) and each disk's temperature and wear to `sensors.json` there for the dashboard, every two seconds; it opens no port.
`-Uninstall` removes both. Without it the dashboard shows what YASB reads: the CPU's clock, the GPU's temperature
and power, and an NVIDIA card's clock.

## 🎨 Colours

[FrameWallpaperSync](widgets/FrameWallpaperSync/FrameWallpaperSync.qml) follows the primary screen.
It uses the original Windows picture or the active Wallpaper Engine project's preview. A video or animation
keeps the same colours until the project changes. If the project has no preview, Windows supplies the picture.

In **Theme Settings → Colours & wallpaper**, the swatches show the frame, card, control, accent and text
colours. **Auto** uses Matugen's smart mode to choose light or dark from the same image. **Light** and
**Dark** keep the selected brightness while the accent still follows the picture. Select **Auto** to resume
automatic switching. Click the overview's large sun or moon to switch to a fixed mode.

**Sync Windows** applies the resulting mode to Windows and supported apps after the palette succeeds.
Turn it off to keep Windows independent. When sync is on, the control centre's dark mode tile switches
both to a fixed mode. Select **Refresh colours** to sample the current image again.

[Matugen](matugen/apply.ps1) renders [the theme template](matugen/yasb-theme.template) to the local
`themes/Wallpaper.qml`. YASB reloads the palette when it changes. The neutral `themes/matugen.qml`
is available for the first launch.

## 🗂️ Layout

```
config.yaml   bars and which widgets they hold
layouts/      the frame, its shared popout and edge drawers, the bar menu
themes/       Wallpaper.qml (generated) and matugen.qml (neutral fallback)
widgets/      one folder per widget; Frame* are this theme's
matugen/      templates and apply.ps1
```

Each widget's options are the properties at the top of its QML file.

## 💜 Credits

- [Caelestia](https://github.com/caelestia-dots/shell), the design this follows
- [YASB](https://github.com/amnweb/yasb) by amnweb: `FrameMenu.qml` is based on its bar menu, and from its
  [addons](https://github.com/amnweb/yasb-addons), `HistoryGraph.qml` comes from hwmonitor, `PomodoroTimer.qml` from
  pomodoro, `claude-usage.ps1` from Claude Usage, `AgendaStore.qml` and `agenda.js` from Agenda, and `NotesStore.qml`
  and `TodoStore.qml` from Notes and Todo, which keep the same files, so those addons' widgets show the same notes and
  tasks
- [skwd-wall](https://github.com/liixini/skwd-wall) by liixini (MIT): the idea of the wallpaper picker's slices,
  favourites and Wallhaven search
- [Drives](https://github.com/avodahrwx/yasb-addons-drives) by avodahrwx (MIT): `drives.ps1` and the disks' warning
  levels
- [Rubik](https://github.com/googlefonts/rubik) (SIL Open Font License 1.1) and
  [Material Symbols](https://github.com/google/material-design-icons) (Apache License 2.0), both by Google
- [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor) (Mozilla Public License 2.0),
  whose library the sensors use, downloaded when they're installed

## 📄 License

Distributed under the MIT License. See [LICENSE](LICENSE) for the full text.
