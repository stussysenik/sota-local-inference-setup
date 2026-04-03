#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 user@host" >&2
  exit 1
fi

exec ssh -N \
  -L 4000:127.0.0.1:4000 \
  -L 1234:127.0.0.1:1234 \
  "$1"
