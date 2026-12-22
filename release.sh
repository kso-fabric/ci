#!/bin/bash

# Run after push

VERSION=v1.2.1

git checkout main
git pull
git tag $VERSION
git tag -f latest

git push origin $VERSION
git push origin latest --force