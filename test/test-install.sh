#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
test_dir="$(mktemp -d)"
trap 'rm -rf "$test_dir"' EXIT
export TEST_DIR="$test_dir"
mkdir -p "$test_dir/bin"
export PATH="$test_dir/bin:$PATH"
cat > "$test_dir/bin/id" <<'EOF'
#!/bin/sh
echo 0
EOF
cat > "$test_dir/bin/curl" <<'EOF'
#!/bin/sh
set -eu
while [ "$#" -gt 0 ]; do
    case "$1" in
        https://*) printf '%s\n' "$1" > "$TEST_DIR/url" ;;
        -o) target="$2"; shift ;;
        --config|-H) echo 'Public bootstrap must not require credentials.' >&2; exit 1 ;;
    esac
    shift
done
printf 'printf "%%s" "$1" > "%s/executed"\n' "$TEST_DIR" > "$target"
[ "${FAIL_DOWNLOAD:-0}" != 1 ] || exit 22
EOF
chmod +x "$test_dir/bin/"*
sh "$root/setup/install.sh"
[ "$(cat "$test_dir/executed")" = --install ]
[ "$(cat "$test_dir/url")" = https://github.com/ceenearn/product-earn-earnify/releases/download/product-earn-earnify-panel/install.sh ]
sh "$root/setup/install.sh" --update
[ "$(cat "$test_dir/executed")" = --update ]
rm "$test_dir/executed"
if FAIL_DOWNLOAD=1 sh "$root/setup/install.sh"; then exit 1; fi
[ ! -e "$test_dir/executed" ]
if sh "$root/setup/install.sh" --unknown; then exit 1; fi
echo 'Project installer tests passed.'
