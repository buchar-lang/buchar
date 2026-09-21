# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Opt-in, live console progress for harness work."""

import math
import shutil
import sys
import threading
import time
from typing import TextIO


def _duration(seconds: float | None, *, round_up: bool = False) -> str:
    if seconds is None:
        return "--:--:--"
    whole = max(0, math.ceil(seconds) if round_up else int(seconds))
    hours, remainder = divmod(whole, 3600)
    minutes, secs = divmod(remainder, 60)
    return f"{hours:02d}:{minutes:02d}:{secs:02d}"


class ProgressDisplay:
    """Render one refreshable line for a known collection of tasks."""

    def __init__(self, total: int, *, stream: TextIO | None = None,
                 refresh_interval: float = 0.2,
                 terminal_width: int | None = None) -> None:
        self.total = total
        self.stream = stream if stream is not None else sys.stdout
        self.refresh_interval = refresh_interval
        self.terminal_width = terminal_width
        self.completed = 0
        self._active: dict[object, str] = {}
        self._started = 0.0
        self._last_width = 0
        self._lock = threading.Lock()
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None

    def __enter__(self) -> "ProgressDisplay":
        self._started = time.perf_counter()
        with self._lock:
            self._render_locked()
        if self.refresh_interval > 0:
            self._thread = threading.Thread(target=self._refresh_loop,
                                            daemon=True)
            self._thread.start()
        return self

    def __exit__(self, exc_type, exc_value, traceback) -> None:
        del exc_type, exc_value, traceback
        self._stop.set()
        if self._thread is not None:
            self._thread.join()
        with self._lock:
            self._render_locked()
            self.stream.write("\n")
            self.stream.flush()

    def start(self, key: object, label: str) -> None:
        with self._lock:
            self._active[key] = label
            self._render_locked()

    def finish(self, key: object) -> None:
        with self._lock:
            if key in self._active:
                self._active.pop(key)
                self.completed += 1
            self._render_locked()

    def abandon(self, key: object) -> None:
        with self._lock:
            self._active.pop(key, None)
            self._render_locked()

    def write(self, message: str = "") -> None:
        """Print stable output without leaving it on the refreshable line."""
        with self._lock:
            self._clear_locked()
            self.stream.write(f"{message}\n")
            self._render_locked()
            self.stream.flush()

    def refresh(self) -> None:
        with self._lock:
            self._render_locked()

    def _refresh_loop(self) -> None:
        while not self._stop.wait(self.refresh_interval):
            self.refresh()

    def _line(self, now: float) -> str:
        elapsed = now - self._started
        fraction = self.completed / self.total if self.total else 1.0
        percent = int(fraction * 100)
        bar_width = 24
        filled = min(bar_width, int(fraction * bar_width))
        bar = "#" * filled + "-" * (bar_width - filled)
        if self._active:
            newest = next(reversed(self._active))
            current = self._active[newest]
        elif self.completed >= self.total:
            current = "complete"
        else:
            current = "waiting"
        remaining = None
        if self.completed:
            remaining = (elapsed / self.completed) * (self.total - self.completed)

        count_width = max(1, len(str(self.total)))
        fixed = (f"[{bar}] {self.completed:{count_width}d}/"
                 f"{self.total:{count_width}d} {percent:3d}% | "
                 f"elapsed {_duration(elapsed)} | "
                 f"remaining {_duration(remaining, round_up=True)} | "
                 f"active {len(self._active):{count_width}d} | {{}}")
        width = self.terminal_width
        if width is None:
            width = shutil.get_terminal_size((120, 20)).columns
        available = max(8, width - len(fixed.format("")))
        if len(current) > available:
            current = current[:max(1, available - 3)] + "..."
        return fixed.format(current)

    def _clear_locked(self) -> None:
        if self._last_width:
            self.stream.write("\r" + " " * self._last_width + "\r")

    def _render_locked(self) -> None:
        line = self._line(time.perf_counter())
        self.stream.write("\r" + line)
        if len(line) < self._last_width:
            self.stream.write(" " * (self._last_width - len(line)))
        self.stream.flush()
        self._last_width = len(line)
