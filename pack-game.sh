#!/usr/bin/env bash
# Pack your own copy of a game into the js-dos bundle its page loads.
#
#   ./pack-game.sh <game> <folder-or-zip> [program]
#   ./pack-game.sh jazz-jackrabbit ~/games/jazz
#   ./pack-game.sh descent-2 ~/games/descent2.zip DESCENT2.EXE
#
# <game> is a directory here. The result is <game>/game/<name>.jsdos.
# Nothing is downloaded: the game files come from you. Needs zip (and unzip,
# when you give a zip).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# directory | bundle name | program to start (patterns, best first) | max: run the CPU flat out
# No pattern: the game's only program is used, or you're asked to name it.
GAMES='
busytown|busytown|busytown*.exe|
carmageddon|carmageddon|carma*.exe|max
catz|catz|catz*.exe|
descent|descent|descent*.exe|max
descent-2|descent2||max
destruction-derby-2|dd2||
epic-pinball|epicpin|pinball*.exe epic*.exe|max
gizmos-gadgets|gizmos|gizmo*.exe ssg*.exe gadget*.exe|max
hover|hover|hover*.exe|max
incredible-machine|tim|tim*.exe|
interstate-76|i76|i76*.exe|max
jagged-alliance|jagged||
jazz-jackrabbit|jazz|jazz*.exe holiday*.exe|max
jazz-jackrabbit-original|jazz94|jazz*.exe|max
mario-teaches-typing|typing|typing*.exe|
max-mechanized-assault|max||max
mechwarrior|mechwarrior|mech*.exe|max
midnight-rescue|midnight||
nam|nam|nam*.exe|max
oddworld-abes-oddysee|oddworld||max
one-must-fall-2097|omf2097||max
operation-neptune|neptune|neptune.exe neptune.com|max
pod|pod|pod*.exe|max
redneck-rampage|redneck||max
redneck-rampage-rides-again|redneck2||max
shadow-warrior|sw|sw*.exe|max
storybook-weaver|storybook|storybook*.exe|
stunt-driver|stunt||max
syndicate-plus|syndicate||
treasure-mathstorm|mathstorm||
virtual-pool|vpool||
weird-dreams|weird|weird*.exe|
whiplash|whiplash||max
'

die() { echo "pack-game: $*" >&2; exit 1; }
[ $# -ge 2 ] && [ $# -le 3 ] || { sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}" >&2; exit 2; }
game="${1%/}"; src="$2"; program="${3:-}"

row=$(awk -F'|' -v g="$game" 'NF > 1 && $1 == g' <<<"$GAMES")
[ -n "$row" ] || die "no game called '$game' here. One of:$(awk -F'|' 'NF>1 {printf " %s", $1}' <<<"$GAMES")"
IFS='|' read -r _ name patterns speed <<<"$row"
command -v zip >/dev/null || die "zip is needed (apt install zip)"

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
if [ -d "$src" ]; then
  src="$(cd "$src" && pwd)"
elif [ -f "$src" ]; then
  command -v unzip >/dev/null || die "unzip is needed to open $src (or give the unpacked folder)"
  unzip -q "$src" -d "$tmp/src" || die "$src could not be unpacked as a zip"
  src="$tmp/src"
else
  die "$src: no such folder or zip"
fi

# The shallowest file that matches, as a path under $src.
pick() { (cd "$src" && find . -type f -iname "$1" | awk -F/ '{print NF "\t" $0}' | sort -n | head -n 1 | cut -f 2-); }
exe=""
if [ -n "$program" ]; then
  exe=$(pick "$program"); [ -n "$exe" ] || die "$program isn't in $2"
else
  set -f; for p in $patterns; do [ -n "$exe" ] || exe=$(pick "$p"); done; set +f
  if [ -z "$exe" ]; then
    all=$(cd "$src" && find . -type f \( -iname '*.exe' -o -iname '*.com' \) | sort)
    [ -n "$all" ] || die "no .exe or .com in $2: is it the installed game?"
    [ "$(wc -l <<<"$all")" -eq 1 ] || die "which program starts the game? Give one as the last argument:
$all"
    exe="$all"
  fi
fi

mkdir "$tmp/conf" "$tmp/conf/.jsdos"
{
  [ -z "$speed" ] || printf '[cpu]\ncycles=max\n'
  printf '[autoexec]\n@echo off\nmount c .\nc:\ncls\n%s\n' "$(basename "$exe")"
} > "$tmp/conf/.jsdos/dosbox.conf"

# The program's own folder becomes the root of drive C.
(cd "$src/$(dirname "$exe")" && zip -q -r "$tmp/out.zip" . -x '.jsdos/*' '*.git*')
(cd "$tmp/conf" && zip -q -r "$tmp/out.zip" .jsdos)
mkdir -p "$ROOT/$game/game"
mv -f "$tmp/out.zip" "$ROOT/$game/game/$name.jsdos"
echo "Packed $game/game/$name.jsdos (starts $(basename "$exe"))"
