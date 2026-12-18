SHOW CON_NAME
WITH f AS (SELECT tablespace_name,SUM(bytes) allocated,SUM(CASE WHEN autoextensible='YES' THEN maxbytes ELSE bytes END) max_capacity FROM dba_data_files WHERE tablespace_name='TS_LAB02' GROUP BY tablespace_name), s AS (SELECT tablespace_name,SUM(bytes) free_bytes FROM dba_free_space GROUP BY tablespace_name)
SELECT f.tablespace_name,allocated/1048576 allocated_mib,(allocated-NVL(free_bytes,0))/1048576 used_mib,ROUND(100*(allocated-NVL(free_bytes,0))/allocated,2) pct_allocated_used,max_capacity/1048576 max_mib,(max_capacity-allocated)/1048576 growth_mib FROM f LEFT JOIN s ON f.tablespace_name=s.tablespace_name;
SELECT username,tablespace_name,bytes/1048576 used_mib,max_bytes/1048576 quota_mib,CASE WHEN max_bytes>=0 THEN (max_bytes-bytes)/1048576 END remaining_mib FROM dba_ts_quotas WHERE username='LAB02' AND tablespace_name='TS_LAB02';
SELECT owner,segment_name,bytes/1048576 segment_mib,extents,blocks FROM dba_segments WHERE owner='LAB02' AND segment_name='TESTE_STORAGE';
SELECT COUNT(*) row_count FROM lab02.teste_storage;
