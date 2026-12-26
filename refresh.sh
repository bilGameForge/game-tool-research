#!/usr/bin/env bash
# Re-read stars, licence and last push for every repo in data/repos.txt. Needs an authenticated gh.
set -euo pipefail
cd "$(dirname "$0")"
one() { gh api "repos/$1" --jq '[.full_name,.stargazers_count,(.license.spdx_id // "none"),.pushed_at[0:10],(if .archived then "archived" else "active" end)]|@tsv' || printf '%s\tLOOKUP FAILED\n' "$1"; }
export -f one
{ printf 'repo\tstars\tlicence\tlast_push\tstate\n'; grep -v '^#' data/repos.txt | xargs -P 6 -I{} bash -c 'one {}' | sort -f; } > data/stats.tsv
echo "$(date -u +%F)" > data/checked.txt
column -t -s $'\t' data/stats.tsv
