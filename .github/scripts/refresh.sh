#!/usr/bin/env bash
# Moves one starter to the newest releases that work, and leaves it changed
# only if it then builds and serves its page:
#
#   .github/scripts/refresh.sh <folder> <text the page must contain> <start command...>
#
# The newest release of everything is tried first. A new major version of
# one package often does not yet fit the others, so if that does not
# install, build and run, the newest releases within the versions the
# starter is already on are tried instead. If neither works the starter is
# put back exactly as it was and this fails, which changes nothing for
# anybody: new sites go on getting the version that last worked.
set -uo pipefail

folder="$1"
here="$(cd "$(dirname "$0")" && pwd)"
restore() { git checkout -- "$folder/package.json" "$folder/package-lock.json"; rm -rf "$folder/node_modules"; }

for target in latest minor; do
    echo "::group::$folder: trying the $target releases"
    restore
    if (cd "$folder" && npx --yes npm-check-updates@latest --upgrade --target "$target" && rm -f package-lock.json && npm install) \
        && "$here/check.sh" "$@"; then
        echo "::endgroup::"
        echo "$folder: on the $target releases"
        exit 0
    fi
    echo "::endgroup::"
    echo "$folder: the $target releases do not work together yet"
done
restore
exit 1
