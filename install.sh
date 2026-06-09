#!/usr/bin/env bash
# Install the Second-Opinion Council into Claude Code by symlinking each skill
# into ~/.claude/skills/. Re-run safely; it refreshes existing links.
#
#   ./install.sh            # symlink (recommended — git pull updates skills live)
#   ./install.sh --copy     # copy instead of symlink
set -euo pipefail

MODE="link"; [[ "${1:-}" == "--copy" ]] && MODE="copy"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/skills" && pwd)"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$DEST"

for d in "$SRC"/*/; do
  name="$(basename "$d")"
  target="$DEST/$name"
  rm -rf "$target"
  if [[ "$MODE" == "copy" ]]; then cp -R "$d" "$target"; else ln -s "$d" "$target"; fi
  echo "  $MODE  $name"
done

chmod +x "$SRC"/second-opinion/scripts/*.sh
echo ""
echo "Installed into $DEST"
echo "Prerequisites: Claude Code, and OpenAI 'codex' CLI logged in (codex login)."
echo "If codex exec fails on 'service_tier', the engine already passes --ignore-user-config; see README."
