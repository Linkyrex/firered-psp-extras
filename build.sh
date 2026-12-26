#!/bin/bash
# build.sh PATH/TO/YOUR/FIRERED.gba
# Fetches the PSP port this builds on, applies the patch and runs its build.
set -e
[ -f "$1" ] || { echo "Usage: ./build.sh PATH/TO/YOUR/FIRERED.gba [--no-art]" >&2; exit 1; }
rom=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
shift
cd "$(dirname "$0")"

UPSTREAM=https://github.com/JustKidding23/Pokemon-FireRed-PSP
COMMIT=1d980c77eff6fde8ddd9fce548cf28ecbd89bc93

[ -d work/.git ] || git clone --branch psp "$UPSTREAM" work
cd work
if [ ! -f src/platform/psp_autosave.inc.c ]; then
    git checkout -q "$COMMIT"
    git apply ../patches/firered-psp-extras.patch
fi
./make_psp.sh "$rom" "$@"
echo "The game is in work/out/PSP/GAME/FIRERED_PSP/"
