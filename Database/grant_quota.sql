CONNECT system/"Uprety23@K"@192.168.1.71:1521/orclpdb
ALTER USER selina QUOTA UNLIMITED ON USERS;
SELECT 'Quota granted successfully' AS result FROM dual;
EXIT;
