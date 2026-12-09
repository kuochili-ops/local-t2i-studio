# 在地 AI 文字／參考圖生圖工作站（Local T2I Studio）

單檔靜態網頁前端，搭配本機 `stable-diffusion.cpp`（`sd-server.exe` + SD-Turbo + Intel UHD Vulkan 加速）進行離線文字生圖與圖生圖重繪。

## 線上使用（GitHub Pages）
- 網址：`https://kuochili-ops.github.io/local-t2i-studio/`
- 需同時在本機啟動 `sd-server.exe`（並開啟 `--cors-origins "*,null,https://kuochili-ops.github.io"`），網頁會自動連線至 `http://127.0.0.1:1234`。

## 本機使用方式
1. 雙擊桌面上的 **`啟動本機生圖伺服器.bat`**：
   - 若本機伺服器尚未啟動，會自動啟動 `sd-server.exe` 並於就緒後開啟瀏覽器。
   - 若伺服器已在執行，會直接開啟瀏覽器而不重複啟動。
2. 確認右上角狀態燈為綠燈「已連線」，即可輸入中文或英文提示詞生圖，或上傳參考照片進行圖生圖重繪。

## 功能特色
- **中文輸入支援**：內建自動中翻英（可開關），並即時顯示實際送出的英文提示詞
- **參考照片上傳（圖生圖）**：支援點擊選圖、拖曳圖片、`Ctrl+V` 貼上剪貼簿截圖、調整變化強度（Strength），並可將生成圖一鍵設為下一輪參考圖
- **單一 HTML 檔零相依套件**：支援本機開啟與 GitHub Pages 託管
- **自動偵測連線與進階參數**：尺寸、步數、CFG Scale、Seed、負向提示詞、PNG 下載與本次生成縮圖紀錄
