@echo off
echo ========================================
echo Generando AMBAS versiones (32 y 64 bits)
echo ========================================
echo.

REM Este script intenta generar ambas versiones
REM REQUISITO: Tener instalado Python de 32 bits Y de 64 bits

echo Buscando instalaciones de Python...
echo.

REM Rutas comunes de instalación de Python
set PYTHON64="C:\Program Files\Python312\python.exe"
set PYTHON32="C:\Program Files (x86)\Python312\python.exe"

REM Verificar si existen (ajustar versiones según necesidad)
if not exist %PYTHON64% (
    set PYTHON64="C:\Program Files\Python311\python.exe"
)
if not exist %PYTHON64% (
    set PYTHON64="C:\Program Files\Python310\python.exe"
)
if not exist %PYTHON64% (
    set PYTHON64="python.exe"
)

if not exist %PYTHON32% (
    set PYTHON32="C:\Program Files (x86)\Python311\python.exe"
)
if not exist %PYTHON32% (
    set PYTHON32="C:\Program Files (x86)\Python310\python.exe"
)

echo ----------------------------------------
echo Generando version de 64 bits...
echo ----------------------------------------
%PYTHON64% -m PyInstaller --onefile --windowed --name=ReadQR_x64 --icon=NONE ReadQr.py
if errorlevel 1 (
    echo ERROR: No se pudo generar la version de 64 bits
    echo Verifique que Python 64-bit este instalado
) else (
    echo Version de 64 bits generada: dist\ReadQR_x64.exe
)

echo.
echo ----------------------------------------
echo Generando version de 32 bits...
echo ----------------------------------------
%PYTHON32% -m PyInstaller --onefile --windowed --name=ReadQR_x32 --icon=NONE ReadQr.py
if errorlevel 1 (
    echo ERROR: No se pudo generar la version de 32 bits
    echo Verifique que Python 32-bit este instalado
) else (
    echo Version de 32 bits generada: dist\ReadQR_x32.exe
)

echo.
echo ========================================
echo Proceso completado
echo ========================================
echo.
echo Archivos generados:
if exist dist\ReadQR_x64.exe echo   [OK] dist\ReadQR_x64.exe (64 bits)
if exist dist\ReadQR_x32.exe echo   [OK] dist\ReadQR_x32.exe (32 bits)
echo.
echo DISTRIBUCION:
echo   - Para Windows 64 bits: usar ReadQR_x64.exe
echo   - Para Windows 32 bits: usar ReadQR_x32.exe
echo   - La version de 32 bits funciona en ambos sistemas
echo.
pause
