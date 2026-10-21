#!/usr/bin/env bash
# Usage: walmode.sh [get|toggle]
# Switches the wallust palette dark <-> light, dark16 <-> light16 or softdark <-> softlight and re-applies the current wallpaper.
cfg="$HOME/.config/wallust/wallust.toml"
bg="$HOME/.config/quickshell/bg"

current() {
  if grep -qE '^palette *= *"(soft)?light(16)?"' "$cfg"; then echo light; else echo dark; fi
}

case "${1:-get}" in
get)
  current
  ;;
toggle)
  sed -i -E \
    -e 's/^(palette *= *")light16"/\1dark16"/;t' \
    -e 's/^(palette *= *")dark16"/\1light16"/;t' \
    -e 's/^(palette *= *")light"/\1dark"/;t' \
    -e 's/^(palette *= *")dark"/\1light"/;t' \
    -e 's/^(palette *= *")softlight"/\1softdark"/;t' \
    -e 's/^(palette *= *")softdark"/\1softlight"/' "$cfg"
  [ -s "$bg" ] && wallust run "$bg"
  current
  ;;
*)
  echo "usage: $0 [get|toggle]" >&2
  exit 1
  ;;
esac
