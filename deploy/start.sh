#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

url='https://piston-data.mojang.com/v1/objects/20079a472e74225dc17f924ae69eb7710b372f58/server.jar'
sha256='ca9ff6a1b27e603d4abb3660eb00884019675471f8cfe99a4f4659d2c79ffa96'
java_bin="${JAVA_HOME:+$JAVA_HOME/bin/}java"

if ! version=$("$java_bin" -version 2>&1); then
    echo 'Java 25 is required. Set JAVA_HOME to your Java 25 installation.' >&2
    exit 1
fi
if [[ ! $version =~ version[[:space:]]+\"([0-9]+) ]] || (( BASH_REMATCH[1] < 25 )); then
    echo "Java 25 or newer is required. Check JAVA_HOME and PATH." >&2
    exit 1
fi

verify_jar() {
    printf '%s  %s\n' "$sha256" "$1" | sha256sum --check --status -
}

if [[ -f server.jar ]]; then
    if ! verify_jar server.jar; then
        echo 'Unexpected server.jar. Back it up and move it aside before restarting.' >&2
        exit 1
    fi
else
    temp_jar=$(mktemp ./server.jar.XXXXXXXX)
    trap 'rm -f -- "$temp_jar"' EXIT
    curl --fail --location --retry 3 --connect-timeout 20 --output "$temp_jar" "$url"
    if ! verify_jar "$temp_jar"; then
        echo 'Minecraft 26.4.1 download failed SHA-256 verification.' >&2
        exit 1
    fi
    mv -- "$temp_jar" server.jar
    trap - EXIT
fi

exec "$java_bin" -Xmx2G -jar server.jar nogui "$@"
