#!/bin/bash
# Monta a imagem, testa e carrega como template do sbx
set -euo pipefail
cd "$(dirname "$0")"

tag=claude-dev:latest
tar=$(mktemp)
trap 'rm -f "$tar"' EXIT

docker build --pull -t "$tag" .
docker run --rm -i --entrypoint bash "$tag" -s < test.sh
docker save "$tag" -o "$tar"
sbx template load "$tar"
