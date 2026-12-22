#!/bin/bash

set -euo pipefail

VERSION="${1:?Usage: release.sh vX.Y.Z}"

if [[ ! "$VERSION" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid version format. Expected vX.Y.Z"
    exit 1
fi

if [[ "$(git branch --show-current)" != "main" ]]; then
    echo "Release is allowed only from main"
    exit 1
fi

git pull --ff-only
git tag "$VERSION"
git tag -f latest

git push --atomic origin \
    "refs/tags/$VERSION" \
    "+refs/tags/latest"