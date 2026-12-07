#!/bin/sh

main() {
    set -eu
    case "${1:---install}" in
        --install|--update) mode="${1:---install}" ;;
        *) echo 'Usage: install.sh [--install|--update]' >&2; exit 1 ;;
    esac
    [ "$#" -le 1 ] || { echo 'Unexpected installer arguments.' >&2; exit 1; }
    [ "$(id -u)" = 0 ] || { echo 'Run the installer as root.' >&2; exit 1; }
    umask 077
    bootstrap_dir=$(mktemp -d)
    trap 'rm -rf "$bootstrap_dir"' EXIT
    trap 'exit 1' HUP INT TERM
    server_installer=https://github.com/ceenearn/product-earn-earnify/releases/download/product-earn-earnify-panel/install.sh
    curl -fsSL --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 20 --max-time 120 \
        "$server_installer" -o "$bootstrap_dir/install.sh"
    sh -n "$bootstrap_dir/install.sh"
    sh "$bootstrap_dir/install.sh" "$mode"
}

main "$@"
