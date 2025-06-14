#!/usr/bin/env bash
set -Eeuxo pipefail

function stop() {
  pkill -9 dotnet || true
  pkill -9 node || true
  pkill -9 npm || true
}

trap stop EXIT

dotnet dev-certs https &&
  cd /data/ &&
  dotnet build WebAppNpm.esproj &&
  dotnet build WebAppStyles.esproj &&
  dotnet build WebAppScripts.esproj &&
  cd /data/WebAppCore &&
  dotnet nuget locals --clear all &&
  dotnet restore WebAppCore.csproj &&
  dotnet watch --non-interactive --project WebAppCore.csproj run -- --project WebAppCore.csproj
