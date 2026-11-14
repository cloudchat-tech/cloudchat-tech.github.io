#!/usr/bin/env bash

set -euo pipefail

for config in "$NPM_CONFIG_USERCONFIG" "$PIP_CONFIG_FILE" "$UV_CONFIG_FILE"; do
    if [[ ! -f "$config" || ! -r "$config" ]]; then
        echo "Required host package configuration is missing or unreadable: $config" >&2
        exit 1
    fi
done

echo "Checking the image-provided Node version"
expected_node_major="$(< .nvmrc)"
node_major="$(node -p 'process.versions.node.split(".")[0]')"
if [[ "$node_major" != "$expected_node_major" ]]; then
    echo "Expected Node $expected_node_major from .nvmrc, but the image provides Node $node_major. Update the devcontainer image." >&2
    exit 1
fi

echo "Installing the Hexo CLI using the mounted NPM configuration"
npm install -g hexo-cli

echo "Installing the NPM packages"
npm install
