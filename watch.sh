#!/usr/bin/env bash
set -euo pipefail
root="$(dirname "${BASH_SOURCE[0]}")"
source "$root/.env"

function main() {
    cd "$root"
    echo "$(date) Start"
    while true; do
        echo "$(date) Wating for hook"
        nc -I 1 -l "$DRAGONSOUL_ART_DEPLOY_PORT" >/dev/null
        (
            echo "$(date) Start"
            ./deploy.sh || true
            echo "$(date) Complete"
        ) | /app/mutt/app.sh -s "Art deployed" windree@dragonsoul.com

    done
}

main | tee -a "$root/deploy.log"
