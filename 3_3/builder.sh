#!/bin/sh
# Usage: ./builder.sh <github-repo> <dockerhub-repo>
# Clones the GitHub repository, builds the Dockerfile in its root and
# pushes the image to the given Docker Hub repository.

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <dockerhub-repo>" >&2
  exit 1
fi

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

TMPDIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

git clone "https://github.com/$GITHUB_REPO" "$TMPDIR/repo" || exit 1
cd "$TMPDIR/repo" || exit 1

docker build -t "$DOCKERHUB_REPO" . || exit 1
docker push "$DOCKERHUB_REPO" || exit 1
