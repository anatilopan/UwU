#!/usr/bin/env python3
"""After-login splash for niri, the step between SDDM and the desktop.

Same picture as the login and lock screens (~/.cache/hyprlock/lock.png), with the
clock and date, and a pink line filling up where the password box was. It covers
every monitor while niri starts waybar, the wallpaper etc., then fades out.

Started first from niri's spawn-at-startup. Linked to ~/.local/bin/session-splash.
Needs only what waybar already uses: GTK 3, gtk-layer-shell, python-gobject.
"""
import os
import time
import warnings

import gi

gi.require_version("Gtk", "3.0")
gi.require_version("Gdk", "3.0")
gi.require_version("GdkPixbuf", "2.0")
gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gdk, GdkPixbuf, GLib, Gtk, GtkLayerShell  # noqa: E402

SHOW = 1.6   # seconds fully visible
FADE = 0.4   # seconds to fade out
IMAGE = os.path.expanduser("~/.cache/hyprlock/lock.png")

# Sakura Noir (theme/palette.json): base, surface2, text, pink. Sizes as in hyprlock.conf
CSS = b"""
window { background-color: #16131F; }
label { color: #F0D9E4; font-family: "JetBrainsMono Nerd Font"; }
#clock { font-size: 96px; font-weight: bold; }
#date  { font-size: 20px; }
progressbar trough   { min-height: 2px; min-width: 300px; background: #4A3F4B; border: none; border-radius: 0; }
progressbar progress { min-height: 2px; background: #E8A6C8; border: none; border-radius: 0; }
"""

warnings.filterwarnings("ignore", category=DeprecationWarning)  # Gtk.Window.set_opacity, fine on GTK 3

start = time.monotonic()


def place(fixed, widget, cx, cy):
    """Put widget with its center at cx, cy (hyprlock-style offsets from the middle)."""
    widget.show()
    _, nat_w = widget.get_preferred_width()
    _, nat_h = widget.get_preferred_height()
    fixed.put(widget, int(cx - nat_w / 2), int(cy - nat_h / 2))


def build(monitor):
    geo = monitor.get_geometry()
    w, h = geo.width, geo.height
    cx, cy = w / 2, h / 2

    win = Gtk.Window()
    GtkLayerShell.init_for_window(win)
    GtkLayerShell.set_monitor(win, monitor)
    GtkLayerShell.set_layer(win, GtkLayerShell.Layer.OVERLAY)
    GtkLayerShell.set_namespace(win, "session-splash")
    GtkLayerShell.set_exclusive_zone(win, -1)  # also cover the bar
    GtkLayerShell.set_keyboard_mode(win, GtkLayerShell.KeyboardMode.NONE)
    for edge in (GtkLayerShell.Edge.TOP, GtkLayerShell.Edge.BOTTOM,
                 GtkLayerShell.Edge.LEFT, GtkLayerShell.Edge.RIGHT):
        GtkLayerShell.set_anchor(win, edge, True)

    fixed = Gtk.Fixed()
    win.add(fixed)

    # background: the lock image, scaled to cover the monitor
    try:
        pix = GdkPixbuf.Pixbuf.new_from_file(IMAGE)
        scale = max(w / pix.get_width(), h / pix.get_height())
        sw, sh = int(pix.get_width() * scale), int(pix.get_height() * scale)
        img = Gtk.Image.new_from_pixbuf(pix.scale_simple(sw, sh, GdkPixbuf.InterpType.BILINEAR))
        img.show()
        fixed.put(img, (w - sw) // 2, (h - sh) // 2)
    except GLib.Error:
        pass  # no lock image yet: plain base color

    now = time.localtime()
    place(fixed, Gtk.Label(label=time.strftime("%H:%M", now), name="clock"), cx, cy - 100)
    place(fixed, Gtk.Label(label=time.strftime("%A, %d %B", now), name="date"), cx, cy - 10)
    bar = Gtk.ProgressBar()
    place(fixed, bar, cx, cy + 100)

    win.show_all()
    return win, bar


def tick(items):
    t = time.monotonic() - start
    for win, bar in items:
        bar.set_fraction(min(1.0, t / SHOW))
        win.set_opacity(1.0 if t < SHOW else max(0.0, 1 - (t - SHOW) / FADE))
    if t >= SHOW + FADE:
        Gtk.main_quit()
        return False
    return True


def main():
    provider = Gtk.CssProvider()
    provider.load_from_data(CSS)
    Gtk.StyleContext.add_provider_for_screen(
        Gdk.Screen.get_default(), provider, Gtk.STYLE_PROVIDER_PRIORITY_USER)

    display = Gdk.Display.get_default()
    items = [build(display.get_monitor(i)) for i in range(display.get_n_monitors())]
    GLib.timeout_add(16, tick, items)
    Gtk.main()


if __name__ == "__main__":
    main()
