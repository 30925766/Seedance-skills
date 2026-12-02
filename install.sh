#!/usr/bin/env bash
# 火山方舟 Skills 分发包安装脚本 (Unix / macOS / Git Bash)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/skills"
HOME_DIR="${HOME:-$USERPROFILE}"

SKILL_NAMES=(
  ark-docs-assistant
  ark-docs-reader
  ark-model-benchmark
  sd2-pe
  sd25-pe
  seed-audio-1-5-pe
)

CANDIDATES=(
  "$HOME_DIR/.workbuddy/skills"
  "$HOME_DIR/.claude/skills"
  "$HOME_DIR/.codex/skills"
  "$HOME_DIR/.cursor/skills"
)

usage() {
  cat <<'EOF'
Usage: install.sh [TARGET_SKILLS_DIR]

Install the 6 bundled Ark skills into TARGET_SKILLS_DIR.
If omitted, installs into every existing Agent skills directory found
under the home folder: ~/.workbuddy/skills, ~/.claude/skills,
~/.codex/skills, ~/.cursor/skills.
EOF
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

if [ ! -d "$SRC" ]; then
  echo "ERROR: skills source directory not found: $SRC" >&2
  exit 1
fi

for name in "${SKILL_NAMES[@]}"; do
  if [ ! -f "$SRC/$name/SKILL.md" ]; then
    echo "ERROR: missing skill: $SRC/$name/SKILL.md" >&2
    exit 1
  fi
done

if [ $# -ge 1 ]; then
  TARGETS=("$1")
else
  TARGETS=()
  for candidate in "${CANDIDATES[@]}"; do
    parent="$(dirname "$candidate")"
    if [ -d "$parent" ]; then
      TARGETS+=("$candidate")
    fi
  done
  if [ ${#TARGETS[@]} -eq 0 ]; then
    usage >&2
    echo "" >&2
    echo "ERROR: no known Agent skills directory found. Pass a target path explicitly." >&2
    exit 1
  fi
fi

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  echo "Installing to: $target"
  for name in "${SKILL_NAMES[@]}"; do
    rm -rf "$target/$name"
    cp -R "$SRC/$name" "$target/$name"
    echo "  + $name"
  done
done

echo ""
echo "Done. Restart your AI Agent session to load the skills."
