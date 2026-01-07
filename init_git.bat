@echo off
echo ========================================
echo INICIALIZAR REPOSITORIO GIT
echo ========================================
echo.

REM Verificar si Git está instalado
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Git no esta instalado
    echo.
    echo Por favor instale Git desde:
    echo https://git-scm.com/download/win
    echo.
    echo Despues de instalar, cierre y vuelva a abrir este terminal
    pause
    exit /b 1
)

echo Git detectado. Inicializando repositorio...
echo.

REM Inicializar repositorio
git init

REM Configurar usuario (ajustar según necesidad)
echo.
echo Configurando usuario Git...
set /p USERNAME="Ingrese su nombre de usuario Git: "
set /p EMAIL="Ingrese su email Git: "

git config user.name "%USERNAME%"
git config user.email "%EMAIL%"

REM Agregar todos los archivos
echo.
echo Agregando archivos al repositorio...
git add .

REM Hacer commit inicial
echo.
echo Creando commit inicial...
git commit -m "Initial commit - Lector QR AFIP v1.0"

echo.
echo ========================================
echo Repositorio inicializado exitosamente
echo ========================================
echo.
echo Proximos pasos:
echo.
echo 1. Crear repositorio en GitHub:
echo    https://github.com/new
echo.
echo 2. Conectar repositorio local con GitHub:
echo    git remote add origin https://github.com/tu-usuario/ReadQrBit.git
echo.
echo 3. Subir el codigo:
echo    git branch -M main
echo    git push -u origin main
echo.
pause
