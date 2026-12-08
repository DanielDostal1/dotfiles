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
