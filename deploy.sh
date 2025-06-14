#!/usr/bin/env bash
set -euo pipefail
root="$(dirname "${BASH_SOURCE[0]}")"
source "$root/.env"

(
    cd "$root"
    docker compose stop &&
        rm -rf "data/web"
        git clone -b main --depth 1 --single-branch "git@github.com:Windree/dragonsoul-art.git" "data/web" &&
        git -C "data/web" pull --ff &&
        docker compose up -d || true
)
