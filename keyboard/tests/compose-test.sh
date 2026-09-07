#!/usr/bin/env bash
set -euo pipefail

compose_file="${1:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/.XCompose}"
compiled="$(mktemp)"
trap 'rm -f "$compiled"' EXIT

command -v xkbcli >/dev/null || {
    echo "error: xkbcli is required (provided by libxkbcommon tools)" >&2
    exit 1
}

xkbcli compile-compose --locale en_US.UTF-8 "$compose_file" >"$compiled"

grep -Eq '^<dead_acute>[[:space:]]+<c>[[:space:]]+:[[:space:]]+"ç"[[:space:]]+ccedilla$' "$compiled"
grep -Eq '^<dead_acute>[[:space:]]+<C>[[:space:]]+:[[:space:]]+"Ç"[[:space:]]+Ccedilla$' "$compiled"

echo "OK: dead acute + c/C produces ç/Ç"
