WHENEVER SQLERROR EXIT SQL.SQLCODE
BEGIN
 IF SYS_CONTEXT('USERENV','CON_NAME') <> 'ORCLPDB' THEN RAISE_APPLICATION_ERROR(-20001,'Wrong PDB'); END IF;
END;
/
SELECT file_name FROM dba_data_files WHERE tablespace_name='TS_LAB02';
ACCEPT old_file CHAR PROMPT 'Current TS_LAB02 file: '
ACCEPT new_file CHAR PROMPT 'New unused path: '
DECLARE n NUMBER;
BEGIN
 SELECT COUNT(*) INTO n FROM dba_data_files WHERE tablespace_name='TS_LAB02' AND file_name='&old_file';
 IF n<>1 THEN RAISE_APPLICATION_ERROR(-20002,'Not a lab file'); END IF;
END;
/
ALTER DATABASE MOVE DATAFILE '&old_file' TO '&new_file';
UNDEFINE old_file
UNDEFINE new_file
