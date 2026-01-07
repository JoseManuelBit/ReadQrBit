@echo off
echo ========================================
echo INSTALACION DE DEPENDENCIAS
echo Lector de Codigos QR - AFIP
echo ========================================
echo.

echo Verificando Python...
python --version
if errorlevel 1 (
    echo ERROR: Python no esta instalado
    echo Por favor instale Python desde https://www.python.org/
    pause
    exit /b 1
)

echo.
echo Instalando PyInstaller...
pip install pyinstaller

echo.
echo ========================================
echo Instalacion completada
echo ========================================
echo.
echo Ya puede ejecutar build_exe.bat para generar el .exe
pause
