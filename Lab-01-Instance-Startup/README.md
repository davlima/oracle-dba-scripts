# DBA Hands-on Labs #01 | Oracle Database 19c

## Da instância ociosa ao banco operacional

Laboratório independente de arquitetura e diagnóstico operacional Oracle.

**Ambiente observado:** Oracle Linux 7.9, Oracle Database 19c (19.3.0.0.0), virtualizado on-premises, arquitetura CDB. Versão histórica de laboratório, não recomendação de patch para produção.

## Fundamentos

- NOMOUNT: leitura dos parâmetros, alocação da SGA e inicialização dos processos de background.
- MOUNT: abertura dos control files e associação da instância ao banco.
- OPEN: abertura dos datafiles e online redo logs, com verificações necessárias.

## Execução

Execute como usuário de software Oracle, com ORACLE_HOME, ORACLE_SID e PATH configurados. Use somente ambiente autorizado. Os caminhos abaixo são relativos à raiz deste laboratório.

```bash
bash 01-environment/01_environment_check.sh
sqlplus / as sysdba
```

No SQL*Plus, somente se a instância estiver ociosa e houver autorização:

```sql
@02-startup/02_instance_startup.sql
```

Com o banco aberto, no CDB$ROOT:

```sql
@03-validation/03_instance_status.sql
@03-validation/04_database_status.sql
EXIT
```

No Linux, identifique o ADR home e substitua o exemplo pelo caminho real:

```bash
adrci exec="show homes"
bash 04-diagnostics/05_alert_log.sh diag/rdbms/orcl/orcl
```

O trecho final do alert log pode não conter o startup se houver eventos posteriores. Ajuste a consulta conforme necessário.

## Resultados observados no laboratório original

| Atributo | Resultado |
|---|---|
| VERSION_FULL | 19.3.0.0.0 |
| STATUS | OPEN |
| DATABASE_STATUS | ACTIVE |
| OPEN_MODE | READ WRITE |
| DATABASE_ROLE | PRIMARY |
| LOG_MODE | ARCHIVELOG |
| CDB | YES |

O alert log original registrou a abertura da PDB em READ WRITE e `Completed: ALTER DATABASE OPEN`. Isso não implica que todas as PDBs estejam abertas em qualquer execução futura.

## Segurança e evidências

O STARTUP altera o estado operacional. Os demais scripts são de consulta. Não há shutdown automático. Revise hostname, DBID, caminhos e demais identificadores antes de compartilhar saídas. Os scripts foram organizados a partir das evidências originais; o pacote reorganizado não foi reexecutado em Oracle.

## Referência

[Oracle Database 19c Concepts](https://docs.oracle.com/en/database/oracle/oracle-database/19/cncpt/)
