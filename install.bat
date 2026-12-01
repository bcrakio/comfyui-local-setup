@echo off
title Instalador local de ComfyUI
echo ==========================================
echo  Instalador local de ComfyUI (CPU/Iris Xe)
echo ==========================================
echo.
echo Este script descargara ComfyUI Portable y lo dejara listo para usar.
echo No se subira ninguna imagen a Internet.
echo.

where powershell >nul 2>nul
if errorlevel 1 (
  echo PowerShell no esta disponible. Instalalo desde Microsoft Store o usa Windows 10/11 actualizado.
  pause
  exit /b 1
)

set "ZIP=comfyui_windows_portable_nvidia.7z"
set "URL=https://github.com/comfyanonymous/ComfyUI/releases/latest/download/comfyui_windows_portable_nvidia.7z"

echo Descargando ComfyUI Portable...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%URL%' -OutFile '%ZIP%'"
if errorlevel 1 (
  echo Error al descargar. Comprueba tu conexion o descargalo manualmente desde:
  echo https://github.com/comfyanonymous/ComfyUI/releases
  pause
  exit /b 1
)

echo Extrayendo...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path '%ZIP%' -DestinationPath '.' -Force"
if errorlevel 1 (
  echo Error al extraer. Es posible que necesites 7-Zip instalado.
  echo Descarga 7-Zip desde https://www.7-zip.org/
  pause
  exit /b 1
)

echo Limpiando archivo temporal...
del "%ZIP%" >nul 2>nul

echo.
echo Instalacion completada.
echo Para iniciar ComfyUI en modo CPU/Iris Xe, ejecuta:
echo   run_cpu.bat
echo dentro de la carpeta ComfyUI_windows_portable.
echo.
echo Luego abre en el navegador:
echo   http://127.0.0.1:8188
echo.
pause
