-- =============================================================================
-- Script: 04_database_status.sql
-- Finalidade: Validacao do estado do banco na V$DATABASE (somente leitura).
-- Observacao: Executar conectado ao CDB$ROOT em arquitetura multitenant.
-- =============================================================================

SET LINESIZE 150
SET PAGESIZE 50
COL name          FORMAT A12
COL open_mode     FORMAT A20
COL database_role FORMAT A18
COL log_mode      FORMAT A15
COL cdb           FORMAT A5

SELECT name,
       open_mode,
       database_role,
       log_mode,
       cdb
FROM v$database;
