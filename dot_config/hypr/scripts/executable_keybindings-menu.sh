#!/bin/bash
# Searchable keybindings list. The nevo.menu clone predates the menu's
# "keybindings" mode, so use the select-mode fallback from omarchy-menu-keybindings.
records=$(omarchy-menu-keybindings --records)
selection=$(cut -f1 <<<"$records" |
  omarchy-menu-select "$(omarchy-i18n keybindings.title 2>/dev/null || echo Keybindings)" -- --width 800 --height 500)

[[ -n $selection ]] || exit 0
record=$(awk -F '\t' -v selection="$selection" '$1 == selection { print; exit }' <<<"$records")
omarchy-menu-keybindings --dispatch "$(cut -f2 <<<"$record")" "$(cut -f3- <<<"$record")"
