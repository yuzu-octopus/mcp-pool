#!/bin/sh
# Usage: scripts/gate.sh
# Full local gate, fail-fast: typecheck -> format check -> lint -> test ->
# smoke -> build -> package check. What CI runs, minus the matrix.
set -eu
cd -- "$(dirname -- "$0")/.."
bun run typecheck
bun run format:check
bun run lint:check
bun run test
bun run smoke
bun run build
bun run check:package
echo "gate: green"
