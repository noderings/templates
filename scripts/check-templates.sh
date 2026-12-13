#!/usr/bin/env bash
# Checks every folder under apps/ and the _template skeleton.
set -u
cd "$(dirname "$0")/.."

fail=0
err() { echo "ERROR: $*"; fail=1; }

for dir in apps/*/ _template/; do
  dir="${dir%/}"
  slug="$(basename "$dir")"
  for f in README.md docker-compose.yml .env.example; do
    [ -f "$dir/$f" ] || err "$dir is missing $f"
  done
  if [ -f "$dir/docker-compose.yml" ] && [ -f "$dir/.env.example" ]; then
    if ! docker compose --project-directory "$dir" --env-file "$dir/.env.example" -f "$dir/docker-compose.yml" config -q; then
      err "$dir/docker-compose.yml is not valid"
    fi
  fi
  if [ "$dir" != "_template" ]; then
    grep -q "https://noderings.com/deploy/$slug" "$dir/README.md" 2>/dev/null || err "$dir/README.md has no deploy link for $slug"
    grep -q "https://noderings.com/product/compute-instance/$slug" "$dir/README.md" 2>/dev/null || err "$dir/README.md has no app page link for $slug"
    grep -q "(apps/$slug)" README.md || err "$slug is not in the root README table"
    if grep -qE '^[[:space:]]*(- )?[A-Za-z_]*(PASSWORD|SECRET|KEY)[A-Za-z_]*: *"?[A-Za-z0-9]{6,}"?$' "$dir/docker-compose.yml"; then
      err "$dir/docker-compose.yml looks like it has a hard-coded secret"
    fi
  fi
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "All templates look fine."
