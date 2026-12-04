#!/bin/sh
# Graphify setup script for Alpine Linux via PRoot
# Compatible with busybox/Alpine

apk add --no-cache python3 py3-pip pipx

pipx install graphifyy
graphify install --platform opencode

# Use the full binary path if ~/.local/bin is not in PATH
export PATH="$HOME/.local/bin:$PATH"
graphify --help > /dev/null 2>&1 || {
    echo "Graphify binary not found in PATH after install"
    exit 1
}
echo "Graphify is installed and ready"