#!/bin/bash

# Run after push

set -euo pipefail

VERSION="${1:?Usage: release.sh vX.Y.Z}"

git checkout main
git pull --ff-only

git tag "$VERSION"
git tag -f latest

git push --atomic origin \
    "refs/tags/$VERSION" \
    "+refs/tags/latest"