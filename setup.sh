#!/usr/bin/env bash
# Clone les projets du workspace. Les dossiers déjà clonés sont laissés tels quels.
set -euo pipefail
cd "$(dirname "$0")"
: "${GIT_BASE:?Définir GIT_BASE, ex. git@github.com:mon-organisation}"

for repo in app-principale app-secondaire lib-commune autre-app; do
  if [ -d "$repo/.git" ]; then
    echo "$repo : déjà présent"
  else
    git clone "$GIT_BASE/$repo.git" "$repo"
  fi
done
