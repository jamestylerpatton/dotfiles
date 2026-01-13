#!/usr/bin/env python3
import json

# Colors
icon_color = "#8FCB9B"  # pastel green
line_color = "#cdd6f4"  # default line color

# Pango markup: line + Spotify logo icon with spaces
text = f"\u00A0<span foreground='{icon_color}'></span>\u00A0"

print(json.dumps({
    "text": text,
    "markup": "pango"
}))
