#!/usr/bin/env bash
# Install or update upstream skills globally, then reapply the patches in
# overrides/. Safe to run repeatedly.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"

# One entry per upstream source: "<source> <skill> [<skill>...]".
upstream=(
  "cursor/plugins/pstack unslop"
  # Matt Pocock's skills that the studio skill uses. The user-only ones are
  # made model-invocable by their patches in overrides/, so studio agents can
  # call them.
  "mattpocock/skills wayfinder grilling domain-modeling to-spec to-tickets implement-spec implement tdd research code-review prototype diagnosing-bugs codebase-design handoff setup-matt-pocock-skills"
)

for entry in "${upstream[@]}"; do
  read -r source skills <<<"$entry"
  read -ra skills <<<"$skills"
  echo "Installing ${skills[*]} from $source"
  # Reinstalling overwrites each skill with a clean upstream copy.
  npx -y skills add "$source" -g -y -s "${skills[@]}"
done

# Without -a, `skills add -g` writes the files to ~/.agents/skills/<skill> and
# symlinks ~/.claude/skills/<skill> to it. With --copy, or with only
# `-a claude-code`, Claude Code gets its own copy instead. Patch every distinct
# file so both layouts end up the same.
targets_for() {
  local dir
  for dir in "$HOME/.agents/skills/$1" "$HOME/.claude/skills/$1"; do
    if [[ -f "$dir/SKILL.md" ]]; then (cd -P "$dir" && pwd); fi
  done | sort -u
}

for patch_file in "$repo"/overrides/*.patch; do
  [[ -e "$patch_file" ]] || continue
  skill="$(basename "$patch_file" .patch)"
  targets="$(targets_for "$skill")"
  if [[ -z "$targets" ]]; then
    echo "error: $skill has a patch in overrides/ but is not installed" >&2
    exit 1
  fi

  while read -r dir; do
    if patch -d "$dir" -p1 -f -s -F0 --dry-run <"$patch_file" >/dev/null 2>&1; then
      patch -d "$dir" -p1 -f -s -F0 <"$patch_file"
      echo "Patched $skill in $dir"
    elif patch -d "$dir" -p1 -f -s -F0 -R --dry-run <"$patch_file" >/dev/null 2>&1; then
      echo "$skill in $dir is already patched"
    else
      echo "error: overrides/$skill.patch no longer applies to $dir/SKILL.md." >&2
      echo "Upstream $skill has changed. Regenerate the patch (see README)." >&2
      exit 1
    fi
  done <<<"$targets"
done
