#!/usr/bin/env bash
# ==============================================================================
# Script: 05_alert_log.sh
# Finalidade: Consulta ao alert log via ADRCI (somente leitura, sem alteracao).
# Uso:
#   bash 05_alert_log.sh                              (lista ADR homes disponiveis)
#   bash 05_alert_log.sh <adr_home> [linhas_tail]     (exibe ultimas linhas do alert)
# ==============================================================================

set -euo pipefail

if ! command -v adrci >/dev/null 2>&1; then
  echo "Utilitario 'adrci' nao encontrado no PATH. Verifique ORACLE_HOME/bin." >&2
  exit 1
fi

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "ADR Homes disponiveis:"
  adrci exec="show homes"
  echo "Uso: bash $0 diag/rdbms/<db_unique_name>/<instance_name> [linhas_tail]" >&2
  exit 1
fi

ADR_HOME="$1"
TAIL_LINES="${2:-150}"

if [[ ! "$ADR_HOME" =~ ^diag/rdbms/[a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+$ ]]; then
  echo "ADR home invalido. Formato esperado: diag/rdbms/<db_unique_name>/<instance_name>" >&2
  exit 1
fi

if [[ ! "$TAIL_LINES" =~ ^[1-9][0-9]*$ ]]; then
  echo "Quantidade de linhas invalida: informe um numero inteiro positivo." >&2
  exit 1
fi

adrci exec="set homepath ${ADR_HOME}; show alert -tail ${TAIL_LINES}"
