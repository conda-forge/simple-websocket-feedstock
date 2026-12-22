#!/usr/bin/env bash
# Lint recipe/recipe.yaml and re-render the feedstock.
# Run it after generate.sh, when you have reviewed the recipe.
#
# Requirements (from conda-forge):
#   conda-smithy
set -e

SCRIPT_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
FEEDSTOCK_ROOT="$(dirname "$SCRIPT_ROOT")"

conda-smithy recipe-lint --conda-forge "$SCRIPT_ROOT"
conda-smithy rerender --feedstock_directory "$FEEDSTOCK_ROOT"
