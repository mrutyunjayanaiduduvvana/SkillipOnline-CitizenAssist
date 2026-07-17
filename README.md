# 🇮🇳 CitizenAssist AI

**AI-powered guide to Indian Government Schemes — works online AND offline**

> Share one link → anyone opens it → full app runs in their browser. No download. No installation.

---

## 🔗 Live Demo (GitHub Pages)

Once you deploy, your team accesses the app at:

```
https://YOUR-USERNAME.github.io/citizen-assist-ai/citizen-assist/
```

Replace `YOUR-USERNAME` with your actual GitHub username.

---

## 🚀 How to Deploy to GitHub Pages (One-Time Setup)

### Step 1 — Create GitHub Repository
1. Go to **https://github.com** and sign in (or create a free account)
2. Click the **+** button (top right) → **New repository**
3. Name it: `citizen-assist-ai`
4. Set to **Public**
5. Click **Create repository**

### Step 2 — Upload Your Files
1. On your new repository page, click **"uploading an existing file"** link
2. Drag and drop the entire **`citizen-assist`** folder contents
3. Or click **"choose your files"** and select all files inside `citizen-assist/`
4. Scroll down → type a message like `"Initial upload"` → click **Commit changes**

### Step 3 — Enable GitHub Pages
1. On your repository page, click **Settings** (top menu)
2. Click **Pages** (left sidebar)
3. Under **"Branch"** → select **`main`** → select **`/ (root)`** → click **Save**
4. Wait 2-3 minutes
5. GitHub gives you a live link like: `https://your-username.github.io/citizen-assist-ai/`

### Step 4 — Share the Link
Send this link to your entire team. They just click and use it — nothing to install!

---

## 👥 For Your Team Members

**Just click the link.** That's it.

- ✅ No download required
- ✅ No Python required
- ✅ No installation required
- ✅ Works on any device (PC, phone, tablet)
- ✅ Works in any browser (Chrome, Firefox, Edge, Safari)
- ✅ Each person's chat history and favorites saved privately in their own browser

---

## 💻 Run Locally (Optional — if someone wants to run on their own computer)

**Windows:**
```
Double-click start.bat
```

**Mac / Linux:**
```bash
bash start.sh
```

Then open: `http://localhost:8080`

**Requirements for local run:** Python 3.x only.

---

## 🏛️ Government Schemes Covered (18 Schemes)

| Scheme | Category |
|--------|----------|
| PM Kisan Samman Nidhi | Agriculture |
| Kisan Credit Card | Agriculture |
| PM Awas Yojana Urban | Housing |
| PM Awas Yojana Gramin | Housing |
| Ayushman Bharat PM-JAY | Health |
| Sukanya Samriddhi Yojana | Savings |
| Atal Pension Yojana | Pension |
| PM MUDRA Yojana | Business |
| PM SVANidhi | Business |
| Stand-Up India | Business |
| Startup India | Business |
| National Scholarship Portal | Education |
| Digital India | Technology |
| Skill India / PMKVY | Skills |
| Jan Dhan Yojana | Banking |
| PM Jeevan Jyoti Bima | Insurance |
| PM Suraksha Bima | Insurance |
| PM Ujjwala Yojana | Welfare |

---

## ✨ Features

- 💬 **AI Chat** — Ask questions in plain language, get instant answers
- 🔍 **Scheme Explorer** — Browse with search and category filters
- ✅ **Eligibility Checker** — Find schemes you qualify for
- ⭐ **Favorites** — Save schemes for quick access
- 🌐 **6 Languages** — English, हिन्दी, తెలుగు, தமிழ், मराठी, বাংলা
- 🌙 **Dark Mode** — Full dark/light theme
- 📱 **Responsive** — Works on mobile and desktop

---

## 📁 Project Structure

```
citizen-assist/
├── index.html              ← Main app (open this in browser)
├── .nojekyll               ← Required for GitHub Pages
├── server.py               ← Local Python server (for offline use)
├── start.bat               ← Windows launcher
├── start.sh                ← Mac/Linux launcher
└── src/
    ├── style.css           ← All styles
    ├── app.js              ← Complete app logic
    ├── data/
    │   ├── schemes.js      ← 18 government schemes data
    │   └── translations.js ← 6 language translations
    └── engine/
        └── ai-engine.js    ← Local AI search engine
```

---

*Made with ❤️ for citizens of India*
