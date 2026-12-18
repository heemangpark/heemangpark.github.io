#!/usr/bin/env bash
# 사용법: scripts/new.sh <note|idea|exp> <slug>
#   예) scripts/new.sh note rtc  →  notes/rtc/index.qmd 생성
set -euo pipefail

kind="${1:-}"; slug="${2:-}"
if [[ -z "$kind" || -z "$slug" ]]; then
  echo "usage: $0 <note|idea|exp> <slug>"; exit 1
fi

case "$kind" in
  note) dir="notes/$slug";       tpl="_templates/paper-note.qmd" ;;
  idea) dir="ideas/$slug";       tpl="_templates/idea.qmd" ;;
  exp)  dir="experiments/$slug"; tpl="_templates/experiment.qmd" ;;
  *) echo "kind must be note | idea | exp"; exit 1 ;;
esac

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"
if [[ -e "$dir" ]]; then echo "$dir already exists"; exit 1; fi

mkdir -p "$dir"
sed "s/YYYY-MM-DD/$(date +%F)/g" "$tpl" > "$dir/index.qmd"
echo "created $dir/index.qmd (draft: true)"
