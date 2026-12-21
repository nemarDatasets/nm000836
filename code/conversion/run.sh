#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_vmg9jp4hgc from sourcedata/mendeley_vmg9jp4hgc/ (converter commit a592a70c51).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/mendeley_vmg9jp4hgc/ instead of the campaign path
# (<PATH_TO_DATA>/shared_storage/groups/research_group/dataset-maintainer/census-tools-20261103/data/mendeley/vmg9jp4hgc). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_vmg9jp4hgc --source "$ROOT/sourcedata/mendeley_vmg9jp4hgc" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_vmg9jp4hgc.json" --commit a592a70c51
