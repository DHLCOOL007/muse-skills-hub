#!/usr/bin/env bash
# sync-skills.sh — install/update skills from muse-skills-hub into ~/workspace/skills/
# Idempotent and safe: validates frontmatter, never deletes or overwrites
# unrelated local or built-in skills, cleans up its temp clone.
set -euo pipefail

REPO_URL="${MUSE_SKILLS_HUB_URL:-https://github.com/DHLCOOL007/muse-skills-hub.git}"
SYNC_DIR="/tmp/muse-skills-sync"
DEST_DIR="${HOME}/workspace/skills"

cleanup() { rm -rf "$SYNC_DIR"; }
trap cleanup EXIT

# Clone or pull into /tmp/muse-skills-sync
if [ -d "$SYNC_DIR/.git" ]; then
  git -C "$SYNC_DIR" pull --ff-only --quiet
else
  rm -rf "$SYNC_DIR"
  git clone --quiet --depth 1 "$REPO_URL" "$SYNC_DIR"
fi

mkdir -p "$DEST_DIR"

installed=()
updated=()
skipped=()

for skill_md in "$SYNC_DIR"/skills/*/SKILL.md; do
  [ -e "$skill_md" ] || continue
  skill_dir="$(dirname "$skill_md")"
  skill_name="$(basename "$skill_dir")"

  # Validate YAML frontmatter: starts with --- and has name: and description:
  if ! head -n 1 "$skill_md" | grep -qx -- '---'; then
    skipped+=("$skill_name (missing frontmatter)")
    continue
  fi
  frontmatter="$(awk 'NR==1{next} /^---$/{exit} {print}' "$skill_md")"
  if ! printf '%s\n' "$frontmatter" | grep -qE '^name:[[:space:]]*.+'; then
    skipped+=("$skill_name (missing name)")
    continue
  fi
  if ! printf '%s\n' "$frontmatter" | grep -qE '^description:[[:space:]]*.+'; then
    skipped+=("$skill_name (missing description)")
    continue
  fi

  dest="$DEST_DIR/$skill_name"
  if [ -d "$dest" ]; then
    # Update only this hub skill's own files; leave everything else untouched.
    cp -R "$skill_dir"/. "$dest"/
    updated+=("$skill_name")
  else
    cp -R "$skill_dir" "$dest"
    installed+=("$skill_name")
  fi
done

echo "muse-skills-hub sync complete -> $DEST_DIR"
echo "Installed: ${installed[*]:-none}"
echo "Updated:   ${updated[*]:-none}"
echo "Skipped:   ${skipped[*]:-none}"
