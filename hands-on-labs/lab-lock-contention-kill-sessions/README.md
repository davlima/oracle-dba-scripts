# Laboratório de Contenção de Locks e Encerramento de Sessões

**Autor:** David Campos de Lima  
**Observação:** conteúdo técnico de laboratório para ambiente autorizado; não faz parte da sequência numerada oficial (#01, #02, #03 ou A01).  
**Ambiente documentado:** Oracle Database 19c Multitenant (`PDB` / *RAC-ready*)  
**Objetivo:** Simular e resolver de forma cirúrgica contenção de locks causada por sessões `INACTIVE` com transação aberta (`taddr IS NOT NULL`).

---

## Por que este laboratório existe?

Encerrar **todas** as sessões `INACTIVE` é uma prática perigosa. Sessões `INACTIVE` com transação aberta (`taddr IS NOT NULL`) atuam como **blockers**, enquanto sessões aguardando lock (`blocking_session IS NOT NULL`) são **vítimas** e sessões `INACTIVE` sem transação aberta não estão retendo locks.

| Situação | `STATUS` | `TADDR` | `BLOCKING_SESSION` | Ação Recomendada |
|---|---|---|---|---|
| **Blocker (perigoso)** | `INACTIVE` | `NOT NULL` | `NULL` | Avaliar **KILL** (topo da cadeia) |
| **Vítima (Lock Wait)** | `ACTIVE` | `NOT NULL` | Preenchido | **Não matar** |
| **Sessão ociosa sem transação** | `INACTIVE` | `NULL` | `NULL` | Não é a causa do bloqueio |

---

## Scripts do Laboratório (Ordem de Execução)

| Ordem | Arquivo | Finalidade |
|---|---|---|
| `01` | [`01_setup_test_user.sql`](01_setup_test_user.sql) | Cria usuário de laboratório `user_teste_pmon` e tabela `tabela_lock` (altere `<SENHA_LAB>` antes de executar) |
| `02` | [`02_simulate_lock_contention.sql`](02_simulate_lock_contention.sql) | Simula transação sem `COMMIT` para gerar contenção (`enq: TX - row lock contention`) |
| `03` | [`03_diagnose_locks.sql`](03_diagnose_locks.sql) | Mapeia blockers vs vítimas usando `GV$SESSION`, `V$TRANSACTION` e `DBA_OBJECTS` |
| `04` | [`04_capture_ghost_sql.sql`](04_capture_ghost_sql.sql) | Captura o texto SQL anterior (`prev_sql_id`) retido pela sessão inativa |
| `05` | [`05_blocker_execution_plan.sql`](05_blocker_execution_plan.sql) | Analisa o plano de execução associado à sessão bloqueadora |
| `06` | [`06_generate_kill_commands_rac.sql`](06_generate_kill_commands_rac.sql) | Gera comandos `ALTER SYSTEM KILL SESSION 'sid,serial#,@inst_id' IMMEDIATE;` apenas para revisão manual |

---

## Cuidados Operacionais

- Execute exclusivamente em ambiente de laboratório autorizado e em uma PDB de testes.
- Nenhum script executa `KILL SESSION` automaticamente: o script `06` apenas **imprime** os comandos para revisão do DBA.
- Ao concluir o laboratório, remova o usuário de teste (`DROP USER user_teste_pmon CASCADE;`).
