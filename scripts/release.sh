#!/usr/bin/env bash
# Publishes a GitHub release of main: release.sh v1.2.3
set -euo pipefail

version="${1:?usage: release.sh vX.Y.Z}"
if [[ ! $version =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "The version must look like v1.2.3" >&2
	exit 1
fi

cd "$(dirname "$0")/.."
git fetch --quiet origin main
head=$(git rev-parse HEAD)
if [[ -n $(git status --porcelain) || $head != $(git rev-parse origin/main) ]]; then
	echo "Commit and push first: the release is cut from origin/main" >&2
	exit 1
fi

gh release create "$version" --target "$head" --title "$version" --generate-notes
echo "Pin as: @$head # $version"
