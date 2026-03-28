@echo off
echo ============================================================
echo  Step 1: Grant tablespace quota (run as SYSTEM/DBA)
echo ============================================================
echo.
echo Enter your Oracle SYSTEM password when prompted.
echo.
"C:\Third\homes\OraDB21Home1\bin\sqlplus.exe" system@192.168.1.71:1521/orclpdb @C:\Test\Selina\Database\GrantQuota.sql

echo.
echo ============================================================
echo  Step 2: Insert sample data (as selina)
echo ============================================================
echo.
"C:\Third\homes\OraDB21Home1\bin\sqlplus.exe" -S selina/selina@192.168.1.71:1521/orclpdb @C:\Test\Selina\Database\SampleData.sql > C:\Test\Selina\Database\insert_log.txt 2>&1
echo Done. Check insert_log.txt for results.
pause
