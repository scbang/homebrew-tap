#!/bin/bash
# Points each formula at its project's latest GitHub release. Prints the names of changed formulae.
set -euo pipefail
cd "$(dirname "$0")/.."
for file in Formula/*.rb; do
  name=$(basename "$file" .rb)
  tag=$(gh api "repos/scbang/$name/releases/latest" --jq .tag_name)
  [[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag for $name: $tag" >&2; exit 1; }
  url="https://github.com/scbang/$name/archive/refs/tags/$tag.tar.gz"
  grep -qF "url \"$url\"" "$file" && continue
  archive=$(mktemp)
  curl -fsSL -o "$archive" "$url"
  sha=$(shasum -a 256 "$archive" | cut -d' ' -f1)
  rm -f "$archive"
  URL="$url" SHA="$sha" perl -0pi -e 's/^  url ".*"$/  url "$ENV{URL}"/m; s/^  version ".*"\n//m; s/^  sha256 ".*"$/  sha256 "$ENV{SHA}"/m' "$file"
  echo "$name"
done
