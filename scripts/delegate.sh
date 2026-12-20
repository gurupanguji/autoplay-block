#!/usr/bin/env bash
# Thin wrapper: runs the shared agents-pane (from dotfiles, $HOME/.agents/bin) against this repo.
# Per-repo settings live in .orchestration.conf.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
bin="${AGENTS_BIN:-$HOME/.agents/bin}/agents-pane"
[[ -x "$bin" ]] || { echo "missing $bin: install dotfiles agent tools" >&2; exit 127; }
exec "$bin" delegate "$@"
