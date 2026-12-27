# Wayle

Restore with `stow --target="$HOME" wayle` from the dotfiles root.
Hyprland starts `sh ~/.config/wayle/panel.sh start`; Wayle owns desktop notifications.

- `config.toml`: fixed grayscale palette, compact bar, fonts, and notification styling.
- `runtime.toml`: GUI/CLI settings, which override `config.toml`.
- `styles/index.scss`: custom styling.

The theme is deliberately flat: near-black surfaces, white/gray text and icons,
11px JetBrains Mono bar labels, and an underline for the active workspace.
Menus retain a larger text scale. Custom CSS only adjusts the bar's text/icon
colors and precise label sizes; the rest uses native Wayle settings.

The theme provider is `wayle`. Wallpaper rendering and cycling are disabled in
Wayle; Hyprpaper displays the static backgrounds configured in
`~/.config/hypr/hyprpaper.conf`. Neither `awww` nor `matugen` is required.

The settings GUI is available with `wayle panel settings`. GUI edits take
precedence over the hand-written theme via `runtime.toml`.

## OpenCode sessions

Wayle runs `~/dev/wayle-opencode/opencode.py` directly. On a new machine,
restore the standalone `wayle-opencode` project at that path before starting
Wayle, then run `wayle icons sync` to fetch the Lucide bot icon.

The robot icon before the keyboard layout counts running top-level OpenCode
sessions. Click for titles, working directories and time since each session
last became busy. Expand the subagent count under a parent to see its running
workers and their timers. Idle parents stay visible while their workers run.
Sessions are sorted by project folder name, newest first
within each project. Press Escape or click outside on that display to close.

`opencode.py` reads the local `session_v2` table read-only every two
seconds. `?` means the database is unavailable. The popup refreshes every second.
One watcher keeps the popup ready for all displays. Clicks toggle it via
`gdbus` on the session bus (`local.wayle.OpenCode`).
The popup reads the configured Wayle palette, fonts, text scale and rounding
at startup and when `config.toml` or `runtime.toml` changes.
It uses Python 3.11+, PyGObject (`python-gobject`), GTK 4.16+, `gtk4-layer-shell` and
Hyprland's `hyprctl`. No web server is required.

## Notification and OSD display

`panel.sh` requires `bubblewrap` and hides `/dev/input` from Wayle so its raw
lock-key watcher cannot show Caps Lock popups for the key remapped to Escape.
This disables Caps/Num/Scroll Lock popups while retaining volume and brightness
OSDs and normal Wayland keyboard input. To restart with this workaround, use
`sh ~/.config/wayle/panel.sh restart` instead of `wayle panel restart`.

Hyprland starts `prefer-external.py` to set `modules.notifications.popup-monitor`
and `osd.monitor` through Wayle's CLI. It prefers a connected external output,
falling back to the laptop when undocked. With several external outputs it uses
the lowest Hyprland monitor ID. Disabled and mirrored outputs are excluded.
It listens to Hyprland's monitor events, debounces hotplug changes, and only
writes settings when necessary. There is no continuous polling or extra package
dependency. The selected connector is stored in `runtime.toml` and recalculated
on login and hotplug.

The generated schemas and secret `.*.env` files are Git-ignored.
