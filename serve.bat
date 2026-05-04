@echo off
setlocal
cd /d "%~dp0"

set PORT=8000
set URL=http://localhost:%PORT%/index.html

echo ============================================================
echo   VisionVoz - Servidor local
echo ============================================================
echo.
echo   Abriendo: %URL%
echo   Para detener el servidor: cierre esta ventana o presione Ctrl+C
echo.

start "" "%URL%"

where python >nul 2>&1
if %ERRORLEVEL%==0 (
    echo [OK] Usando Python http.server
    python -m http.server %PORT%
    goto :end
)

where py >nul 2>&1
if %ERRORLEVEL%==0 (
    echo [OK] Usando Python Launcher ^(py^)
    py -m http.server %PORT%
    goto :end
)

where npx >nul 2>&1
if %ERRORLEVEL%==0 (
    echo [OK] Usando npx http-server
    npx --yes http-server -p %PORT% -c-1
    goto :end
)

echo [ERROR] No se encontro Python ni Node.js en el sistema.
echo.
echo   Instale uno de los dos:
echo     - Python:  https://www.python.org/downloads/
echo     - Node.js: https://nodejs.org/
echo.
echo   Alternativa: en VS Code use la extension "Live Server".
echo.
pause

:end
endlocal
