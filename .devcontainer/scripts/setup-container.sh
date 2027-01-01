#!/usr/bin/env bash
set -euo pipefail

if gh auth status >/dev/null 2>&1; then
    gh auth setup-git
fi

go version
node --version
python3 --version
