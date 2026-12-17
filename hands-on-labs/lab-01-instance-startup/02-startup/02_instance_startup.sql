-- =============================================================================
-- Script: 02_instance_startup.sql
-- Finalidade: Inicializacao controlada da instancia Oracle Database 19c.
-- Autor: David Campos de Lima
-- =============================================================================
-- AVISO OPERACIONAL:
--   O comando STARTUP ALTERA O ESTADO OPERACIONAL da instancia Oracle.
--   Execute MANUALMENTE apenas em ambiente de laboratorio autorizado,
--   com a instancia previamente ociosa (idle).
--   NAO execute em instancia ja iniciada. Este script nao contem SHUTDOWN.
--
-- Pre-requisito de conexao:
--   sqlplus / as sysdba
--
-- Fases executadas pelo comando STARTUP:
--   1. NOMOUNT: Le o arquivo de parametros (SPFILE/PFILE), aloca a SGA e
--               inicia os processos de background da instancia.
--   2. MOUNT:   Localiza e abre os control files, associando a instancia ao
--               banco de dados sem liberar acesso aos dados.
--   3. OPEN:    Abre os datafiles e online redo logs, executa validacoes de
--               consistencia/recuperacao quando necessario e disponibiliza
--               o banco para operacoes normais (CDB$ROOT).
-- =============================================================================

WHENEVER SQLERROR EXIT SQL.SQLCODE
STARTUP
