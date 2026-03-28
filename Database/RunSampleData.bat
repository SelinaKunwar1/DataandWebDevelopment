@echo off
setlocal

set "SQLPLUS_CMD=sqlplus"
where sqlplus >nul 2>&1
if errorlevel 1 (
	if exist "C:\Users\yasoda\Downloads\WINDOWS.X64_213000_db_home\bin\sqlplus.exe" (
		set "SQLPLUS_CMD=C:\Users\yasoda\Downloads\WINDOWS.X64_213000_db_home\bin\sqlplus.exe"
	) else if exist "C:\oraclexe\app\oracle\product\11.2.0\server\bin\sqlplus.exe" (
		set "SQLPLUS_CMD=C:\oraclexe\app\oracle\product\11.2.0\server\bin\sqlplus.exe"
	) else (
		echo sqlplus.exe not found. Install Oracle client or add sqlplus to PATH.
		exit /b 1
	)
)

"%SQLPLUS_CMD%" -S selina/selina@localhost:1521/orclpdb @C:\Test\Selina\Database\SampleData.sql > C:\Test\Selina\Database\insert_log.txt 2>&1
echo Done. Check insert_log.txt for results.
endlocal
