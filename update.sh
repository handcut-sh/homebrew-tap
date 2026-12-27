#!/bin/sh
# Sets each cask to the app's latest release. A release without its disk image yet is left
# for the next run: the macOS build joins a release later than the others.
set -eu
cd "$(dirname "$0")"

update() { # APP FILE, with VERSION in place of the version
    version=$(gh release view -R "handcut-sh/$1" --json tagName --jq .tagName)
    version=${version#v}
    file=$(echo "$2" | sed "s/VERSION/$version/")
    sha=$(gh release download "v$version" -R "handcut-sh/$1" -p SHA256SUMS -O - | awk -v f="$file" '$2 == f { print $1 }')
    if [ -z "$sha" ]; then echo "$1 $version: no $file yet"; return; fi
    sed -i "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sha\"/" "Casks/$1.rb"
    echo "$1 $version"
}

update shinku Shinku-VERSION-macos-arm64.dmg
update tenon tenon-VERSION-macos-universal.dmg
