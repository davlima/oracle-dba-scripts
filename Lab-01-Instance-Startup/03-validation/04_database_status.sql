-- Validacao do banco. Executar no CDB$ROOT em ambiente multitenant.
SET LINESIZE 150
SET PAGESIZE 50
COL name FORMAT A10
COL open_mode FORMAT A15
COL database_role FORMAT A15
COL log_mode FORMAT A15
COL cdb FORMAT A5
SELECT name, open_mode, database_role, log_mode, cdb
FROM v$database;
