#!/usr/bin/env bash
# Export only the upstream commit tested with this port.
set -euo pipefail
repo=${1:?Usage: bash ports/star-fox/prepare.sh /path/to/Ounce2NX}
base=26325aa4f36d02e3d9458894a9d510ef5d4d7cec
here=$(cd "$(dirname "$0")" && pwd)
git -C "$repo" cat-file -e "$base^{commit}"
out=$(mktemp -d "${TMPDIR:-/tmp}/ounce2nx-star-fox.XXXXXXXX")
trap 'rm -rf -- "$out"' EXIT
out=$(cd "$out" && pwd)
git -C "$repo" archive "$base" -- . ':!games/*' | tar -xf - -C "$out"
git -C "$repo" archive "$base" -- games/local.ini.template | tar -xf - -C "$out"
mkdir -p "$out/ports/star-fox"
cp "$here/test.sh" "$out/ports/star-fox/"
cp "$here/check-budget.c" "$out/ports/star-fox/"
(
    cd "$out"
    git apply --no-index --whitespace=error "$here/runtime.patch"
    git apply --no-index --whitespace=error "$here/display.patch"
    test -f games/star-fox/profile.ini
)
trap - EXIT
printf '%s\n' "$out"
