#!/usr/bin/env bash
# Sets the game speed of the running debug build to N times normal speed, and prints the time factor.
# Usage: speed.sh [N]   N is a whole number, and 1 is normal speed. Without N, prints the time factor only.
# The time factor is 1000 at normal speed (const.DefaultTimeFactor).
set -uo pipefail
S="$(dirname "$0")"

if [ $# -eq 0 ]; then
	exec "$S/lua.py" -e 'GetTimeFactor()'
fi
case "$1" in
	'' | *[!0-9]* | 0) sed -n '3p' "$0" >&2; exit 2 ;;
esac
exec "$S/lua.py" -e "(function() SetTimeFactor($1 * const.DefaultTimeFactor) return GetTimeFactor() end)()"
