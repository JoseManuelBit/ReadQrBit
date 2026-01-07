@echo off
echo ========================================
echo VERIFICADOR DE ARQUITECTURA
echo ========================================
echo.

echo Detectando arquitectura de Python instalado...
echo.

python -c "import platform, sys; print('Python Version:', sys.version); print('Arquitectura:', platform.architecture()[0]); print('Sistema:', platform.system(), platform.release()); print('Procesador:', platform.machine())"

echo.
echo ========================================
echo RECOMENDACIONES
echo ========================================
echo.

python -c "import platform; arch = platform.architecture()[0]; print('Arquitectura detectada: ' + arch); print(''); print('Para MAXIMA COMPATIBILIDAD (32 y 64 bits):'); print('  - Necesita Python 32-bit'); print('  - El .exe generado funcionara en TODOS los Windows'); print(''); print('Arquitectura actual: ' + arch); print(''); print('Si tiene 64-bit y necesita 32-bit:'); print('  1. Descargar Python 32-bit de python.org'); print('  2. Instalar en ruta personalizada (ej: C:\\Python312-32)'); print('  3. Usar: C:\\Python312-32\\python.exe -m PyInstaller ...')"

echo.
echo ========================================
echo VERIFICACION DE PYINSTALLER
echo ========================================
echo.

python -c "try: import PyInstaller; print('PyInstaller: INSTALADO'); print('Version:', PyInstaller.__version__); except: print('PyInstaller: NO INSTALADO'); print('Ejecute: pip install pyinstaller')"

echo.
pause
