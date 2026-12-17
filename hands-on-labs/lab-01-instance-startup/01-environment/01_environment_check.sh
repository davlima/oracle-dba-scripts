#!/usr/bin/env bash
# ==============================================================================
# Script: 01_environment_check.sh
# Finalidade: Inventario basico do ambiente Linux e Oracle (somente leitura).
# Uso: bash 01_environment_check.sh
# ==============================================================================

set -u

echo "=== Usuario Linux ==="
whoami

echo "=== Hostname ==="
hostname

echo "=== Sistema Operacional ==="
if [[ -r /etc/os-release ]]; then
  head -n 10 /etc/os-release
else
  uname -a
fi

echo "=== Armazenamento Disponivel ==="
df -h

echo "=== Variaveis de Ambiente Oracle ==="
printf 'ORACLE_SID=%s\nORACLE_HOME=%s\nORACLE_BASE=%s\n' \
  "${ORACLE_SID:-<nao definido>}" \
  "${ORACLE_HOME:-<nao definido>}" \
  "${ORACLE_BASE:-<nao definido>}"

echo "=== Localizacao do SQL*Plus ==="
if command -v sqlplus >/dev/null 2>&1; then
  command -v sqlplus
else
  echo "sqlplus nao encontrado no PATH atual." >&2
fi
