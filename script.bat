@echo off
title Asistente Git - Adrian6001
chcp 65001 >nul
cls

:: Colores: fondo negro, texto cyan
color 0B

:MENU
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║         ASISTENTE GIT - GITHUB           ║
echo  ║              by Adrian6001               ║
echo  ╚══════════════════════════════════════════╝
echo.
echo  [1] Configurar e inicializar repositorio
echo  [2] Subir cambios (add + commit + push)
echo  [3] Ver estado del repositorio
echo  [4] Ver historial de commits
echo  [5] Cambiar rama
echo  [6] Salir
echo.
set /p opcion=" Elige una opcion: "

if "%opcion%"=="1" goto CONFIGURAR
if "%opcion%"=="2" goto SUBIR
if "%opcion%"=="3" goto ESTADO
if "%opcion%"=="4" goto HISTORIAL
if "%opcion%"=="5" goto RAMA
if "%opcion%"=="6" goto SALIR

echo  [!] Opcion invalida. Intenta de nuevo.
timeout /t 2 >nul
goto MENU

:: ─────────────────────────────────────────
:CONFIGURAR
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║         CONFIGURAR REPOSITORIO           ║
echo  ╚══════════════════════════════════════════╝
echo.
set "usuario_default=ADRIAN6001"
set /p correo=" Gmail de GitHub: "
set /p usuario=" Usuario [%usuario_default%]: "
if "%usuario%"=="" set "usuario=%usuario_default%"
set /p url=" URL del repositorio: "

git config --local user.email "%correo%"
git config --local user.name "%usuario%"

if not exist .git (
    echo.
    echo  [INFO] Inicializando repositorio...
    git init
    git remote add origin %url%
    git branch -M main
    echo  [OK] Repositorio configurado con exito.
) else (
    echo.
    echo  [INFO] Repositorio ya inicializado.
    echo  [INFO] Actualizando remote origin...
    git remote set-url origin %url%
)
echo.
pause
goto MENU

:: ─────────────────────────────────────────
:SUBIR
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║           SUBIR CAMBIOS                  ║
echo  ╚══════════════════════════════════════════╝
echo.
git status
echo.
set /p mensaje=" Mensaje del commit: "
echo.
echo  [INFO] Ejecutando git add...
git add .
echo  [INFO] Creando commit...
git commit -m "%mensaje%"
echo  [INFO] Haciendo push...
git push -u origin main
echo.
echo  [OK] ¡Cambios subidos correctamente!
echo.
pause
goto MENU

:: ─────────────────────────────────────────
:ESTADO
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║          ESTADO DEL REPOSITORIO          ║
echo  ╚══════════════════════════════════════════╝
echo.
git status
echo.
pause
goto MENU

:: ─────────────────────────────────────────
:HISTORIAL
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║          HISTORIAL DE COMMITS            ║
echo  ╚══════════════════════════════════════════╝
echo.
git log --oneline --graph --decorate --all
echo.
pause
goto MENU

:: ─────────────────────────────────────────
:RAMA
cls
echo.
echo  ╔══════════════════════════════════════════╗
echo  ║             CAMBIAR DE RAMA              ║
echo  ╚══════════════════════════════════════════╝
echo.
echo  Ramas disponibles:
git branch -a
echo.
set /p rama=" Nombre de la rama: "
git checkout %rama%
echo.
pause
goto MENU

:: ─────────────────────────────────────────
:SALIR
cls
echo.
echo  ¡Hasta luego, Adrian! Sigue programando 🚀
echo.
timeout /t 2 >nul
exit