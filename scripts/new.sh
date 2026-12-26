#!/usr/bin/env bash
# 사용법: scripts/new.sh <note|research> <slug>
#   예) scripts/new.sh note rtc  →  notes/rtc/index.qmd 생성 (draft: true)
#   목록·사이드바에서 올린 순서대로 맨 뒤에 붙는다 (front matter의 order 값).
set -euo pipefail

kind="${1:-}"; slug="${2:-}"
if [[ -z "$kind" || -z "$slug" ]]; then
  echo "usage: $0 <note|research> <slug>"; exit 1
fi

case "$kind" in
  note)     sec="notes";    tpl="_templates/note.qmd" ;;
  research) sec="research"; tpl="_templates/research.qmd" ;;
  *) echo "kind must be note | research"; exit 1 ;;
esac
dir="$sec/$slug"

cd "$(dirname "$0")/.."
if [[ -e "$dir" ]]; then echo "$dir already exists"; exit 1; fi

python3 - "$kind" "$sec" "$dir" "$tpl" <<'PY'
import sys, re
from pathlib import Path
kind, sec, d, tpl = sys.argv[1:]
# next order = largest existing order + 1
orders = [int(m.group(1)) for f in Path(sec).glob("*/index.qmd")
          for m in [re.search(r"^order:\s*(\d+)", f.read_text(), re.M)] if m]
nxt = max(orders, default=0) + 1
Path(d).mkdir(parents=True)
Path(d, "index.qmd").write_text(Path(tpl).read_text().replace("ORDER", str(nxt)))

# append to the sidebar list in _quarto.yml
cfg = Path("_quarto.yml"); t = cfg.read_text()
entry = f"          - {d}/index.qmd\n"
marker = f"          # <<< {sec}\n"
first = "      - text: Research   # <<< research\n        href: research/index.qmd\n"
if kind == "research" and first in t:   # first research post: turn the menu item into a section
    t = t.replace(first, "      - section: Research\n        href: research/index.qmd\n        contents:\n" + entry + marker, 1)
else:
    t = t.replace(marker, entry + marker, 1)
cfg.write_text(t)
print(f"created {d}/index.qmd (order {nxt}, draft: true), added to sidebar")
PY
