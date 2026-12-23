#!/usr/bin/env bash
# Install the requirements of generate.sh and rerender.sh in the active
# conda environment.
set -e

mamba install -y -c conda-forge "python>=3.11" grayskull conda-recipe-manager conda-smithy
