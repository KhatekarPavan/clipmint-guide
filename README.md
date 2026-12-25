# ClipMint — Complete Free YouTube Converter Build & Setup Guide

A step-by-step, **100% Free (₹0)** guide documenting how we built, designed, deployed, and troubleshot **ClipMint** — a clean, ad-free YouTube to MP4, MP3 & HD Thumbnail web studio with English + मराठी support.

> **Important:** This repository contains documentation, architecture notes, troubleshooting steps, and helper scripts only. The app source code can remain safely in your **Private** repository.

---

## 🏗️ Architecture (How It Works)

```mermaid
flowchart LR
    U["User (Phone / PC)"] --> F["Netlify Frontend\n(24/7 Free Static Hosting)"]
    F -->|"Metadata Preview & Thumbnails"| YT1["YouTube oEmbed / i.ytimg.com\n(No Backend Needed)"]
    F -->|"MP4 / MP3 Download"| T["Cloudflare Tunnel\n(Free HTTPS Bridge)"]
    T --> B["FastAPI + yt-dlp + ffmpeg\n(Runs on Home PC)"]
    B --> YT2["YouTube\n(Residential Home IP = No Bot Check)"]
```

### What Stays Online vs What Stops?

| Component | Where It Runs | Cost | When Your PC Is OFF |
| --- | --- | --- | --- |
| **Frontend UI** (`index.html`, `styles.css`, `app.js`) | Netlify Free Starter | ₹0 | ✅ **Stays LIVE 24/7** |
| **Video Preview & Info (`oEmbed`)** | User's Browser | ₹0 | ✅ **Works 24/7** |
| **HD Thumbnail Downloads** | User's Browser | ₹0 | ✅ **Works 24/7** |
| **MP4 / MP3 Conversion (`uvicorn` + `yt-dlp` + `ffmpeg`)** | Your PC (via Cloudflare Tunnel) | ₹0 | ⏸️ **Paused until PC & scripts start** |
| **Cloud Backend Backup (Render Docker)** | Render Free Web Service | ₹0 | 💤 Sleeps after 15m; often blocked by YouTube bot-check |

---

## 📁 Repository Structure

```text
clipmint-guide/
├── README.md                        # Complete step-by-step overview & quickstart (Marathi + English)
├── docs/
│   ├── DEPLOY_STEPS.md              # Exact build & free deployment steps performed
│   └── TROUBLESHOOTING.md           # Every error we hit & how we fixed it
└── scripts/
    ├── start-clipmint-backend.ps1   # 1-click launcher (FastAPI + Cloudflare Tunnel)
    └── stop-clipmint-backend.ps1    # 1-click stopper (stops both services cleanly)
```

---

## ✅ आपण केलेल्या सर्व पायऱ्या (Summary of What We Did)

1. **Frontend तयार केले:** `index.html`, `styles.css`, `app.js` — pure HTML/CSS/JS (no build step, super fast).
2. **2035 पॉश UI डिझाईन:** Floating glass header, aurora mesh backdrop, Dark/Light theme toggle, आणि **English ↔ मराठी** भाषा स्विच.
3. **SEO आणि शेअरिंग Upgrades:** Meta description, keywords, Open Graph (WhatsApp/Telegram/Facebook preview), Twitter Card, JSON-LD (`WebApplication`), `robots.txt`, आणि `manifest.json` (PWA).
4. **Backend तयार केले:** Python `FastAPI` + `yt-dlp` + `ffmpeg` (`/api/health`, `/api/info`, `/api/download`) आणि `Dockerfile`.
5. **Private GitHub Repo:** मूळ कोड सुरक्षित ठेवण्यासाठी **Private** repository मध्ये अपलोड केला.
6. **Netlify वर मोफत Live:** `clipmint-yt.zip` द्वारे **Netlify Drop (Free Starter)** वर पब्लिश केले — कोणतेही कार्ड नाही, ₹0 खर्च.
7. **Render.com Free Docker Deploy:** `backend/` फोल्डर Render वर Free (`$0/month`) प्लॅनवर डिप्लॉय केले — पण टेस्ट करताना YouTube चा `Sign in to confirm you're not a bot` एरर आला.
8. **Root Cause शोधून Fix केले:** तीच YouTube Short लिंक घरच्या PC वरच्या इंटरनेटवरून चालवून तपासली — ती एका सेकंदात चालली! त्यामुळे **Render चा datacenter IP ब्लॉक झाल्याचे** सिद्ध झाले.
9. **Cloudflare Tunnel (`cloudflared`) लावला:** मोफत `cloudflared` इन्स्टॉल करून घरच्या बॅकएंडला सुरक्षित `https://*.trycloudflare.com` लिंकने Netlify साईटला जोडले — कोणताही bot-check एरर नाही!
10. **Status Pill Polish केले:** टेक्निकल वाक्याऐवजी `Free · No Ads · Ready to Convert` / `मोफत · जाहिरातमुक्त · डाउनलोडसाठी तयार` असे स्वच्छ लेबल लावले.

---

## ▶️ बॅकएंड कसा चालू करायचा (Start) आणि बंद करायचा (Stop)?

### 1. चालू करण्यासाठी (Start)
PowerShell मध्ये `scripts/start-clipmint-backend.ps1` चालवा:
```powershell
.\scripts\start-clipmint-backend.ps1
```
- पहिल्या टर्मिनलमध्ये **FastAPI (`uvicorn`)** `http://127.0.0.1:8000` वर सुरू होईल.
- दुसऱ्या टर्मिनलमध्ये **Cloudflare Tunnel (`cloudflared`)** सुरू होईल आणि तुम्हाला `https://<random>.trycloudflare.com` अशी लिंक दिसेल.
- ती लिंक बदलल्यास वेबसाईटच्या **⚙️ Settings → Backend URL** मध्ये पेस्ट करून **Test Connection → Save** करा (किंवा `app.js` मध्ये `DEFAULT_API_URL` अपडेट करून Netlify वर पुन्हा drop करा).

### 2. बंद करण्यासाठी (Stop)
जेव्हा तुम्हाला सर्व्हिस बंद करायची असेल:
```powershell
.\scripts\stop-clipmint-backend.ps1
```
किंवा दोन्ही टर्मिनल विंडोजमध्ये `Ctrl + C` दाबून विंडो बंद करा.

> **बंद केल्यावर काय होते?**
> - तुमच्या PC वर कोणताही बॅकग्राउंड प्रोसेस किंवा CPU/RAM वापर राहणार नाही.
> - तुमची **Netlify वेबसाईट तशीच लाईव्ह राहील** (प्रिव्ह्यू व HD थंबनेल डाउनलोड चालू राहतात).
> - पुन्हा **MP4 / MP3 डाउनलोड** हवे तेव्हा फक्त `start-clipmint-backend.ps1` चालवा.

---

## 💰 मोफत (₹0) चेकलिस्ट

- **GitHub:** Free Plan (Private code repo + Public guide repo) — **₹0**
- **Netlify:** Free Starter Plan (no credit card required) — **₹0**
- **Render.com:** Free Web Service (no credit card required) — **₹0**
- **Cloudflare Tunnel (`cloudflared`):** Quick Tunnel (no credit card required) — **₹0**

---

## 🚀 SEO आणि लोकांपर्यंत पोहोचवण्याचे मार्ग

1. **Google Search Console:** तुमची लाईव्ह `https://<your-site>.netlify.app` लिंक **URL prefix** मध्ये जोडा आणि HTML meta tag ने verify करा.
2. **Reels / Shorts डेमो:** 15–20 सेकंदाचा *"Ads शिवाय YouTube व्हिडिओ / MP3 / HD थंबनेल डाउनलोड करा!"* असा डेमो बनवा आणि बायोमध्ये लिंक द्या.
3. **WhatsApp / Telegram ग्रुप्स:** जाहिरातमुक्त व मराठी+इंग्रजी टूल म्हणून शेअर करा.
4. **चांगले फ्री नाव:** Netlify → **Project configuration → Change project name** मधून मोफत कस्टम `.netlify.app` नाव ठेवा.

---

## 📚 अधिक माहितीसाठी

- [docs/DEPLOY_STEPS.md](docs/DEPLOY_STEPS.md) — सुरुवातीपासून शेवटपर्यंत सर्व कमांड्स व डिप्लॉय पायऱ्या
- [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) — आलेले सर्व एरर आणि त्यांचे खरे उपाय

---

## 🔒 कायदेशीर आणि सुरक्षा सूचना

- **कधीही पासवर्ड / API key / tokens GitHub मध्ये टाकू नका.**
- OAuth परमिशन देताना (Netlify / Render) तुमचा GitHub पासवर्ड त्यांना मिळत नाही; फक्त निवडलेल्या repo चा read access मिळतो. कधीही **GitHub → Settings → Applications** मधून ती परमिशन काढता येते.
- फक्त स्वतःचे, परवानगी असलेले किंवा Creative Commons / public domain व्हिडिओच डाउनलोड करा.
