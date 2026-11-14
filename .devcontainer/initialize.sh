#!/usr/bin/env bash

set -euo pipefail
umask 077

pip_config="${CLOUDCHAT_PIP_CONFIG:-/Library/Application Support/pip/pip.conf}"
if [[ ! -f "$pip_config" || ! -r "$pip_config" ]]; then
    echo "Required host pip configuration is missing or unreadable: $pip_config" >&2
    exit 1
fi

# Podman's macOS VM shares the home directory, but not /Library.
config_dir="$HOME/.cache/cloudchat-devcontainer"
mkdir -p "$config_dir"
staged_config="$(mktemp "$config_dir/pip.conf.XXXXXX")"
trap 'rm -f "$staged_config"' EXIT
cp "$pip_config" "$staged_config"
mv -f "$staged_config" "$config_dir/pip.conf"
