#!/bin/bash
# Roda dentro da imagem ou da sandbox: confere se cada ferramenta executa
set -euo pipefail
kubectl version --client
kubectx --version
kubens --version
telepresence version | sed -n 1p
aws --version
jq --version
gh --version | sed -n 1p
uv --version
fd --version
psql --version
gs --version
pdftotext -v 2>&1 | sed -n 1p
tesseract --list-langs | grep -x por
ldconfig -p | grep libonnxruntime.so
[ -e /usr/local/lib/libonnxruntime.so ]
go version | grep -F go1.27.5
claude --version
for v in 18 20 24 22; do
  nvm use "$v" >/dev/null
  # o bash filho precisa herdar a versão escolhida
  bash -c 'node -v; yarn -v >/dev/null' | grep "^v$v\."
done
[ -c /dev/net/tun ]
echo OK
