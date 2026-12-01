#!/usr/bin/env bash
# Pede o PAT sem eco, valida e grava PROJECT_TOKEN nos 14 repos das férias.
set -euo pipefail
read -rsp "PROJECT_TOKEN: " T; echo
login=$(GH_TOKEN="$T" gh api user --jq .login) || { echo "token inválido"; exit 1; }
scopes=$(GH_TOKEN="$T" gh api -i user 2>/dev/null | grep -i '^x-oauth-scopes' | cut -d' ' -f2- | tr -d '\r')
echo "login: $login | escopos: $scopes"
[ "$login" = "LucasStop" ] || { echo "login errado, nada gravado"; exit 1; }
for r in ferias-hub devdeck cm pend hub-estudos rastreador-precos rastreador-coletor gastos viagem ong-painel ong-catalogo redesign-transito redesign-lattes redesign-sftp; do
  printf '%s' "$T" | gh secret set PROJECT_TOKEN -R "LucasStop/$r" && echo "ok $r"
done
unset T
