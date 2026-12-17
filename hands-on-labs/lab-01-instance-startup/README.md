# Oracle Hands-on Lab #01 — Oracle Database 19c: Da instância ociosa ao banco operacional

**Projeto:** DBA Hands-on Labs  
**Autor:** David Campos de Lima  

---

## 1. Objetivo e Ambiente Utilizado

Este laboratório documenta o fluxo operacional seguro para inspecionar um ambiente Linux/Oracle, inicializar uma instância Oracle Database 19c a partir do estado ocioso (*idle*), validar a disponibilidade da instância e do banco de dados via visões dinâmicas (`V$INSTANCE` e `V$DATABASE`) e inspecionar os registros recentes no *alert log* utilizando o `ADRCI`.

### Especificações do Ambiente

| Componente | Especificação Observada |
|---|---|
| **SGBD** | Oracle Database 19c Enterprise Edition (`19.3.0.0.0`) |
| **Sistema Operacional** | Oracle Linux 7.9 |
| **Infraestrutura** | Virtualizado *on-premises* |
| **Arquitetura** | Multitenant (`CDB`) |

> [!NOTE]
> A versão **19.3.0.0.0** foi utilizada exclusivamente para fins históricos e práticos de laboratório e **não** representa recomendação de versão ou nível de *patch* (RU) para ambientes de produção.

---

## 2. Arquitetura Oracle e Fases de Inicialização

No Oracle Database, uma **instância** (estruturas de memória na SGA + processos de *background*) é distinta do **banco de dados** (arquivos físicos em disco: *control files*, *datafiles* e *online redo logs*). O comando `STARTUP` conduz a transição em três fases sequenciais:

1. **`NOMOUNT`**: Lê o arquivo de parâmetros (`SPFILE` ou `PFILE`), aloca a *System Global Area* (SGA) e inicia os processos de *background* (`PMON`, `SMON`, `DBWn`, `LGWR`, `CKPT`, entre outros). Neste estágio ainda não há leitura de *control files* nem acesso a dados.
2. **`MOUNT`**: Localiza e abre os *control files* definidos em `CONTROL_FILES`, associando a instância ao banco de dados físico. Permite operações administrativas estruturais (como recuperação e configuração de `ARCHIVELOG`), mantendo o banco fechado para sessões de usuários comuns.
3. **`OPEN`**: Abre todos os *datafiles* e *online redo logs*, executa verificações de consistência (e *crash/instance recovery* quando necessário) e disponibiliza o `CDB$ROOT` para operação normal. Em ambientes multitenant, as PDBs podem ser abertas conforme configuração ou comandos específicos (`ALTER PLUGGABLE DATABASE ... OPEN`).

---

## 3. Pré-requisitos e Sequência de Execução

### Pré-requisitos

- Acesso ao servidor Linux com o usuário proprietário do software Oracle (ex.: `oracle`).
- Variáveis de ambiente configuradas: `ORACLE_HOME`, `ORACLE_SID` e `PATH` contendo `$ORACLE_HOME/bin`.
- Autorização formal para executar o laboratório em ambiente controlado, com a instância inicialmente ociosa (*idle*).

### Sequência de Execução

A partir da raiz deste laboratório (`Oracle/Hands-on-Labs/Lab-01-Instance-Startup/`):

1. **Inventário de ambiente (Linux/Oracle):**

   ```bash
   bash 01-environment/01_environment_check.sh
   ```

2. **Conexão privilegiada e inicialização manual da instância:**

   ```bash
   sqlplus / as sysdba
   ```

   Somente após confirmar que o ambiente é autorizado e a instância está ociosa:

   ```sql
   @02-startup/02_instance_startup.sql
   ```

3. **Validação de instância e banco (conectado ao `CDB$ROOT`):**

   ```sql
   @03-validation/03_instance_status.sql
   @03-validation/04_database_status.sql
   EXIT
   ```

4. **Diagnóstico no *alert log* via ADRCI (no Linux):**

   Liste os *ADR homes* disponíveis sem fixar caminhos específicos do ambiente:

   ```bash
   bash 04-diagnostics/05_alert_log.sh
   ```

   Em seguida, informe o *ADR home* exibido (formato `diag/rdbms/<db_unique_name>/<instance_name>`):

   ```bash
   bash 04-diagnostics/05_alert_log.sh diag/rdbms/<db_unique_name>/<instance_name>
   ```

---

## 4. Descrição Individual dos Scripts

| Ordem | Script | Categoria | Finalidade |
|---|---|---|---|
| `01` | [`01-environment/01_environment_check.sh`](01-environment/01_environment_check.sh) | Ambiente | Executa inventário somente leitura do usuário Linux, *hostname*, versão do SO (`/etc/os-release`), espaço em disco (`df -h`), variáveis `ORACLE_SID`, `ORACLE_HOME`, `ORACLE_BASE` e localização do binário `sqlplus`. |
| `02` | [`02-startup/02_instance_startup.sql`](02-startup/02_instance_startup.sql) | Inicialização | Documenta as fases `NOMOUNT`, `MOUNT` e `OPEN`, exibe aviso explícito de alteração de estado operacional e executa `STARTUP` com `WHENEVER SQLERROR EXIT SQL.SQLCODE` (sem `SHUTDOWN` automático). |
| `03` | [`03-validation/03_instance_status.sql`](03-validation/03_instance_status.sql) | Validação | Consulta `V$INSTANCE` (somente leitura) retornando `INSTANCE_NAME`, `VERSION_FULL`, `STATUS`, `DATABASE_STATUS` e `STARTUP_TIME` formatado. |
| `04` | [`03-validation/04_database_status.sql`](03-validation/04_database_status.sql) | Validação | Consulta `V$DATABASE` (somente leitura no `CDB$ROOT`) retornando `NAME`, `OPEN_MODE`, `DATABASE_ROLE`, `LOG_MODE` e `CDB`. |
| `05` | [`04-diagnostics/05_alert_log.sh`](04-diagnostics/05_alert_log.sh) | Diagnóstico | Valida a presença do `adrci`, lista os *ADR homes* quando executado sem argumentos, valida o padrão `diag/rdbms/<db_unique_name>/<instance_name>` e exibe as últimas linhas do *alert log* (padrão `150`, configurável no 2º parâmetro) sem caminhos fixos. |

---

## 5. Resultados Comprovados no Laboratório

Evidências registradas na execução original deste laboratório:

| Indicador / Atributo | Resultado Comprovado |
|---|---|
| **Oracle Database** | `19.3.0.0.0` |
| **Sistema Operacional** | `Oracle Linux 7.9` |
| **Instance Status (`V$INSTANCE.STATUS`)** | `OPEN` |
| **Database Status (`V$INSTANCE.DATABASE_STATUS`)** | `ACTIVE` |
| **Open Mode (`V$DATABASE.OPEN_MODE`)** | `READ WRITE` |
| **Database Role (`V$DATABASE.DATABASE_ROLE`)** | `PRIMARY` |
| **Log Mode (`V$DATABASE.LOG_MODE`)** | `ARCHIVELOG` |
| **CDB (`V$DATABASE.CDB`)** | `YES` |
| **Alert Log (`ADRCI`)** | Registro da abertura da PDB em `READ WRITE` e conclusão com `Completed: ALTER DATABASE OPEN` |

> [!TIP]
> Em execuções futuras em ambiente CDB, confirme explicitamente o estado das PDBs em `V$PDBS` / `SHOW PDBS`, pois a abertura do `CDB$ROOT` não garante por si só que todas as PDBs tenham sido abertas automaticamente caso não haja *saved state*.

---

## 6. Aplicação em Troubleshooting

A organização em etapas isoladas facilita o diagnóstico rápido em incidentes reais de inicialização:

- **Falha antes do `NOMOUNT` (`01_environment_check.sh`):** ausência de `ORACLE_HOME`/`ORACLE_SID`, `sqlplus` fora do `PATH`, falta de espaço em disco (`/u01` ou área de diagnóstico) ou permissões incorretas do usuário Linux.
- **Falha em `NOMOUNT` (`02_instance_startup.sql` + `05_alert_log.sh`):** erro em `SPFILE`/`PFILE`, memória insuficiente para SGA (`ORA-00845`, `/dev/shm`), ou diretórios de *dump*/*audit* inacessíveis.
- **Falha em `MOUNT`:** *control files* ausentes, divergentes ou inacessíveis (`ORA-00205`).
- **Falha em `OPEN` ou PDB indisponível (`03_instance_status.sql`, `04_database_status.sql`, `05_alert_log.sh`):** *datafiles* ou *redo logs* corrompidos/ausentes, necessidade de *media recovery* ou PDB mantida em estado `MOUNTED` — evidenciados diretamente no *alert log* via `ADRCI`.

---

## 7. Cuidados Operacionais

- **Alteração de estado:** `02_instance_startup.sql` executa `STARTUP`, que **altera o estado operacional da instância**. Nunca o execute em instância já iniciada ou em ambiente sem autorização.
- **Sem `SHUTDOWN` automático:** nenhum script deste laboratório executa desligamento automático do banco.
- **Somente leitura nos demais scripts:** os scripts `01`, `03`, `04` e `05` realizam apenas consultas de inventário, validação e diagnóstico.
- **Sanitização de evidências:** antes de publicar ou compartilhar saídas de terminal, remova ou mascare *hostnames*, endereços IP, DBIDs e caminhos internos sensíveis.
- **Escopo de validação após revisão:** os scripts Bash foram validados sintaticamente com `bash -n`, e os scripts SQL passaram por revisão estática; o pacote revisado não foi reexecutado contra uma instância Oracle ativa nesta etapa.

---

## 8. Referências Oficiais Oracle 19c

- [Oracle Database 19c Concepts — Database Instance](https://docs.oracle.com/en/database/oracle/oracle-database/19/cncpt/oracle-database-instance.html)
- [Oracle Database 19c Administrator's Guide — Starting Up and Shutting Down](https://docs.oracle.com/en/database/oracle/oracle-database/19/admin/starting-up-and-shutting-down.html)
- [Oracle Database 19c Reference — V$INSTANCE](https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-INSTANCE.html)
- [Oracle Database 19c Reference — V$DATABASE](https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/V-DATABASE.html)
- [Oracle Database 19c Utilities — ADRCI: ADR Command Interpreter](https://docs.oracle.com/en/database/oracle/oracle-database/19/sutil/oracle-adr-command-interpreter-adrci.html)
