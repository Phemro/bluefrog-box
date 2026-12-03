#!/usr/bin/env bash
# Phemro skill install — links every skill in ./skills into ~/.claude/skills
# and installs the per-skill dependencies. macOS (Air / mini). Re-runnable.
#   ./install.sh            link + deps for all skills
#   ./install.sh relight    link + deps for one skill
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills"
mkdir -p "$DEST"

want() { [ $# -eq 0 ] && return 0; for s in "${ONLY[@]}"; do [ "$s" = "$1" ] && return 0; done; return 1; }
ONLY=("$@")
pick() { [ ${#ONLY[@]} -eq 0 ] || want "$1"; }

need() { command -v "$1" >/dev/null 2>&1 || { echo "  ! missing: $1 ($2)"; return 1; }; }
echo "== prerequisites"
need brew "https://brew.sh" || true
command -v ffmpeg >/dev/null || { echo "  installing ffmpeg"; brew install ffmpeg; }
need node "brew install node" || true
need python3 "brew install python" || true

link() {
  local name="$1"
  local target="$DEST/$name"
  if [ -L "$target" ] || [ ! -e "$target" ]; then
    ln -sfn "$REPO/skills/$name" "$target"
    echo "  linked $name -> $target"
  else
    echo "  ! $target exists and is not a link — left alone"
  fi
}

for dir in "$REPO"/skills/*/; do
  name="$(basename "$dir")"
  pick "$name" || continue
  echo "== $name"
  link "$name"
  case "$name" in
    ffmpeg-skill)
      python3 "$REPO/skills/ffmpeg-skill/scripts/_contract.py" --help >/dev/null 2>&1 && echo "  contract ok" || echo "  ! check: python3 3.10+ required" ;;
    ghost-editor)
      [ -x "$dir/scripts/doctor.sh" ] || chmod +x "$dir"/scripts/*.sh 2>/dev/null || true
      echo "  run once: python3 ~/.claude/skills/ghost-editor/scripts/library_restore.py"
      echo "  then:     bash ~/.claude/skills/ghost-editor/scripts/doctor.sh  (needs GEMINI_API_KEY for B-roll QA)" ;;
    shorts)
      (cd "$dir/remotion" && npm install --silent) && echo "  remotion deps ok" ;;
    relight)
      python3 -m pip install --user -q -e "$dir/falkit-core" -r "$dir/requirements.txt" --break-system-packages 2>/dev/null \
        || python3 -m pip install --user -q -e "$dir/falkit-core" -r "$dir/requirements.txt"
      [ -f "$HOME/.claude/fal.env" ] || { cp "$dir/fal.env.example" "$HOME/.claude/fal.env"; echo "  created ~/.claude/fal.env — paste FAL_KEY into it (edit the file, not chat)"; } ;;
    sound-effects|motion-broll)
      echo "  deps install on first run (see SKILL.md setup step)" ;;
  esac
done
echo "== done. Restart Claude Code to pick up new skills."
