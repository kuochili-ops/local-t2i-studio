@echo off
title Local AI Text-to-Image Server (SD-Turbo + Vulkan)

set "PORT=1234"
set "URL=http://127.0.0.1:%PORT%"
set "SERVER_EXE=%USERPROFILE%\.gemini\antigravity\scratch\local-t2i-benchmark\bin-vulkan\sd-server.exe"
set "MODEL_FILE=%USERPROFILE%\.gemini\antigravity\scratch\local-t2i-benchmark\models\sd_turbo.safetensors"
set "HTML_FILE=%USERPROFILE%\.gemini\antigravity\scratch\local-t2i-studio\index.html"

powershell -NoProfile -Command "try { $c = New-Object Net.Sockets.TcpClient('127.0.0.1', %PORT%); $c.Close(); exit 0 } catch { exit 1 }"
if %errorlevel%==0 (
  echo Server is already running on %URL%. Opening browser...
  start "" "%URL%"
  exit /b 0
)

echo ========================================================
echo   Local AI Text-to-Image Server (SD-Turbo + Vulkan)
echo   URL : %URL%
echo   Keep this window open while generating images.
echo ========================================================
echo.

if not exist "%SERVER_EXE%" (
  echo [ERROR] sd-server.exe not found: %SERVER_EXE%
  pause
  exit /b 1
)

if not exist "%MODEL_FILE%" (
  echo [ERROR] Model file not found: %MODEL_FILE%
  pause
  exit /b 1
)

echo Starting server and waiting for port %PORT% to be ready...
start "" /b powershell -NoProfile -Command "for ($i = 0; $i -lt 60; $i++) { try { $c = New-Object Net.Sockets.TcpClient('127.0.0.1', %PORT%); $c.Close(); Start-Process '%URL%'; break } catch { Start-Sleep -Milliseconds 500 } }"

"%SERVER_EXE%" --listen-ip 127.0.0.1 --listen-port %PORT% --cors-origins "*,null,https://kuochili-ops.github.io" --serve-html-path "%HTML_FILE%" -m "%MODEL_FILE%" --backend te=cpu,diffusion=Vulkan0,vae=Vulkan0 --type q8_0 --steps 4 --cfg-scale 1.0 --sampling-method euler_a

pause
