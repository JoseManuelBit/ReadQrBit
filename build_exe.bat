@echo off
echo ========================================
echo Generando ejecutable ReadQR.exe
echo ========================================
echo.

REM Detectar arquitectura de Python
python -c "import platform; print(platform.architecture()[0])" > temp_arch.txt
set /p ARCH=<temp_arch.txt
del temp_arch.txt

echo Arquitectura detectada: %ARCH%
echo.

REM Generar ejecutable con nombre según arquitectura
if "%ARCH%"=="64bit" (
    echo Generando ReadQR_x64.exe...
    pyinstaller --onefile --windowed --name=ReadQR_x64 --icon=NONE ReadQr.py
    echo.
    echo Copiando tambien como ReadQR.exe...
    copy /Y dist\ReadQR_x64.exe dist\ReadQR.exe
) else (
    echo Generando ReadQR_x32.exe...
    pyinstaller --onefile --windowed --name=ReadQR_x32 --icon=NONE ReadQr.py
    echo.
    echo Copiando tambien como ReadQR.exe...
    copy /Y dist\ReadQR_x32.exe dist\ReadQR.exe
)

echo.
echo ========================================
echo Proceso completado
echo ========================================
echo Archivos generados en la carpeta 'dist':
dir dist\ReadQR*.exe /B
echo.
echo NOTA: Para generar la version de 32 bits, necesita Python 32-bit
echo       Para generar la version de 64 bits, necesita Python 64-bit
echo.
pause
