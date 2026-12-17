# Oracle DBA Scripts & Hands-on Labs

Portfólio técnico especializado em **Oracle Database**, com foco em administração, diagnóstico, tuning, multitenancy, Linux e operações SRE. PostgreSQL, MySQL e OCI aparecem como trilhas complementares para ampliar a infraestrutura de dados sem substituir a especialidade principal em Oracle.

**Autor:** David Campos de Lima

## Objetivo

Este repositório organiza scripts Oracle, guias operacionais e laboratórios realizados em ambientes de estudo e homologação. O objetivo é demonstrar métodos de administração, investigação e documentação técnica, não representar todos os scripts como apropriados para produção sem validação.

## Labs disponíveis

| Laboratório | Título | Observação |
|---|---|---|
| **Lab #01** | Oracle Database 19c — Da instância ociosa ao banco operacional | Laboratório realizado e documentado | [`hands-on-labs/lab-01-instance-startup/`](hands-on-labs/lab-01-instance-startup/README.md) |
| **Laboratório de Contenção de Locks e Encerramento de Sessões** | Diagnóstico de blockers e vítimas e encerramento manual sob autorização | Conteúdo técnico consolidado; não faz parte da sequência numerada oficial | [`hands-on-labs/lab-lock-contention-kill-sessions/`](hands-on-labs/lab-lock-contention-kill-sessions/README.md) |

A sequência oficial reservada é:

- **Lab #01** — Instance Startup.
- **Lab #02** — Tablespaces e Autoextend.
- **Lab #03** — Checkpoint controlado.
- **Lab A01** — Oracle RMAN.

Os laboratórios #02, #03 e A01 não são apresentados como realizados até haver conteúdo efetivo correspondente.

## Requisitos e privilégios

- Oracle Database 19c ou compatível, conforme indicado pelo script.
- Ambiente Linux para os scripts Shell e ferramentas ADRCI/SQL*Plus.
- SQL*Plus ou SQLcl disponível no `PATH`.
- Variáveis `ORACLE_HOME`, `ORACLE_SID` e, quando aplicável, `TNS_ADMIN` configuradas.
- Privilégios de usuário Oracle equivalentes aos requisitos documentados em cada script.
- Autorização formal para executar comandos administrativos em laboratório ou produção.

## Categorias

| Categoria | Descrição | Diretório |
|---|---|---|
| **Hands-on Labs** | Laboratórios práticos guiados | [`hands-on-labs/`](hands-on-labs/README.md) |
| **Administração Oracle** | Startup, SQL*Plus, tablespaces/datafiles e memória | [`administration/`](administration/startup/run_all.sql) |
| **Multitenant** | Consultas para `CDB$ROOT` e PDBs | [`multitenant/`](multitenant/cdb_pdb_basics.sql) |
| **Data Pump** | Jobs, guia operacional e validação pós-carga | [`datapump/`](datapump/DATAPUMP_GUIDE.md) |
| **Performance e Tuning** | Health check, sessões e processos de background | [`performance-tuning/`](performance-tuning/healthcheck/oracle_healthcheck.sql) |
| **Linux e Shell Script** | Ambiente, processos, listener e storage | [`linux-shell/`](linux-shell/process_check.sh) |
| **Documentação** | Checklists e guias técnicos | [`docs/`](docs/startup_checklist.md) |
| **Backup e Recovery** | Conteúdo reservado para recuperação e flashback | [`backup-recovery/`](backup-recovery/README.md) |
| **RMAN** | Conteúdo reservado para backup e recuperação RMAN | [`rman/`](rman/README.md) |
| **Monitoramento** | Conteúdo reservado para métricas e alertas | [`monitoring/`](monitoring/README.md) |
| **Segurança** | Conteúdo reservado para usuários, roles e privilégios | [`security/`](security/README.md) |
| **SQL e PL/SQL** | Conteúdo reservado para scripts utilitários | [`sql-plsql/`](sql-plsql/README.md) |
| **Automação** | Conteúdo reservado para rotinas agendadas | [`automation/`](automation/README.md) |

Categorias reservadas não representam laboratórios nem projetos concluídos.

## Utilização

1. Leia integralmente o cabeçalho e o README do script.
2. Confirme usuário, instância, PDB, sistema operacional e privilégios.
3. Substitua placeholders como `<SENHA_LAB>`, `<DB_HOST>` e `<SERVICE_NAME>`.
4. Execute comandos administrativos somente em ambiente autorizado.
5. Valide a saída antes de reutilizar qualquer script em produção.

Exemplo somente para validação sintática de scripts Shell:

```bash
bash -n linux-shell/process_check.sh
```

Não há script configurado neste README para execução automática contra banco de dados.

## Avisos operacionais

- `STARTUP`, `SHUTDOWN`, `ALTER SYSTEM`, `DROP`, `TRUNCATE` e `KILL SESSION` podem alterar o estado ou comprometer dados.
- Scripts de laboratório não substituem procedimentos de mudança de produção.
- Não armazenar senhas, tokens, dumps, históricos de terminal ou strings de conexão em texto claro.
- Sanitizar hostnames, IPs internos, DBIDs e caminhos pessoais antes de publicar evidências.
- A existência de um script não significa que ele foi executado em ambiente produtivo.

## Projetos separados

- [`agenda-oracle-app`](https://github.com/davlima/agenda-oracle-app): aplicação Web Python/Flask integrada ao Oracle Database.
- [`dba-sre-scripts`](https://github.com/davlima/dba-sre-scripts): infraestrutura SRE e scripts complementares de Oracle, PostgreSQL e MySQL.

## Preservação do link publicado

A URL publicada no LinkedIn permanece funcional por meio de [`Lab-01-Instance-Startup/`](Lab-01-Instance-Startup/README.md), que redireciona para o conteúdo atual do Lab #01.

## Licença

O repositório é distribuído sob a licença [MIT](LICENSE). Scripts ou materiais incorporados de terceiros devem ser verificados individualmente antes de redistribuição; materiais protegidos por licença externa não são mantidos neste repositório.
