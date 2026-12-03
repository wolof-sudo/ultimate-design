#!/usr/bin/env bash
# Installs the ultimate-design skill for Claude Code and/or Codex.
#
#   ./install.sh                  # both tools, for your user (all projects)
#   ./install.sh --claude         # Claude Code only
#   ./install.sh --codex          # Codex only
#   ./install.sh --project        # into the current repo instead of your user folder
#   ./install.sh --link           # symlink instead of copy (git pull updates it)
#   ./install.sh --uninstall      # remove it again
#
# Locations:
#   Claude Code  user: ~/.claude/skills/ultimate-design     project: ./.claude/skills/ultimate-design
#   Codex        user: ~/.agents/skills/ultimate-design     project: ./.agents/skills/ultimate-design

set -euo pipefail

SKILL_NAME="ultimate-design"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/skills/$SKILL_NAME"

want_claude=0
want_codex=0
scope="user"
mode="copy"
action="install"
force=0

usage() { sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
  case "$1" in
    --claude)    want_claude=1 ;;
    --codex)     want_codex=1 ;;
    --all)       want_claude=1; want_codex=1 ;;
    --project)   scope="project" ;;
    --user)      scope="user" ;;
    --link)      mode="link" ;;
    --copy)      mode="copy" ;;
    --uninstall) action="uninstall" ;;
    -f|--force)  force=1 ;;
    -h|--help)   usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

# Neither tool named: do both.
if [ "$want_claude" -eq 0 ] && [ "$want_codex" -eq 0 ]; then
  want_claude=1; want_codex=1
fi

if [ "$action" = "install" ] && [ ! -f "$SRC/SKILL.md" ]; then
  echo "Can't find $SRC/SKILL.md. Run this script from inside the cloned repo." >&2
  exit 1
fi

base_for() {
  # $1 = claude | codex
  if [ "$scope" = "project" ]; then
    case "$1" in claude) echo "$PWD/.claude/skills" ;; codex) echo "$PWD/.agents/skills" ;; esac
  else
    case "$1" in claude) echo "$HOME/.claude/skills" ;; codex) echo "$HOME/.agents/skills" ;; esac
  fi
}

label_for() { case "$1" in claude) echo "Claude Code" ;; codex) echo "Codex" ;; esac; }

install_one() {
  local tool="$1" base dest
  base="$(base_for "$tool")"
  dest="$base/$SKILL_NAME"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -L "$dest" ] || [ -f "$dest/.ultimate-design" ] || [ "$force" -eq 1 ]; then
      rm -rf "$dest"
    else
      echo "  $(label_for "$tool"): $dest already exists and wasn't installed by this script. Use --force to replace it." >&2
      return 1
    fi
  fi

  mkdir -p "$base"
  if [ "$mode" = "link" ]; then
    ln -s "$SRC" "$dest"
  else
    cp -R "$SRC" "$dest"
    rm -rf "$dest/evals"   # test cases are for development, not for the installed skill
    : > "$dest/.ultimate-design"
  fi
  echo "  $(label_for "$tool"): installed ($mode) -> $dest"

  # The skills merged into this one would trigger on the same requests. Warn, don't delete.
  local old
  for old in ux-motion ui-principles ui-principles-3 frontend-design-studio; do
    if [ -e "$base/$old/SKILL.md" ]; then
      echo "    note: $base/$old is also installed and covers the same ground. Consider removing it so the two don't compete."
    fi
  done
}

uninstall_one() {
  local tool="$1" dest
  dest="$(base_for "$tool")/$SKILL_NAME"
  if [ -L "$dest" ] || [ -f "$dest/.ultimate-design" ] || { [ -e "$dest" ] && [ "$force" -eq 1 ]; }; then
    rm -rf "$dest"
    echo "  $(label_for "$tool"): removed $dest"
  elif [ -e "$dest" ]; then
    echo "  $(label_for "$tool"): $dest wasn't installed by this script. Use --force to remove it anyway." >&2
  else
    echo "  $(label_for "$tool"): not installed at $dest"
  fi
}

echo "ultimate-design: $action ($scope scope)"
status=0
for tool in claude codex; do
  eval "wanted=\$want_$tool"
  [ "$wanted" -eq 1 ] || continue
  if [ "$action" = "install" ]; then install_one "$tool" || status=1; else uninstall_one "$tool"; fi
done

if [ "$action" = "install" ] && [ "$status" -eq 0 ]; then
  echo
  echo "Done. Claude Code picks it up right away (restart if ~/.claude/skills didn't exist before)."
  echo "Restart Codex to load it. Call it explicitly with /ultimate-design (Claude Code) or \$ultimate-design (Codex)."
fi
exit "$status"
