#!/usr/bin/env bash
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_name="autodocs"
force=0
with_agents=0
target=""

usage() {
  cat <<'EOF'
Usage: ./install.sh [target] [--force] [--with-agents]

  target          install path for the skill symlink
                  (default: ${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills/autodocs)
  --force         replace an existing non-symlink directory at the target
  --with-agents   append the gate to AGENTS.md, keeping a timestamped backup
  -h, --help      show this help
EOF
}

while (($#)); do
  case "$1" in
    --force) force=1 ;;
    --with-agents) with_agents=1 ;;
    -h | --help)
      usage
      exit 0
      ;;
    -*)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -n "$target" ]]; then
        echo "error: target is already set to: $target" >&2
        exit 1
      fi
      target="$1"
      ;;
  esac
  shift
done

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
dest="${target:-$config_home/opencode/skills/$skill_name}"

if [[ ! -f "$src/SKILL.md" ]]; then
  echo "error: SKILL.md not found in $src" >&2
  exit 1
fi

if [[ ! -f "$src/AGENTS.snippet.md" ]]; then
  echo "error: AGENTS.snippet.md not found in $src" >&2
  exit 1
fi

mkdir -p "$(dirname "$dest")"

if [[ -e "$dest" && ! -L "$dest" ]]; then
  if [[ "$force" -eq 1 ]]; then
    rm -rf "$dest"
  else
    echo "error: $dest exists and is not a symlink; use --force to replace it" >&2
    exit 1
  fi
fi

ln -sfn "$src" "$dest"
echo "linked: $dest -> $src"

if [[ "$with_agents" -eq 1 ]]; then
  agents_file="$config_home/opencode/AGENTS.md"
  mkdir -p "$(dirname "$agents_file")"

  if [[ -f "$agents_file" ]] && grep -q '<!-- autodocs:begin -->' "$agents_file"; then
    echo "AGENTS.md already contains the autodocs block; skipped"
  else
    if [[ -f "$agents_file" ]]; then
      backup="$agents_file.bak.$(date +%Y%m%d-%H%M%S)"
      cp -a "$agents_file" "$backup"
      echo "backup: $backup"
      printf '\n' >>"$agents_file"
    fi
    cat "$src/AGENTS.snippet.md" >>"$agents_file"
    echo "appended autodocs block to: $agents_file"
  fi
else
  echo
  echo "Next: add AGENTS.snippet.md to $config_home/opencode/AGENTS.md"
  echo "or run: $0 --with-agents"
fi
