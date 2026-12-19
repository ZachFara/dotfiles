#!/bin/sh
# Cmd+V: image on the clipboard -> send Ctrl+V (Claude Code's image paste); otherwise kitty's normal text paste.
K=/Applications/kitty.app/Contents/MacOS/kitten
# list pasteboard types only: 'clipboard info' converts the image to every format and takes ~1s
if osascript -l JavaScript -e 'ObjC.import("AppKit"); $.NSPasteboard.generalPasteboard.types.js.map(t=>t.js).join(" ")' 2>/dev/null | grep -qE 'public\.(png|tiff|jpeg)'; then
  exec "$K" @ send-key ctrl+v
else
  exec "$K" @ action paste_from_clipboard
fi
