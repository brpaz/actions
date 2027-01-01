#!/usr/bin/env bash
# Publishes a GitHub release of main: release.sh patch|minor|major
set -euo pipefail

bump="${1:-}"
if [[ ! $bump =~ ^(patch|minor|major)$ ]]; then
	echo "usage: release.sh patch|minor|major" >&2
	exit 1
fi

cd "$(dirname "$0")/.."
git fetch --quiet --tags origin main
head=$(git rev-parse HEAD)
if [[ -n $(git status --porcelain) || $head != $(git rev-parse origin/main) ]]; then
	echo "Commit and push first: the release is cut from origin/main" >&2
	exit 1
fi

latest=$(git tag --list 'v*.*.*' --sort=-version:refname | head -n 1)
previous=${latest:-v0.0.0}
IFS=. read -r major minor patch <<<"${previous#v}"
case $bump in
major) version="v$((major + 1)).0.0" ;;
minor) version="v$major.$((minor + 1)).0" ;;
patch) version="v$major.$minor.$((patch + 1))" ;;
esac

# GitHub's generated notes only list pull requests, so commits pushed to main would be missing
notes=$(git log --no-merges --format='- %s (%h)' ${latest:+"$latest.."}HEAD)
if [[ -z $notes ]]; then
	echo "There is nothing to release since $latest" >&2
	exit 1
fi

gh release create "$version" --target "$head" --title "$version" --notes "$notes"
echo "Pin as: @$head # $version"
