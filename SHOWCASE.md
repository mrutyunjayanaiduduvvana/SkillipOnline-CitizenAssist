# CitizenAssist AI — Project Showcase

> *Built entirely using IBM Bob — from idea to live application, with zero external APIs, zero cloud dependency, and zero prior experience needed.*

---

## What Is This Project?

CitizenAssist AI is a web application that helps Indian citizens discover and understand government welfare schemes. You ask it a question in plain English (or Hindi, Telugu, Tamil, Marathi, or Bengali) — and it answers you like a knowledgeable friend would. It tells you what schemes you qualify for, what documents you need, how to apply, and what benefits you will receive.

The entire application runs on your computer or phone. No internet connection is needed after you open it. No account. No login. No subscription. Everything — the AI, the data, the logic — is built into the app itself.

This project was built **100% using IBM Bob**, a next-generation AI development environment. Every line of code, every design decision, every bug fix, and every feature was produced through conversation with Bob. No external coding was done manually.

---

## The Problem This Solves

India has over 100 government welfare schemes running at any given time. PM-KISAN gives farmers ₹6,000 a year. Ayushman Bharat gives poor families ₹5 lakh in free hospital treatment. Jan Dhan gives every unbanked person a zero-balance account. MUDRA gives small business owners loans up to ₹10 lakh without collateral.

Most eligible citizens never access these benefits — not because they don't need them, but because they simply don't know they exist, or they don't know how to apply.

CitizenAssist AI solves this directly. A farmer can ask "am I eligible for any government scheme?" and get a personalised answer. A student can ask "is there a scholarship for OBC students?" and get the full details. A street vendor can ask "how do I get a business loan?" and get step-by-step guidance.

---

## How I Built It (The Bob Process)

I had no prior knowledge of building AI applications. I described what I wanted to Bob in plain English — and Bob built it. Here is roughly how it worked:

I started by asking Bob to create a complete government scheme assistant that works offline. Bob immediately identified that since no external AI APIs should be used, it would build a local NLP (Natural Language Processing) engine from scratch. It designed the entire data architecture, wrote the AI matching algorithm, built the user interface, and packaged everything into a single deployable file.

When something didn't work — like the onboarding wizard buttons not responding — I took a screenshot and showed Bob. Bob looked at it, identified the exact bug (a JavaScript variable scope issue), rewrote the affected module cleanly, and fixed it in one go.

When I wanted improvements — voice input, a comparison feature, an application tracker, analytics — I described each in a sentence. Bob implemented each one fully.

When I wanted to deploy it online — I asked Bob how. Bob gave me step-by-step GitHub Pages instructions and even modified the project to work without a server.

The entire development journey happened in natural conversation.

---

## Technology Stack

This project uses a deliberately simple, dependency-free stack. There is no React, no Node.js, no npm, no build tools, no package manager. Everything works in a plain web browser.

| Layer | Technology | Why |
|---|---|---|
| Frontend | HTML5, CSS3, Vanilla JavaScript | No build step, works everywhere |
| AI Engine | Custom NLP (pure JavaScript) | 100% offline, no API keys |
| Data | JavaScript files (JSON-style) | No database needed |
| Styling | CSS Custom Properties (variables) | Clean dark/light mode system |
| Serving | Python's built-in HTTP server | Pre-installed on most machines |
| Deployment | GitHub Pages (static hosting) | Free, permanent, shareable link |

The deliberate choice to avoid frameworks means the application loads instantly, runs on any device including old phones, and has zero external dependencies.

---

## The AI Engine (How It Works Without an API)

This is the most interesting technical part of the project. The AI assistant does not call OpenAI, Gemini, or any other service. It does not need the internet at all. Yet it understands questions, detects intent, handles follow-up context, and generates natural-sounding answers.

Here is how it actually works, in simple terms:

**Step 1 — Tokenisation.** When you type "am I eligible for PM-KISAN", the engine splits it into meaningful words: ["eligible", "pm-kisan"]. Common words like "am", "I", "for" are removed because they add no meaning.

**Step 2 — Synonym expansion.** The word "farmer" gets expanded to also include "kisan", "agriculture", "cultivator", "crop". This means if you type "farmer schemes" or "kisan yojana" or "agricultural benefits", they all match the same thing.

**Step 3 — Intent detection.** The engine checks whether you are asking about eligibility ("am I eligible", "who can apply"), documents ("what papers do I need"), application process ("how to apply"), benefits ("how much money"), or just general information. Each intent triggers a different response structure.

**Step 4 — Scoring.** Every scheme in the database is scored against your query. A scheme that matches your query in its name gets 15 points. A tag match gets 10 points. A category match gets 8 points. The top-scoring schemes are selected as results.

**Step 5 — Off-topic detection.** If you ask about cricket, movies, recipes, or anything not related to government schemes, the engine detects it and politely redirects you. It never gives a wrong answer — it simply explains what it can and cannot help with.

**Step 6 — Response generation.** Based on the intent and matched schemes, the engine assembles a complete natural-language response with proper formatting, bullet points, highlighted key information, and follow-up suggestions.

**Step 7 — Context awareness.** The last few messages in the conversation are included when scoring new queries. This means if you asked about PM-KISAN and then ask "what documents do I need", it knows you mean PM-KISAN documents — not documents for some other scheme.

All of this runs in about 2–5 milliseconds on any device.

---

## Knowledge Base

The application contains detailed data for **30 government schemes** across 12 categories.

**Agriculture:** PM-KISAN, Kisan Credit Card, PM Fasal Bima Yojana, Soil Health Card

**Housing:** PM Awas Yojana Urban, PM Awas Yojana Gramin

**Health:** Ayushman Bharat PM-JAY

**Savings & Investment:** Sukanya Samriddhi Yojana

**Pension:** Atal Pension Yojana, National Pension System

**Business & Entrepreneurship:** PM MUDRA Yojana, PM SVANidhi, Startup India, Stand-Up India, PMEGP

**Skill Development:** Skill India / PMKVY, PM Vishwakarma Yojana

**Education:** National Scholarship Portal, PM POSHAN (Mid-Day Meal)

**Banking:** Jan Dhan Yojana

**Insurance:** PM Jeevan Jyoti Bima Yojana, PM Suraksha Bima Yojana

**Welfare & Social:** PM Ujjwala Yojana, MGNREGA, Beti Bachao Beti Padhao, PM Garib Kalyan Anna Yojana, Jal Jeevan Mission, Swachh Bharat Mission, e-SHRAM

**Digital & Technology:** Digital India Programme

Each scheme includes its complete description, list of benefits, full eligibility criteria, ineligible categories, required documents with tips, step-by-step application process, helpline numbers, official website links, frequently asked questions, and links to related schemes.

---

## Features Built

### AI Chat Assistant
The main feature of the app. You type a question and get an intelligent answer. The chat remembers context so you can ask follow-up questions naturally. Each conversation is saved as a session and can be revisited. You can have multiple chat sessions.

### Voice Input
Click the microphone button and speak your question instead of typing. The browser's built-in speech recognition converts your speech to text and automatically sends it. Supports Hindi, Telugu, Tamil, Marathi, Bengali, and English.

### Scheme Explorer
Browse all 30 schemes with search and filters. Filter by 12 categories — agriculture, housing, health, education, business, skills, pension, banking, insurance, welfare, savings, technology. Sort alphabetically or by launch year. Search by keyword.

### Eligibility Checker
Fill a short form with your age, gender, occupation, annual income, social category, state, and whether you own land or a house. The system matches your profile against all 30 schemes and shows you which ones you qualify for, ranked from highest to lowest match, with reasons why.

### Scheme Detail Pages
Every scheme has a dedicated page with six tabs — Benefits, Eligibility, Documents, How to Apply, FAQs, and Related Schemes. The Documents tab includes an interactive printable checklist you can tick off as you collect each document.

### Application Tracker
Once you decide to apply for a scheme, add it to your tracker. Update the status as you progress — Planning → Applied → Pending → Approved → Benefit Received. Add reference numbers, application dates, and personal notes. Everything saves locally in your browser.

### Scheme Comparison
Select 2 or 3 schemes and compare them side-by-side in a table. Compare benefits, eligibility, documents required, ministry, launch year, and helpline numbers all at once.

### Favorites
Star any scheme to save it for quick access. Saved schemes appear in a dedicated Favorites page. The count shows as a badge on the sidebar.

### My Activity Dashboard
Tracks your usage — total messages sent, chat sessions, eligibility checks performed, searches, schemes viewed, and a bar chart of categories you explore most. All data stays on your device.

### Onboarding Wizard
When you open the app for the first time, a 3-step welcome wizard guides you through choosing your language, selecting your profile (farmer, student, business owner, etc.), and learning what the app can do for you.

### Dark Mode
Full dark and light theme toggle. Your preference is remembered.

### 6-Language UI
The entire user interface is available in English, Hindi (हिन्दी), Telugu (తెలుగు), Tamil (தமிழ்), Marathi (मराठी), and Bengali (বাংলা). Switch languages instantly from the top bar.

### Responsive Design
Works on desktop, tablet, and mobile. On mobile, a bottom navigation bar appears (like WhatsApp) for easy thumb navigation.

---

## Project File Structure

```
citizen-assist/
│
├── index.html                  ← The entire application (269 KB, self-contained)
├── server.py                   ← Python local server (for running offline)
├── start.bat                   ← Windows one-click launcher
├── start.sh                    ← Mac / Linux launcher
├── .nojekyll                   ← Required for GitHub Pages deployment
├── README.md                   ← Setup and usage instructions
│
└── src/
    ├── app.js                  ← Main application logic      (1,736 lines)
    ├── style.css               ← Complete stylesheet         (1,412 lines)
    │
    ├── engine/
    │   └── ai-engine.js        ← Local AI / NLP engine       (699 lines)
    │
    ├── data/
    │   ├── schemes.js          ← 18 core government schemes  (962 lines)
    │   ├── schemes_extra.js    ← 12 additional schemes       (520 lines)
    │   └── translations.js     ← 6-language UI strings       (395 lines)
    │
    └── features.js             ← Feature modules             (621 lines)
```

**Total source code: 6,345 lines**
**Final deployable file: 269 KB (single HTML file)**

---

## Code Statistics

| File | Lines | Purpose |
|---|---|---|
| `app.js` | 1,736 | Complete SPA — all pages, navigation, chat, UI rendering |
| `style.css` | 1,412 | Design system — colours, layout, dark mode, responsive |
| `ai-engine.js` | 699 | NLP tokeniser, scorer, intent detector, response generator |
| `features.js` | 621 | Voice input, comparison, tracker, analytics, onboarding |
| `schemes.js` | 962 | 18 government schemes with complete data |
| `schemes_extra.js` | 520 | 12 additional government schemes |
| `translations.js` | 395 | UI strings in 6 languages |
| **Total** | **6,345** | |

---

## Deployment

**Running locally (offline):**
Open the `citizen-assist` folder, double-click `start.bat` on Windows, and open `http://localhost:8080` in your browser. No internet needed.

**Running from GitHub Pages (online):**
Upload the `citizen-assist` folder to a GitHub repository, enable GitHub Pages in the repository settings, and your app gets a permanent public URL like `https://your-username.github.io/citizen-assist-ai/citizen-assist/`. Anyone in your team can open this link on any device and use the full application — no download, no installation, no Python.

---

## What Makes This Realistic and Professional

There are a few things that make this application feel like a real product rather than a student demo:

**The AI handles bad inputs gracefully.** If you ask about cricket or type random characters, it doesn't crash or give a weird answer. It politely explains what it can help with and shows you example questions.

**The data is accurate.** Every scheme entry contains real information sourced from official government portals — actual benefit amounts, real helpline numbers, correct eligibility criteria, and accurate application steps.

**It works for real people.** The eligibility checker asks practical questions that real people know the answers to — occupation, income range, category, land ownership. It gives results that are genuinely useful.

**It remembers your work.** Your chat history, saved favorites, application tracking notes, and preferences all persist across sessions. You can close the app, come back the next day, and everything is exactly where you left it.

**It respects offline use.** In rural India, internet connectivity is unreliable. This app was designed from the start to work completely without internet after the first load — even on GitHub Pages, the browser caches the single HTML file.

---

## What I Learned Building This

Building this project taught me several important things.

First, a genuinely useful application does not need to be complicated. The entire AI engine — the thing that understands questions and finds the right answers — is about 700 lines of plain JavaScript. It has no machine learning, no neural networks, no vectors. Just careful logic, good data, and thoughtful design.

Second, the quality of your data matters more than the sophistication of your algorithm. The reason the AI gives good answers is not because of clever code — it is because each scheme was documented thoroughly, with proper keywords, tags, and descriptions.

Third, user experience is everything. The same information presented as a government PDF versus a conversational AI gets used completely differently. This app contains the exact same information as government websites — but because it is conversational, searchable, and personalised, it is actually usable.

Fourth, IBM Bob genuinely accelerates development. Features that might take days to plan, prototype, and debug happened in hours because the conversation with Bob was the development process.

---

## How to Run It Right Now

**Option 1 — Online (no installation):**
Open `https://your-username.github.io/citizen-assist-ai/citizen-assist/` in any browser on any device.

**Option 2 — Offline on Windows:**
1. Open the `citizen-assist` folder
2. Double-click `start.bat`
3. Open your browser and go to `http://localhost:8080`

**Option 3 — Direct file (simplest):**
Open the `index.html` file directly in Google Chrome. This works for basic browsing but some features (like the local Python server for persistent state) require running `start.bat`.

---

## Sample Questions to Try

These are real questions you can type into the chat to see the AI in action:

- *"What is PM-KISAN and how much money do I get?"*
- *"I am a farmer with 1 acre of land, what schemes am I eligible for?"*
- *"How do I get Ayushman Bharat health card?"*
- *"Business loan for women entrepreneurs"*
- *"Scholarship for SC/ST students in college"*
- *"My daughter is 3 years old, what schemes can I apply for?"*
- *"I am a street vendor, can I get a loan?"*
- *"How to open Jan Dhan account?"*
- *"What is Sukanya Samriddhi Yojana interest rate?"*
- *"Documents needed for PM Awas Yojana"*
- *"Free LPG gas connection for poor families"*
- *"Pension scheme for daily wage workers"*

---

## Built With IBM Bob

This entire application — every feature, every line of code, every bug fix, every design decision — was built through conversation with IBM Bob.

Bob is not just a code generator. It thinks through architecture, asks clarifying questions, catches edge cases, explains what it is doing and why, fixes its own mistakes when shown a screenshot, and continuously improves the application based on feedback.

---

*CitizenAssist AI — Built with IBM Bob | 30 Government Schemes | 6 Languages | 100% Offline*

# Author
[Duvvana Mrutyunjaya Naidu](https://www.linkedin.com/in/mrutyunjaya-naidu-duvvana/)
