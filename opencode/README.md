# OpenCode

This Stow package manages:

- `~/.config/opencode/cli.json`: terminal appearance, keybindings, notifications,
  and the local completion-notification plugin registration.
- `~/.config/opencode/opencode.jsonc`: global MCP and command settings.

The completion-notification plugin lives in the separate
`opencode-notifications` Stow package. Restore both from the dotfiles root:

```sh
stow --target="$HOME" opencode opencode-notifications
```

Back up and move aside any existing regular `cli.json` and `opencode.jsonc`
files before Stowing on another machine. On this machine, both files are
symlinks, so editing them through `~/.config/opencode` edits the dotfiles copy.

Service registration, generated dependency files, and `node_modules` stay local.
OpenCode's session history and authentication data are not included in this
configuration backup; sign in again when restoring on a new machine.

The Blender MCP command currently uses `/home/daniel/.local/bin/uvx`; update it
if restoring under another home directory. The disabled Pencil MCP entry uses
a temporary AppImage mount path and needs a current path before enabling it.

Restart the OpenCode TUI after restoring if it has not picked up the settings
or local plugin.
