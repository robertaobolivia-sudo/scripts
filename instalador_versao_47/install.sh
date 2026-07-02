#!/usr/bin/env bash
set -euo pipefail

URL="https://github.com/joaofalcone/scripts/releases/download/instalador-v47/instalador_versao_47"
DEST="/tmp/instalador_versao_47"
TMP="${DEST}.download"
EXPECTED_SHA256="D69BE94299AE82A11219C3E97CBEB7A497DE1BE411087702BC1BB69AE1DB9DFB"

rm -f "$TMP"

if command -v curl >/dev/null 2>&1; then
  curl -fL --retry 3 --connect-timeout 20 -o "$TMP" "$URL"
elif command -v wget >/dev/null 2>&1; then
  wget -O "$TMP" "$URL"
else
  echo "ERRO: instale curl ou wget para baixar o instalador." >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$TMP" | awk '{print toupper($1)}')"
  if [ "$actual" != "$EXPECTED_SHA256" ]; then
    echo "ERRO: SHA256 invalido." >&2
    echo "Esperado: $EXPECTED_SHA256" >&2
    echo "Obtido:   $actual" >&2
    rm -f "$TMP"
    exit 1
  fi
else
  echo "AVISO: sha256sum nao encontrado; pulando verificacao de integridade." >&2
fi

mv -f "$TMP" "$DEST"
chmod +x "$DEST"
exec "$DEST" "$@"
