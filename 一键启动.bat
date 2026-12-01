@echo off
rem doubao2api one-click launcher: gateway (8850) + panel (8860)
rem IMPORTANT: both processes must use the SAME accounts.json path,
rem otherwise the panel writes accounts the gateway never sees.
set ACCOUNTS_PATH=%~dp0accounts.json
cd /d "%~dp0"
set DOUBAO2API_ACCOUNTS=%ACCOUNTS_PATH%
start "doubao2api-Gateway" /D "%~dp0" "%~dp0doubao2api.exe" -config config.json
cd /d "%~dp0manager"
set GW_BASE=http://127.0.0.1:8850
set PANEL_AUTH=admin:doubao2026
set ACCOUNTS_FILE=%ACCOUNTS_PATH%
start "doubao2api-Panel" /D "%~dp0manager" "%~dp0manager\venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8860
