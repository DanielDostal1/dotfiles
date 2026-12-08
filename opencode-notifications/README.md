# OpenCode completion notifications

This OpenCode V2 CLI plugin sends desktop notifications directly with `notify-send`
(Arch package: `libnotify`). Completion alerts work regardless of Kitty/tmux focus,
including hidden tmux windows. It also handles interruptions, errors, permission
requests, and questions. Child/subagent notifications are excluded.

The plugin replaces `opencode.notifications` to avoid duplicate alerts. No extra
daemon or polling is used; `notify-send` runs briefly for each notification.
OpenCode's configured attention sounds are still respected. Desktop popups are
controlled by this plugin and HyprPanel's Do Not Disturb setting; remove the local
plugin entry to disable them.

Restore with `stow --target="$HOME" opencode-notifications` from the dotfiles root.
In `~/.config/opencode/cli.json`, include these entries in `plugins`:

```json
["-opencode.notifications", "./focused-notifications"]
```

The historical `focused-notifications` directory name is retained for existing
Stow links. Restart the TUI if a config/plugin edit does not reload automatically.
