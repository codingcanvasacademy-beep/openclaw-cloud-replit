---
title: OpenClaw on Replit
emoji: 🦞
colorFrom: purple
colorTo: indigo
sdk: nodejs
pinned: false
---

# 🦞 OpenClaw Cloud — Running on Replit

> Your personal AI agent, accessible via Telegram, powered by **Gemma 4**, hosted free on Replit. No credit card. No adult ID.

---

## ✨ What it does

- 💬 Answers your Telegram messages with AI
- 📁 Downloads files from the internet into its workspace
- ✏️ Creates, reads, and edits files on the cloud
- 🐚 Runs bash commands and Python scripts
- 🤖 Powered by **Gemma 4** (google/gemma-3-27b-it) via HF Inference API — free

---

## ✅ One-time setup (~10 minutes)

### Step 1 — Create your Telegram bot (free, no card)

1. Open Telegram → search **@BotFather** → send `/newbot`
2. Choose a name and username for your bot
3. BotFather gives you a **Bot Token** like `1234567890:ABCdef...` → save it
4. Find your **Chat ID**: message **@userinfobot** → it replies your user ID number

---

### Step 2 — Get a Hugging Face token (for Gemma 4, free)

1. Sign up at [huggingface.co](https://huggingface.co) (free, no card)
2. Go to **Settings → Access Tokens → New token** → Read permission → Create
3. Save the token (starts with `hf_...`)
4. **Accept Gemma 4 license**: visit [huggingface.co/google/gemma-3-27b-it](https://huggingface.co/google/gemma-3-27b-it) and click "Agree and access"

---

### Step 3 — Fork this Repl

1. Click **Fork** at the top of this Repl (or import from GitHub)
2. Done — you now have your own copy

---

### Step 4 — Add Secrets

In the Replit sidebar → **Tools → Secrets** → add each one:

| Secret name | What it is |
|-------------|-----------|
| `HF_TOKEN` | Hugging Face token from Step 2 |
| `TELEGRAM_BOT_TOKEN` | Bot token from BotFather (Step 1) |
| `TELEGRAM_CHAT_ID` | Your user ID from @userinfobot (Step 1) |
| `TELEGRAM_WEBHOOK_SECRET` | Any random string you make up (e.g., `my-secret-abc123`) |

> `REPLIT_DEV_DOMAIN` is **automatically set by Replit** — you don't need to add it.

---

### Step 5 — Hit Run

Click the big **▶ Run** button. Watch the console:
- It installs OpenClaw
- Registers the Telegram webhook
- Sends you a message on Telegram ✅

---

### Step 6 — Keep it alive (free, no card)

Replit free tier sleeps after ~5 minutes of no traffic. Fix this with a free pinger:

1. Go to [cron-job.org](https://cron-job.org) — sign up with email (free, no card)
2. Create a new cron job:
   - **URL**: your Repl's URL (shown at top of Replit IDE, like `https://your-repl.username.repl.co`)
   - **Schedule**: every 5 minutes
3. Done! Your bot now stays awake 24/7

---

## 💬 Telegram commands

| Command | What it does |
|---------|-------------|
| `/status` | Shows model + session info |
| `/new` | Starts a fresh conversation |
| `/compact` | Compresses long context |

## 📁 What the agent can do with files

Just tell it in plain English:

```
"Download https://example.com/data.csv and summarize it"
"Create a Python script that sorts a list of names and save it"
"Edit the file hello.py and add error handling"  
"Run the Python script and show me the output"
"What files are in my workspace?"
"Clone the GitHub repo https://github.com/... into my workspace"
```

The workspace is at `/home/user/.openclaw/workspace` inside the Repl.

---

## ⚙️ Editing the OpenClaw config

Edit `openclaw.json5` directly in the Replit IDE — no git pushes needed. Then hit **Stop → Run** to restart with the new config.

Full config docs: [docs.openclaw.ai/gateway/configuration](https://docs.openclaw.ai/gateway/configuration)

---

## 🆘 Troubleshooting

| Problem | Fix |
|---------|-----|
| Bot doesn't reply | Check console logs. Verify all 4 Secrets are added correctly. |
| "Webhook error" | Your Repl URL may have changed. Stop → Run to re-register. |
| Model errors | Make sure you accepted the Gemma 4 license on HF. |
| Agent sleeps | Set up cron-job.org pinger (Step 6 above). |

---

Built with ❤️ using [OpenClaw](https://github.com/openclaw/openclaw) + [Replit](https://replit.com) + [Hugging Face](https://huggingface.co) • Free forever
