#!/usr/bin/env bash
# Installs this Claude Code setup for the current user (macOS / Linux / Git Bash).
#   - copies every folder in ./skills to ~/.claude/skills
#     (an existing skill with the same name is moved to a dated backup first)
#   - merges CLAUDE.global.md into ~/.claude/CLAUDE.md inside a marked block,
#     so other instructions in that file are kept and re-running updates it.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
claude="$HOME/.claude"
dst="$claude/skills"
stamp="$(date +%Y%m%d-%H%M%S)"
backup="$claude/skills-backup-$stamp"

mkdir -p "$dst"
installed=0
for src in "$here"/skills/*/; do
  name="$(basename "$src")"
  if [ -e "$dst/$name" ]; then
    mkdir -p "$backup"
    mv "$dst/$name" "$backup/$name"
  fi
  cp -R "$src" "$dst/$name"
  installed=$((installed + 1))
done

begin='<!-- claude-setup:begin (managed by claude-setup/install; edits inside are overwritten) -->'
end='<!-- claude-setup:end -->'
block_file="$(mktemp)"
{ printf '%s\n' "$begin"; cat "$here/CLAUDE.global.md"; printf '\n%s\n' "$end"; } > "$block_file"

md="$claude/CLAUDE.md"
if [ -f "$md" ] && grep -qF "$begin" "$md"; then
  # Replace the managed block, keep everything else.
  awk -v b="$begin" -v e="$end" -v f="$block_file" '
    $0 == b { while ((getline line < f) > 0) print line; skip = 1; next }
    $0 == e { skip = 0; next }
    !skip { print }
  ' "$md" > "$md.tmp" && mv "$md.tmp" "$md"
elif [ -f "$md" ]; then
  cp "$md" "$md.backup-$stamp"
  { printf '\n'; cat "$block_file"; } >> "$md"
else
  cp "$block_file" "$md"
fi
rm -f "$block_file"

echo "Installed $installed skills into $dst"
[ -d "$backup" ] && echo "Previous versions of replaced skills: $backup"
echo "Merged global instructions into $md"
echo "Start a new Claude Code session to load them."
