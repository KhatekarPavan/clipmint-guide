# Exact Deployment Steps (Free of Cost — ₹0)

## 1. Local Prerequisites (Windows)
- **Python 3.10+** (`python --version`)
- **FFmpeg** (required for MP3 extraction and 1080p/4K MP4 merging)
- **Git** (`git --version`)
- **cloudflared** (installed via winget):
  ```powershell
  winget install --id Cloudflare.cloudflared --accept-source-agreements --accept-package-agreements
  ```

## 2. Backend Setup (FastAPI + yt-dlp)
```powershell
cd path\to\clipmint-yt\backend
python -m pip install -r requirements.txt
python -m uvicorn server:app --host 127.0.0.1 --port 8000
```
Verify health:
```powershell
Invoke-RestMethod -Uri "http://127.0.0.1:8000/api/health"
# Expected: {"status":"ok","service":"ClipMint API","ffmpeg":true}
```

## 3. Free Public HTTPS Tunnel (No Bot Check!)
```powershell
& "C:\Program Files (x86)\cloudflared\cloudflared.exe" tunnel --url http://127.0.0.1:8000 --no-autoupdate
```
Copy the printed `https://<random-words>.trycloudflare.com` URL.

Verify both health and real YouTube metadata through the tunnel:
```powershell
$url = "https://<your-tunnel>.trycloudflare.com"
Invoke-RestMethod -Uri "$url/api/health"
Invoke-RestMethod -Uri "$url/api/info" -Method Post -ContentType "application/json" -Body '{"url":"https://www.youtube.com/shorts/<VIDEO_ID>"}'
```

## 4. Connect Tunnel URL to Frontend
In `app.js`, update:
```javascript
const DEFAULT_API_URL = "https://<your-tunnel>.trycloudflare.com";
```
Check syntax before uploading:
```powershell
node --check app.js
```

## 5. Free Frontend Publish (Netlify Drop)
1. Create a `.zip` containing only the public frontend files:
   - `index.html`
   - `styles.css`
   - `app.js`
   - `manifest.json`
   - `robots.txt`
   ```powershell
   Compress-Archive -Path index.html,styles.css,app.js,manifest.json,robots.txt -DestinationPath clipmint-yt.zip -Force
   ```
2. Open [https://app.netlify.com](https://app.netlify.com) (Free Starter plan — no card required).
3. Drag and drop `clipmint-yt.zip` into **Drop files to deploy**.
4. To update an existing site later, open **Project → Deploys → Drop new files → Publish new version**.

## 6. Optional: Keeping Code Private on GitHub
- Free **GitHub Pages** only supports **Public** repos.
- To keep your source code **Private**, push code to a Private GitHub repo and publish the frontend on **Netlify** or **Cloudflare Pages** (both allow free hosting while your GitHub repo stays Private).

## 7. Optional: Render.com Free Docker Backend
1. In Render Dashboard → **New + → Web Service** → select your repo.
2. Settings:
   - **Root Directory:** `backend`
   - **Runtime:** `Docker`
   - **Instance Type:** `Free` (`$0/month`)
3. Note: Free cloud datacenter IPs are frequently rate-limited or blocked by YouTube (`Sign in to confirm you're not a bot`), so the **Cloudflare Tunnel + Home IP** method is much more reliable.
