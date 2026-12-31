#!/usr/bin/env bash
# Usage: convert.sh VALUE FROM TO   (e.g. convert.sh 5 km mi)
set -euo pipefail

[[ $# -eq 3 ]] || { echo "usage: $0 VALUE FROM TO" >&2; exit 1; }
value=$1 from=$2 to=$3

declare -A m=( [m]=1 [km]=1000 [cm]=0.01 [mm]=0.001 [mi]=1609.344 [ft]=0.3048 [in]=0.0254 )

if [[ -z ${m[$from]:-} || -z ${m[$to]:-} ]]; then
  echo "unknown unit: supported are ${!m[*]}" >&2
  exit 1
fi

awk -v v="$value" -v f="${m[$from]}" -v t="${m[$to]}" \
  'BEGIN { printf "%g %s\n", v * f / t, "'"$to"'" }'
