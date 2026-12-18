# Oracle DBA Hands-on Lab #02 — Datafiles, AUTOEXTEND and Capacity Planning

Reconstructed scripts based on the documented Oracle 19c lab. Not the original scripts or a new execution record. Run inventory and validation only on the existing lab. Setup, move, resize and load scripts are for a new disposable lab in ORCLPDB, after checking backups, free disk space, paths and privileges. Execute individually as SYSDBA, not in production. Do not overwrite existing files. No cleanup or DROP is included. The schema-only account cannot log in directly.

Sequence: 01–02 inventory; 03 create; 04 optional online move; 05 resize and autoextend; 06 schema and table; 07 synthetic load; 08 validation. The load is reconstructed and may produce different allocation and extent counts. SQL has not been executed in Oracle.

Historical documented values: 80 MiB initial, 90 MiB after resize, 130 MiB allocated, 200 MiB max, 10 MiB increment, 150 MiB quota, 120 MiB segment, 93.08% allocated usage. The recorded 30,000 rows require independent confirmation. Quota headroom and datafile growth headroom are different limits; physical filesystem capacity and extent allocation also constrain growth.
