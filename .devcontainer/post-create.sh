#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# Named volumes are created root-owned
sudo chown -R node:node /home/node/.claude /home/node/.config/gh node_modules

# GitHub over HTTPS with gh's login. System config, so ~/.gitconfig stays absent
# and VS Code copies in the host's identity.
sudo git config --system url."https://github.com/".insteadOf "git@github.com:"
sudo git config --system --add url."https://github.com/".insteadOf "ssh://git@github.com/"
sudo git config --system credential.https://github.com.helper ""
sudo git config --system --add credential.https://github.com.helper "!gh auth git-credential"
gh config set git_protocol https

npm ci

# zsh aliases
grep -q zsh_aliases ~/.zshrc || echo "source \"$PWD/.devcontainer/zsh_aliases\"" >> ~/.zshrc

# Host Chrome through MCP. Chrome refuses DevTools requests whose Host header is
# a name other than localhost, so pass the IP.
host_ip=$(getent ahostsv4 host.docker.internal | awk 'NR==1 {print $1}')
claude mcp remove --scope local chrome-devtools >/dev/null 2>&1 || true
claude mcp add --scope local chrome-devtools -- npx -y chrome-devtools-mcp@latest --browserUrl "http://$host_ip:9222"
