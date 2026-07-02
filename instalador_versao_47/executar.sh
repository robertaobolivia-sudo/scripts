#!/usr/bin/env bash
set -euo pipefail

sudo bash -c 'cd /tmp && (curl -fsSLo instalar_v47.sh https://raw.githubusercontent.com/robertaobolivia-sudo/scripts/main/instalador_versao_47/install.sh || wget -qO instalar_v47.sh https://raw.githubusercontent.com/robertaobolivia-sudo/scripts/main/instalador_versao_47/install.sh) && bash instalar_v47.sh'
