# 在地 AI 文字生圖工作站（Local T2I Studio）

單檔靜態網頁前端，搭配本機 `stable-diffusion.cpp`（`sd-server.exe` + SD-Turbo + Intel UHD Vulkan 加速）進行離線文字生成圖片。

## 線上使用（GitHub Pages）
- 網址：`https://kuochili-ops.github.io/local-t2i-studio/`
- 需同時在本機啟動 `sd-server.exe`（並開啟 `--cors-origins "null,https://kuochili-ops.github.io"`），網頁會自動連線至 `http://127.0.0.1:1234`。

## 本機使用方式
1. 雙擊桌面上的 **`啟動本機生圖伺服器.bat`** 啟動本機推論伺服器。
2. 開啟桌面上的 **`AI文字生圖.html`**（或直接開啟上方 GitHub Pages 網址）。
3. 確認右上角狀態燈轉為綠燈「已連線」，輸入提示詞並點擊「開始生成圖片」。

## 功能特色
- 單一 HTML 檔零相依套件，支援離線本機開啟與 GitHub Pages 託管
- 自動偵測本機 `sd-server` 連線狀態
- 支援自訂圖片尺寸、推論步數、CFG Scale、Seed 與負向提示詞
- 支援自訂 OpenAI 相容生圖端點與 API Key（僅存於瀏覽器 `localStorage`）
- 內建生成計時器、PNG 下載與本次生成縮圖紀錄
