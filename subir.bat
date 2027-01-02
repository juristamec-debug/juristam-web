@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo  Cambios pendientes:
echo  -------------------
git status --short
echo.

git diff --quiet && git diff --cached --quiet
if %errorlevel%==0 (
  echo  No hay nada que subir.
  echo.
  pause
  exit /b 0
)

set "MSG="
set /p "MSG=Mensaje del commit (Enter = automatico): "
if "%MSG%"=="" (
  for /f "tokens=1-3 delims=/-. " %%a in ("%date%") do set "HOY=%%c-%%b-%%a"
  set "MSG=Actualizacion del sitio %HOY%"
)

echo.
git add -A
git commit -m "%MSG%"
if errorlevel 1 (
  echo.
  echo  *** El commit fallo. No se subio nada. ***
  echo.
  pause
  exit /b 1
)

git push
if errorlevel 1 (
  echo.
  echo  *** El push fallo. El commit quedo hecho en local. ***
  echo  Revisa tu conexion o tus credenciales de GitHub y vuelve a ejecutar.
  echo.
  pause
  exit /b 1
)

echo.
echo  Listo. Subido a GitHub.
echo  GitHub Pages tarda 1-2 minutos en publicar el cambio.
echo.
pause
