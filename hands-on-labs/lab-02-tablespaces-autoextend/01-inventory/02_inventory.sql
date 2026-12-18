SHOW CON_NAME
SELECT name, open_mode FROM v$pdbs;
SELECT tablespace_name,file_name,bytes/1048576 AS size_mib,autoextensible,maxbytes/1048576 AS max_mib FROM dba_data_files ORDER BY tablespace_name;
