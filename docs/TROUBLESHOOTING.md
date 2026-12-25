# Troubleshooting Guide — Real Errors & Proven Fixes

## 1. `ERROR: [youtube] ... Sign in to confirm you're not a bot.`
- **Where it happens:** Render.com, Railway, Koyeb, Heroku, or other free cloud hosting providers.
- **Why it happens:** YouTube blocks shared **datacenter IPs** used by cloud servers. Your code is NOT broken.
- **How to prove it:** Run the same video URL locally on your PC:
  ```powershell
  python -m yt_dlp --skip-download --print "%(title)s | %(duration)s" "https://www.youtube.com/shorts/<VIDEO_ID>"
  ```
- **Proven Free Fix:** Run the FastAPI + `yt-dlp` backend on your **home PC** (residential IP) and expose it securely via **Cloudflare Tunnel** (`cloudflared tunnel --url http://127.0.0.1:8000`).

---

## 2. `trycloudflare.com` URL Changes After PC Restart
- **Why:** Quick Tunnels generate a new random `https://*.trycloudflare.com` URL every time `cloudflared` restarts.
- **Quick Fix:** Copy the new URL shown in the `cloudflared` terminal and either:
  - Paste it inside ClipMint's **⚙️ Settings → Backend URL → Save**, OR
  - Update `DEFAULT_API_URL` in `app.js`, rebuild `clipmint-yt.zip`, and drop it onto Netlify.
- **Permanent Fix (Free):** Create a free Cloudflare account and set up a **Named Tunnel** linked to your domain so the URL never changes.

---

## 3. Site Still Shows Old Text / Old Backend After Updating Netlify
- **Why:** Browser caching on mobile or desktop.
- **Fix:**
  - Hard refresh on PC: `Ctrl + Shift + R`
  - On phone: pull down to refresh, close & reopen tab, or open in Incognito/Private tab.
  - Also clear old saved value in **Settings → Reset** if a browser previously saved an old custom API URL in `localStorage`.

---

## 4. `ffmpeg is required on the server for MP3 conversion.`
- **Why:** `ffmpeg` is missing or not in your system `PATH`.
- **Fix (Windows):**
  ```powershell
  winget install --id Gyan.FFmpeg
  ```
  Restart your terminal and confirm:
  ```powershell
  Invoke-RestMethod -Uri "http://127.0.0.1:8000/api/health"
  # "ffmpeg": true
  ```

---

## 5. GitHub OAuth Popup Doesn't Complete in Embedded Webview Browsers
- **Why:** Embedded webviews sometimes set `window.opener` to `null`, preventing OAuth callback popups from notifying the parent tab.
- **Fix:** Either complete GitHub linking in a normal desktop browser (Chrome / Edge), OR use **Netlify Drop** with a `.zip` file containing your frontend files.

---

## 6. `git push` Fails with `User canceled device code authentication`
- **Fix:**
  - Re-run `git push -u origin main` in a normal interactive PowerShell window and complete the Git Credential Manager browser sign-in, OR
  - Upload files directly through GitHub's web uploader (`Add file → Upload files`).

---

## 7. Render Free Server Is Slow on First Request (30–50 Seconds)
- **Why:** Render Free services automatically sleep after 15 minutes of inactivity.
- **Fix:** Wait 30–50 seconds for the first request to wake it up, or use an uptime pinger on `/api/health` (note: YouTube's bot-check on Render IP still applies).

---

## 8. `Backend unreachable` When Using `http://127.0.0.1:8000` on an `https://` Site
- **Why:** Modern browsers block **Mixed Content** (an `https://` Netlify page calling an insecure `http://` localhost URL).
- **Fix:** Always use an `https://` backend URL (like Cloudflare Tunnel `https://*.trycloudflare.com`), or open your frontend locally over `http://127.0.0.1:5500`.

---

## 9. How to Stop Everything Cleanly
Run `scripts/stop-clipmint-backend.ps1` or close both terminal windows (`uvicorn` and `cloudflared`).
- Your PC stops running all background services immediately.
- Your Netlify frontend stays live 24/7 (previews + HD thumbnail downloads continue working).
