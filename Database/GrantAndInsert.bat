@echo off
echo ============================================================
echo  Step 1: Granting tablespace quota as SYSTEM...
echo ============================================================

> C:\Test\Selina\Database\grant_input.txt (
  echo Uprety23@K
  echo ALTER USER selina QUOTA UNLIMITED ON USERS;
  echo EXIT;
)

"C:\Third\homes\OraDB21Home1\bin\sqlplus.exe" system@192.168.1.71:1521/orclpdb < C:\Test\Selina\Database\grant_input.txt > C:\Test\Selina\Database\grant_log.txt 2>&1
del C:\Test\Selina\Database\grant_input.txt

echo Grant output:
type C:\Test\Selina\Database\grant_log.txt
echo.

echo ============================================================
echo  Step 2: Inserting sample data as selina...
echo ============================================================

"C:\Third\homes\OraDB21Home1\bin\sqlplus.exe" -S selina/selina@192.168.1.71:1521/orclpdb @C:\Test\Selina\Database\SampleData.sql > C:\Test\Selina\Database\insert_log.txt 2>&1

echo Insert output (last 20 lines):
type C:\Test\Selina\Database\insert_log.txt

echo.
echo ============================================================
echo  Done! Check insert_log.txt for full details.
echo ============================================================
