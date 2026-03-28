-- Run this as SYSTEM or SYS (DBA)
-- Grants tablespace quota so selina can insert data

ALTER USER selina QUOTA UNLIMITED ON USERS;

-- Verify the quota was applied
SELECT username, tablespace_name, max_bytes 
FROM dba_ts_quotas 
WHERE username = 'SELINA';
