#!/bin/sh
# Sets each manifest to the app's latest release.
set -eu
cd "$(dirname "$0")"

update() { # APP FILE [RENAME], with VERSION in place of the version
    version=$(gh release view -R "handcut-sh/$1" --json tagName --jq .tagName)
    version=${version#v}
    file=$(echo "$2" | sed "s/VERSION/$version/")
    sha=$(gh release download "v$version" -R "handcut-sh/$1" -p SHA256SUMS -O - | awk -v f="$file" '$2 == f { print $1 }')
    if [ -z "$sha" ]; then echo "$1 $version: no $file yet"; return; fi
    url="https://github.com/handcut-sh/$1/releases/download/v$version/$file${3:-}"
    jq --indent 4 --arg v "$version" --arg u "$url" --arg h "$sha" \
        '.version = $v | .architecture["64bit"].url = $u | .architecture["64bit"].hash = $h' "bucket/$1.json" > new.json
    mv new.json "bucket/$1.json"
    echo "$1 $version"
}

update shinku Shinku-VERSION-windows-x64-portable.zip
update tenon tenon-VERSION-windows-x64.exe '#/tenon.exe'
