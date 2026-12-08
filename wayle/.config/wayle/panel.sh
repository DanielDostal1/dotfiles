#!/bin/sh
# Hide raw keyboard events from Wayle's lock-key OSD watcher.
# Volume/brightness services and normal Wayland keyboard input remain available.
exec bwrap --bind / / --dev-bind /dev /dev --tmpfs /dev/input -- wayle panel "$@"
