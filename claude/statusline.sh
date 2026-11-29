#!/usr/bin/env bash
# Claude Code statusline: prints nothing. It only hands the payload Claude Code
# gives it to the hooks below, since only the status line command gets it.
# Herdr's pane bar shows the model, effort, context and account instead.
set -euo pipefail

input="$(cat)"

# Also hand the payload to Orca's hook, which reports usage limits to the Orca
# app. It no-ops outside Orca terminals; backgrounded so its curl never delays this line.
orca_hook="$HOME/.orca/agent-hooks/claude-statusline.sh"
if [ -x "$orca_hook" ]; then
  printf '%s' "$input" | /bin/sh "$orca_hook" >/dev/null 2>&1 &
fi

# And to Herdr's shepherdr-pane bar (model, effort, context and account per pane).
herdr_hook="$HOME/.config/herdr-app/mods/shepherdr-pane/claude-statusline.sh"
if [ -x "$herdr_hook" ]; then
  printf '%s' "$input" | /bin/sh "$herdr_hook" >/dev/null 2>&1 &
fi
