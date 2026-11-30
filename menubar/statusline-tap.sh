#!/bin/sh
# Claude Code pipes its status line JSON (which includes rate_limits) into the
# status line command. This keeps a copy for AutowakeBar, then passes the JSON
# on to your real status line command, if you give it one as arguments.
#
#   "statusLine": { "type": "command",
#                   "command": "~/.claude-autowake/bin/statusline-tap.sh ~/your-statusline.sh" }
dir="$HOME/.claude-autowake"
mkdir -p "$dir"
input=$(cat)
printf '%s' "$input" > "$dir/statusline.json.tmp" && mv "$dir/statusline.json.tmp" "$dir/statusline.json"
[ "$#" -gt 0 ] && printf '%s' "$input" | "$@"
exit 0
