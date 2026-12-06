#!/usr/bin/env bash
set -x
GOTIFY_URL="https://api.github.com/repos/gotify/server/releases/latest"

LAST_VERSION=$(curl -SsL ${GOTIFY_URL} | jq -r '.tag_name' | sed -e 's/^v//')

if [ "${LAST_VERSION}" ]; then
  sed -i -e "s|GOTIFY_VERSION='.*'|GOTIFY_VERSION='${LAST_VERSION}'|" Dockerfile*
fi

if output=$(git status --porcelain) && [ -z "$output" ]; then
  # Working directory clean
  echo "No new version available!"
else
  # Uncommitted changes
  git commit -a -m "update to version: ${LAST_VERSION}"
  git push
fi
