#!/usr/bin/env bash
# Inventario do ambiente Linux e Oracle (somente leitura).
whoami
hostname
head /etc/os-release
df -h
printf 'ORACLE_SID=%s\nORACLE_HOME=%s\n' "${ORACLE_SID:-}" "${ORACLE_HOME:-}"
command -v sqlplus
