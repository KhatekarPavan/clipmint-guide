# ClipMint — Free YouTube Converter Architecture & Setup Guide

A step-by-step, **100% Free ($0)** guide documenting how to build, design, deploy, and troubleshoot **ClipMint** — a clean, ad-free YouTube to MP4, MP3 & HD Thumbnail web studio.

> **Privacy & Security Notice:** This public repository contains documentation, architecture notes, troubleshooting steps, and generic helper scripts only. It contains **zero API keys, tokens, passwords, emails, or personal URLs**. Application source code is kept in a separate private repository.

---

## Architecture Overview

```mermaid
flowchart LR
    U["User (Phone / Desktop)"] --> F["Static Frontend\n(Netlify Free Tier - 24/7)"]
    F -->|"Metadata Preview & Thumbnails"| YT1["YouTube oEmbed / Thumbnail CDN\n(No Backend Needed)"]
    F -->|"MP4 / MP3 Download"| T["Cloudflare Tunnel\n(Free HTTPS Bridge)"]
    T --> B["FastAPI + yt-dlp + ffmpeg\n(Local Home PC)"]
    B --> YT2["YouTube\n(Residential IP - No Bot Check)"]
```

### What Stays Online vs What Stops?

| Component | Where It Runs | Cost | When Your PC Is OFF |
| --- | --- | --- | --- |
| **Frontend UI** (`index.html`, `styles.css`, `app.js`) | Netlify Free Starter | $0 | Stays live 24/7 |
| **Video Preview & Info (`oEmbed`)** | User's Browser | $0 | Works 24/7 |
| **HD Thumbnail Downloads** | User's Browser | $0 | Works 24/7 |
| **MP4 / MP3 Conversion (`uvicorn` + `yt-dlp` + `ffmpeg`)** | Your PC (via Cloudflare Tunnel) | $0 | Paused until scripts are started |
| **Cloud Backend Option (Render Docker)** | Render Free Web Service | $0 | Sleeps after 15m; datacenter IPs are often rate-limited by YouTube |

---

## Repository Structure

```text
clipmint-guide/
├── README.md                        # Complete architecture, workflow & quickstart (English)
├── docs/
│   ├── DEPLOY_STEPS.md              # Step-by-step free build & deployment instructions
│   └── TROUBLESHOOTING.md           # Real errors encountered & proven fixes
└── scripts/
    ├── start-clipmint-backend.ps1   # 1-click launcher (FastAPI + Cloudflare Tunnel)
    └── stop-clipmint-backend.ps1    # 1-click stopper (stops both services cleanly)
```

---

## Summary of Build Steps

1. **Static Frontend:** Created `index.html`, `styles.css`, and `app.js` using pure HTML, CSS, and JavaScript (zero build step, fast load time).
2. **Modern UI Design:** Added a floating glass header, subtle aurora backdrop, Dark/Light theme toggle, and responsive mobile layout.
3. **SEO & Sharing Metadata:** Added meta description, keywords, Open Graph tags, Twitter Card tags, JSON-LD (`WebApplication`), `robots.txt`, and `manifest.json` (PWA support).
4. **Backend Service:** Built a Python `FastAPI` + `yt-dlp` + `ffmpeg` server with `/api/health`, `/api/info`, and `/api/download`, plus a `Dockerfile`.
5. **Private Source Repository:** Kept all application source code in a private GitHub repository.
6. **Free Static Hosting:** Published the frontend using **Netlify Drop (Free Starter)** — zero credit card required.
7. **Cloud Backend Evaluation:** Deployed the Docker backend on **Render.com (Free)** and discovered that YouTube blocks shared datacenter IPs with `Sign in to confirm you're not a bot`.
8. **Root Cause Verification:** Tested the exact same video URL from a residential home IP using `yt-dlp` — it resolved instantly with zero bot-check errors.
9. **Cloudflare Tunnel Fix:** Installed `cloudflared` and bridged the local backend over a free `https://<your-tunnel>.trycloudflare.com` URL connected to the Netlify frontend.
10. **UI Polish:** Replaced developer status text with clean user-facing copy (`Free · No Ads · Ready to Convert`).

---

## How to Start & Stop Backend Services

### Start (Enable MP4 / MP3 Downloads)
Run `scripts/start-clipmint-backend.ps1` in PowerShell:
```powershell
.\scripts\start-clipmint-backend.ps1
```
- Starts **FastAPI (`uvicorn`)** on `http://127.0.0.1:8000`.
- Starts **Cloudflare Tunnel (`cloudflared`)** and prints a free `https://<random>.trycloudflare.com` URL.
- If the generated tunnel URL changes after a restart, paste the new URL into your site's **Settings -> Backend URL -> Test Connection -> Save** (or update `DEFAULT_API_URL` in `app.js` and redeploy).

### Stop (Turn Off Background Services)
Run `scripts/stop-clipmint-backend.ps1` in PowerShell:
```powershell
.\scripts\stop-clipmint-backend.ps1
```
Or press `Ctrl + C` in both terminal windows.

**What happens when stopped?**
- All local background processes stop immediately (zero CPU/RAM usage).
- The static Netlify frontend remains online 24/7 (video previews and HD thumbnail downloads keep working).
- Re-run `start-clipmint-backend.ps1` anytime you want MP4/MP3 conversion active again.

---

## Free-Tier Checklist ($0 Total)

- **GitHub:** Free plan (private code repo + public guide repo) — **$0**
- **Netlify:** Free Starter plan (no credit card required) — **$0**
- **Render.com:** Free Web Service (no credit card required) — **$0**
- **Cloudflare Tunnel (`cloudflared`):** Quick Tunnel (no credit card required) — **$0**

---

## Discoverability & SEO Tips

1. **Google Search Console:** Submit your live `https://<your-site>.netlify.app` URL under **URL prefix** and verify with the HTML meta tag.
2. **Short Video Demos:** Share a brief screen-recording demo highlighting ad-free video/audio preview and HD thumbnail downloads.
3. **Custom Free Subdomain:** Rename the default Netlify project subdomain from **Project configuration -> Change project name**.

---

## Documentation

- [docs/DEPLOY_STEPS.md](docs/DEPLOY_STEPS.md) — Exact reproducible setup & deployment commands
- [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) — Common errors & proven fixes

---

## Security & Legal Notes

- Never commit API keys, secrets, cookies, or personal tokens to any repository.
- Third-party OAuth integrations (such as Netlify or Render) never receive your GitHub password and can be revoked anytime from **GitHub -> Settings -> Applications**.
- Only download content you own, have explicit permission to save, or that is licensed under Creative Commons / public domain. Always respect platform Terms of Service.


