#!/usr/bin/env bash
# Consulta de diagnostico, sem alteracao do banco.
set -euo pipefail
if [[ $# -ne 1 ]]; then
  adrci exec="show homes"
  echo "Uso: bash $0 diag/rdbms/<db_unique_name>/<instance_name>" >&2
  exit 1
fi
if [[ ! "$1" =~ ^diag/rdbms/[a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+$ ]]; then
  echo 'ADR home invalido.' >&2
  exit 1
fi
adrci exec="set homepath $1; show alert -tail 150"
