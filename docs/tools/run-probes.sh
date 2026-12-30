#!/usr/bin/env bash
# Run the layout/state probes that back the sprint's clean sweeps in one pass.
# Each probe prints "!!" lines for a defect it found; anything else is clean.
# Usage: bash docs/tools/run-probes.sh [probe-name ...]   (default: the whole set)
# Needs xvfb-run and the Godot 4.7 binary in $GODOT_BIN (or the default below).
set -uo pipefail
GODOT_BIN="${GODOT_BIN:-/tmp/neon-toolchain/Godot_v4.7.2-stable_linux.x86_64}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PROBES_DIR="$ROOT/docs/sprint-probes"
STAGE="$ROOT/godot/probe_staged.gd"
DEFAULT=(
  c2399fs-text-fit
  c2399ft-picker-item-width
  c2399fv-popup-widths
  c2399fw-guide-midrun
  c2399fx-escape-popup
  c2400i-chip-overflow
  c2400s-reuse-fuzz
  c2400bg-options-roundtrip
)
probes=("$@")
[ ${#probes[@]} -eq 0 ] && probes=("${DEFAULT[@]}")
fail=0
for name in "${probes[@]}"; do
  src="$PROBES_DIR/$name.gd"
  if [ ! -f "$src" ]; then echo "MISSING  $name"; fail=1; continue; fi
  cp "$src" "$STAGE"
  # C2400o: give every probe a disposable Godot user dir, the way
  # run_tests.py does for each suite. Without this the probes share the default
  # user dir and carry saved stats/options between runs, so a probe can print a
  # value that came from an earlier probe's save.
  iso="$(mktemp -d)"
  mkdir -p "$iso/data" "$iso/config" "$iso/cache"
  out="$(XDG_DATA_HOME="$iso/data" XDG_CONFIG_HOME="$iso/config" XDG_CACHE_HOME="$iso/cache" timeout 150 xvfb-run -a "$GODOT_BIN" --path "$ROOT/godot" --script res://probe_staged.gd 2>&1)"
  rm -rf "$iso"
  rm -f "$STAGE" "$STAGE.uid"
  bad="$(printf '%s\n' "$out" | grep -c '^!!')"
  done_ok="$(printf '%s\n' "$out" | grep -c '^done')"
  if [ "$bad" -gt 0 ]; then
    echo "DEFECT   $name ($bad lines)"
    printf '%s\n' "$out" | grep '^!!'
    fail=1
  elif [ "$done_ok" -eq 0 ]; then
    echo "NO-END   $name (probe did not reach its 'done' line - treat as broken, not clean)"
    printf '%s\n' "$out" | tail -5
    fail=1
  else
    echo "CLEAN    $name"
  fi
done
exit "$fail"
