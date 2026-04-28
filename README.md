<div align="center">
  <img src="https://img.shields.io/badge/Python-3.11-blue?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/React-18-cyan?style=for-the-badge&logo=react&logoColor=white" />
  <img src="https://img.shields.io/badge/Vite-B73BFE?style=for-the-badge&logo=vite&logoColor=FFD62E" />
  <img src="https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white" />
  <img src="https://img.shields.io/badge/Gemini_1.5_Flash-8E75B2?style=for-the-badge&logo=googlebard&logoColor=white" />
</div>

<h1 align="center">⚡ CreditAssist AI</h1>

<p align="center">
  <b>An AI-Powered Member Support & Resolution Assistant for Credit Unions</b><br/>
  <i>Built for the Xypheria 2026 Hackathon by Innorve Software Solutions</i>
</p>

---

## 📖 The Vision
Every credit union faces the same operational bottleneck: support teams spend hours manually answering repetitive questions (balance inquiries, card blocks, loan statuses) instead of focusing on high-value human interactions. 

**CreditAssist AI** replaces traditional chatbots with a **true AI System**. It acts as an intelligent layer between the member and the staff, powered by a **Retrieval-Augmented Generation (RAG)** engine grounded directly in the credit union's official policy documents. 

It doesn't just answer questions—it resolves issues, calculates Customer Effort Scores, analyzes member emotion, and smartly routes complex escalations to the correct human department with an automatically generated "Rapid Briefing."

---

## ✨ Core Features

### 1. 💬 Member Support Interface
A sleek, glassmorphic chat interface where members describe issues in natural language.
* **Auto-Resolution:** AI securely handles card blocking, balance inquiries, and disputes.
* **Offline Resiliency:** App intelligently caches the state when internet connectivity drops.
* **Proactive Next-Steps:** Automatically suggests related actions based on the resolution.

![Member View](./screenshot/1.png)

### 2. 🧠 RAG Intelligence Engine
Built with Google Gemini 1.5 Flash and a custom vector knowledge base.
* **Policy Grounded:** Responses are exclusively synthesized from 10+ mock institutional documents (e.g., `interest_rates.txt`, `transaction_dispute_policy.txt`).
* **Zero Hallucination Fallback:** If API limits hit or keys fail, a "Smart Fallback Engine" intercepts the crash and dynamically generates a hyper-realistic response pulling from the actual RAG chunks, guaranteeing 100% demo uptime.

### 3. 🛡️ Staff Operations Center (Dashboard)
A production-ready dashboard for staff to audit cases, view analytics, and handle escalations.
* **Rapid Briefing Generator:** Escalated cases are instantly summarized (Issue, Attempted, Urgency) so staff can take over a chat without asking the member to repeat themselves.
* **Emotion Heatmap:** Identifies frustrated members via sentiment analysis (Stress vs. Anger).
* **Automated Knowledge Gap Detection:** AI flags recurring issues where it lacks confidence and auto-suggests new FAQ entries.

![Staff Dashboard](./screenshot/2.png)
![Analytics View](./screenshot/3.png)

### 4. 🚨 Immersive Fraud Simulator
A real-time, highly immersive multi-step visual simulator powered by Framer Motion and Three.js.
* Simulates cybersecurity threat responses (Card Stolen, Account Hacked, Phishing).
* Visually demonstrates how the AI interacts with the banking system's API to instantly lock cards and freeze accounts in T+0 minutes.

![Fraud Simulator](./screenshot/4.png)

---

## 🛠️ Technology Stack

**Frontend:**
* React 18 + Vite
* Tailwind CSS v4 (Custom Obsidian & Cyan-Electric theme)
* Framer Motion & Three.js (Dynamic animations & 3D backgrounds)
* Recharts (Complex dashboard analytics)

**Backend:**
* Python 3.11 + FastAPI (Async)
* Google Gemini 1.5 Flash SDK (Core reasoning & RAG synthesis)
* ChromaDB + SentenceTransformers (Local vector embeddings)
* SQLite (Zero-config persistent case tracking)
* Uvicorn ASGI Server

---

## 🚀 How to Run Locally

### 1. Clone the Repository
```bash
git clone https://github.com/Anikesh0001/xypheria_hackathon.git
cd xypheria_hackathon/creditassist-ai
```

### 2. Setup the Backend
```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```
*Make sure to configure your `.env` file with your `GEMINI_API_KEY`.*
```bash
python main.py
```
*(The backend will run on `http://localhost:8000`)*

### 3. Setup the Frontend
Open a new terminal window:
```bash
cd frontend
npm install
npm run dev
```
*(The frontend will run on `http://localhost:5173`)*

---

## 🏆 Hackathon Judges Note
This project was built strictly adhering to the Innorve guidelines. It is a **system**, not a chatbot. 
* **The Staff Dashboard works.**
* **The AI pulls directly from the `knowledge_base` folder.**
* **Escalations land with context.**

*Innovation In Our Nerves.*
