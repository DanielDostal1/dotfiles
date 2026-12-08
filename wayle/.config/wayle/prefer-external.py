#!/usr/bin/env python3
"""Route Wayle notifications and OSD to an external display on hotplug."""

import fcntl
import json
import os
from pathlib import Path
import select
import socket
import subprocess
import sys
import time


def choose_monitor(monitors):
    active = [m for m in monitors if not m.get("disabled", False)
              and m.get("mirrorOf", "none") == "none"]
    external = [m for m in active if not m["name"].startswith(("eDP-", "LVDS-", "DSI-"))]
    candidates = external or active
    return min(candidates, key=lambda m: m["id"])["name"] if candidates else None


def update_monitor():
    monitors = json.loads(subprocess.check_output(["hyprctl", "-j", "monitors"], timeout=5))
    monitor = choose_monitor(monitors)
    if monitor is None:
        return
    for key in ("modules.notifications.popup-monitor", "osd.monitor"):
        current = subprocess.check_output(["wayle", "config", "get", key], text=True, timeout=5).strip()
        if current != monitor:
            subprocess.run(["wayle", "config", "set", key, monitor], check=True, timeout=5)
            print(f"{key}: {monitor}", flush=True)


def main():
    runtime = Path(os.environ["XDG_RUNTIME_DIR"]) / "hypr" / os.environ["HYPRLAND_INSTANCE_SIGNATURE"]
    with (runtime / "wayle-prefer-external.lock").open("w") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            return
        with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as events:
            events.connect(str(runtime / ".socket2.sock"))
            pending = time.monotonic()
            buffer = b""
            while True:
                timeout = None if pending is None else max(0, pending - time.monotonic())
                readable, _, _ = select.select([events], [], [], timeout)
                if readable:
                    chunk = events.recv(65536)
                    if not chunk:
                        return
                    buffer += chunk
                    while b"\n" in buffer:
                        line, buffer = buffer.split(b"\n", 1)
                        if line.split(b">>", 1)[0].startswith((b"monitoradded", b"monitorremoved")):
                            pending = time.monotonic() + 0.3
                if pending is not None and time.monotonic() >= pending:
                    try:
                        update_monitor()
                        pending = None
                    except (OSError, ValueError, subprocess.SubprocessError) as error:
                        print(f"Monitor update failed; retrying: {error}", file=sys.stderr, flush=True)
                        pending = time.monotonic() + 2


if __name__ == "__main__":
    main()
