-- =============================================================================
-- Script: 03_instance_status.sql
-- Finalidade: Validacao do estado atual da instancia Oracle 19c (somente leitura).
-- =============================================================================

SET LINESIZE 150
SET PAGESIZE 50
COL instance_name   FORMAT A15
COL version_full    FORMAT A15
COL status          FORMAT A12
COL database_status FORMAT A16
COL startup_time    FORMAT A20

SELECT instance_name,
       version_full,
       status,
       database_status,
       TO_CHAR(startup_time, 'DD/MM/YYYY HH24:MI:SS') AS startup_time
FROM v$instance;
