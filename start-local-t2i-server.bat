@echo off
chcp 65001 >nul
title 在地 AI 文字生圖伺服器 (SD-Turbo + Vulkan)

set "SERVER_EXE=%USERPROFILE%\.gemini\antigravity\scratch\local-t2i-benchmark\bin-vulkan\sd-server.exe"
set "MODEL_FILE=%USERPROFILE%\.gemini\antigravity\scratch\local-t2i-benchmark\models\sd_turbo.safetensors"

echo ========================================================
echo   在地 AI 文字生圖伺服器 (stable-diffusion.cpp Vulkan)
echo ========================================================
echo   監聽位址 : http://127.0.0.1:1234
echo   允許來源 : 本機桌面 HTML (null) 與 GitHub Pages
echo   硬體配置 : CLIP=CPU, Diffusion+VAE=Intel UHD (Vulkan0)
echo ========================================================
echo.

if not exist "%SERVER_EXE%" (
  echo [錯誤] 找不到 sd-server.exe：%SERVER_EXE%
  pause
  exit /b 1
)

if not exist "%MODEL_FILE%" (
  echo [錯誤] 找不到模型檔：%MODEL_FILE%
  pause
  exit /b 1
)

echo 啟動中，請保持此視窗開啟（關閉視窗即停止伺服器）...
echo 啟動後請開啟桌面「AI文字生圖.html」或 GitHub Pages 網址開始生圖。
echo.

"%SERVER_EXE%" ^
  --listen-ip 127.0.0.1 ^
  --listen-port 1234 ^
  --cors-origins "null,https://kuochili-ops.github.io" ^
  -m "%MODEL_FILE%" ^
  --backend te=cpu,diffusion=Vulkan0,vae=Vulkan0 ^
  --type q8_0 ^
  --steps 4 ^
  --cfg-scale 1.0 ^
  --sampling-method euler_a

pause
