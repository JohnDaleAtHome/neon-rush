#!/usr/bin/env bash
# Post-deploy identity check. Usage:
#   docs/tools/post-deploy-check.sh <expected-pck-sha256-prefix> [url]
# Exits 0 only when the live pck is byte-identical to the export that was meant to
# ship. Written for the Neon Rush deploy: the game carries no version string, so
# byte identity is the identity check.
set -u
EXPECTED="${1:?expected pck sha256 (or a prefix of it) is required}"
URL="${2:-https://neon-moonbridge-godot-v29.surge.sh}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

fail=0
for f in index.html index.pck; do
  code=$(curl -s -o "$TMP/$f" -w '%{http_code}' --max-time 30 "$URL/$f")
  echo "$f: HTTP $code, $(stat -c %s "$TMP/$f" 2>/dev/null || echo 0) bytes"
  [ "$code" = "200" ] || fail=1
done

GOT=$(sha256sum "$TMP/index.pck" | cut -d' ' -f1)
echo "live pck sha256: $GOT"
case "$GOT" in
  "$EXPECTED"*) echo "MATCH: the live pck is the export that was meant to ship" ;;
  *) echo "MISMATCH: expected a pck starting $EXPECTED"; fail=1 ;;
esac
exit $fail
