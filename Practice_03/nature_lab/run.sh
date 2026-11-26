#!/bin/bash
set -e
##only 1 file
if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <csv_file>"
    exit 1
fi

##insure file exsist
if [[ ! -f "$1" ]]; then
    echo "Error: file not found: $1"
    exit 1
fi

##convert relative path to absulute path
csv_file="$(realpath "$1")"
cd "$(dirname "$0")"

while IFS=, read -r name rate || [[ -n "$name" ]]; do
    [[ -z "$name" ]] && continue
    echo "Generating graph for $name (rate=$rate)"
    python3 graph.py "$name" "$rate"
done < <(tail -n +2 "$csv_file")

echo 'All graphs generated!'