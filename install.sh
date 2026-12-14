#!/usr/bin/env bash
# Run from a reviewed local copy. The standard Git installer never runs this.
set -euo pipefail
case ${1:-} in
  --full|--standard) mode=$1 ;;
  *) echo "Usage: bash install.sh --standard | --full" >&2; exit 2 ;;
esac
command -v omarchy-theme-set >/dev/null || { echo "Omarchy is required." >&2; exit 1; }
src=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
parent="$HOME/.config/omarchy/themes"
target="$parent/drakkenheim"
mkdir -p "$parent"
work=$(mktemp -d "$HOME/.config/omarchy/drakkenheim-install.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
stage="$work/drakkenheim"
mkdir -p "$stage/backgrounds/intros"
for file in colors.toml backgrounds/1-city-of-the-fallen-star.png backgrounds/intros/1-city-of-the-fallen-star.mp4; do
  install -m644 "$src/$file" "$stage/$file"
done
if [[ "$mode" == --full ]]; then
  install -m644 "$src/.effects/hyprland.lua" "$stage/hyprland.lua"
fi
backup=
if [[ -e "$target" || -L "$target" ]]; then
  root="$HOME/.local/state/omarchy/drakkenheim-backups"
  mkdir -p "$root"
  backup=$(mktemp -d "$root/$(date +%Y%m%d-%H%M%S).XXXXXXXX")
  mv -- "$target" "$backup/drakkenheim"
  echo "Previous copy saved in $backup/drakkenheim"
fi
if ! mv -T -- "$stage" "$target"; then
  if [[ -n "$backup" ]]; then mv -T -- "$backup/drakkenheim" "$target"; fi
  exit 1
fi
omarchy-theme-set drakkenheim
