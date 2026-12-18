#!/usr/bin/env bash
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$HERE/../sources/godot-demo-projects-4.7-6ad6167"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cp "$SOURCE"/loading/runtime_save_load/runtime_save_load.{gd,gd.uid,tscn} "$WORK/"
cp "$SOURCE"/audio/rhythm_game/game_state/conductor.gd "$WORK/"
cp "$SOURCE"/audio/rhythm_game/globals/one_euro_filter.gd "$WORK/"
cp "$HERE/20261218-godot-native-audio-test.gd" "$WORK/run_research.gd"
mkdir "$WORK/fixtures"
cp "$HERE/20261218-godot-native-audio-fixtures/"* "$WORK/fixtures/"
printf '[application]\nconfig/name="Phase01 Research Test"\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n' > "$WORK/project.godot"
godot --headless --editor --path "$WORK" --import --quit
godot --headless --path "$WORK" --script run_research.gd
