#!/usr/bin/env bash
# Generate recipe.yaml from PyPI. Review it, then run rerender.sh.
set -e

SCRIPT_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
OUTPUT_DIR="$(mktemp -d)"
trap 'rm -rf "$OUTPUT_DIR"' EXIT

grayskull pypi simple-websocket --strict-conda-forge -o "$OUTPUT_DIR"
# Use python_min from the conda-forge pinning instead of the grayskull value.
sed -i '/^  python_min: /d' "$OUTPUT_DIR/simple-websocket/recipe.yaml"
mv "$OUTPUT_DIR/simple-websocket/recipe.yaml" "$SCRIPT_ROOT/recipe.yaml"
