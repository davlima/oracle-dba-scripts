# Checklist de Startup — Oracle Database 19c

Guia rápido de validação pós-inicialização da instância e do banco de dados.

## 1. Pré-checagem no Sistema Operacional (Linux)

- [ ] Confirmar usuário proprietário do software Oracle (`whoami`)
- [ ] Validar `ORACLE_HOME`, `ORACLE_SID` e `PATH`
- [ ] Verificar espaço livre em filesystems críticos (`df -h`), especialmente área de diagnóstico (`ADR`) e *Fast Recovery Area*
- [ ] Conferir status do Listener (`lsnrctl status`)

## 2. Inicialização da Instância

- [ ] Conectar via `sqlplus / as sysdba`
- [ ] Executar `STARTUP` apenas em janela autorizada e instância ociosa
- [ ] Confirmar progressão das fases: `NOMOUNT` → `MOUNT` → `OPEN`

## 3. Validação Pós-Startup (`CDB$ROOT`)

Execute o script consolidado em [`administration/startup/run_all.sql`](../administration/startup/run_all.sql) ou valide individualmente:

- [ ] `V$INSTANCE`: `STATUS = OPEN`, `DATABASE_STATUS = ACTIVE`
- [ ] `V$DATABASE`: `OPEN_MODE = READ WRITE`, `DATABASE_ROLE`, `LOG_MODE`, `CDB`
- [ ] `V$PDBS`: confirmar PDBs esperadas em `READ WRITE`
- [ ] `DBA_REGISTRY`: componentes válidos (`VALID`)
- [ ] `DBA_OBJECTS`: verificar objetos inválidos críticos
- [ ] `ADRCI`: inspecionar *alert log* (`show alert -tail 150`)
