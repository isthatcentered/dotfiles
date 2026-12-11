#!/bin/sh
# Alt+Ctrl+Space: start a Hex annotation with the pen already on, or stop the one recording.
hex="$HOME/.local/bin/hex"

if [ "$("$hex" annotate status --json | jq -r .state)" = idle ]; then
  exec "$hex" annotate draw
else
  exec "$hex" annotate stop
fi
