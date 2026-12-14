@echo off
setlocal
cd /d "%~dp0"
set "PYTHONUTF8=1"
".venv\Scripts\dbt.exe" run --profiles-dir .
exit /b %ERRORLEVEL%
