@echo off
set PORT=5173
pushd %~dp0

where python >nul 2>&1 && (set PY=python) || (where python3 >nul 2>&1 && (set PY=python3) || (set PY=))
if "%PY%"=="" (
  echo Python 3 nao encontrado. Instale em https://www.python.org/downloads/
  pause
  exit /b 1
)

start "" http://127.0.0.1:%PORT%/
%PY% -m http.server %PORT%
