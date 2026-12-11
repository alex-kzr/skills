#!/usr/bin/env bash
set -euo pipefail

if [ -z "${1:-}" ] || [ ! -d "$1" ]; then
  echo "Usage: bash build.sh <existing-skills-folder>" >&2
  exit 1
fi

# Resolve the input before changing directories, and resolve Windows junctions.
SKILLS_DIR="$(cd "$1" && pwd -P)"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
AGENTS_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd -P)"
GRAPH_WORKSPACE="$AGENTS_ROOT/graphify-graph"
mkdir -p "$GRAPH_WORKSPACE"
GRAPH_WORKSPACE="$(cd "$GRAPH_WORKSPACE" && pwd -P)"
GRAPH_OUT="$GRAPH_WORKSPACE/graphify-out"

# Native Windows graphify does not interpret MSYS /c/... paths.
if command -v cygpath >/dev/null 2>&1; then
  SKILLS_DIR="$(cygpath -m "$SKILLS_DIR")"
  GRAPH_OUT="$(cygpath -m "$GRAPH_OUT")"
fi
export GRAPHIFY_OUT="$GRAPH_OUT"
cd "$GRAPH_WORKSPACE"
printf 'Skills folder: %s\nGraph output: %s\n' "$SKILLS_DIR" "$GRAPH_OUT"
graphify update "$SKILLS_DIR"
printf 'Skills graph update completed: %s\n' "$GRAPH_OUT"
