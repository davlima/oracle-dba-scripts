-- Executar somente em laboratorio autorizado, com instancia ociosa.
-- Conectar previamente: sqlplus / as sysdba
-- Nao executar em instancia ja iniciada.
WHENEVER SQLERROR EXIT SQL.SQLCODE
STARTUP
