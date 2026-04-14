#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# start.sh — OpenClaw startup for Replit
# Installs OpenClaw (if needed), registers Telegram webhook, launches Gateway
# ─────────────────────────────────────────────────────────────────────────────
set -e

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  OpenClaw Cloud (Replit) — Starting up"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# ── 1. Validate required secrets ──────────────────────────────────────────────
MISSING=0
for VAR in HF_TOKEN TELEGRAM_BOT_TOKEN TELEGRAM_CHAT_ID; do
  if [ -z "${!VAR}" ]; then
    echo "❌ ERROR: Secret '$VAR' is not set."
    MISSING=1
  fi
done
if [ "$MISSING" -eq 1 ]; then
  echo ""
  echo "ℹ️  Add Secrets in: Replit sidebar → Tools → Secrets"
  echo "   (See README.md for the full list)"
  exit 1
fi
echo "✅ All required secrets present"

# ── 2. Install OpenClaw globally (only if not already installed) ───────────────
if ! command -v openclaw &> /dev/null; then
  echo "📦 Installing OpenClaw..."
  npm install -g openclaw
  echo "✅ OpenClaw installed"
else
  echo "✅ OpenClaw already installed: $(openclaw --version 2>/dev/null || echo 'unknown version')"
fi

# ── 3. Create workspace ───────────────────────────────────────────────────────
mkdir -p /home/user/.openclaw/workspace
echo "📁 Workspace: /home/user/.openclaw/workspace"

# ── 4. Copy config to OpenClaw home ──────────────────────────────────────────
cp openclaw.json5 /home/user/.openclaw/openclaw.json5
echo "⚙️  Config loaded"

# ── 5. Determine this Repl's public HTTPS URL ─────────────────────────────────
# Replit sets REPLIT_DEV_DOMAIN for the live URL of this Repl
if [ -n "$REPLIT_DEV_DOMAIN" ]; then
  SPACE_URL="https://${REPLIT_DEV_DOMAIN}"
elif [ -n "$REPL_SLUG" ] && [ -n "$REPL_OWNER" ]; then
  # Fallback to classic Replit domain format
  SPACE_URL="https://${REPL_SLUG}.${REPL_OWNER}.repl.co"
else
  echo "⚠️  Could not auto-detect Repl URL. Set REPL_PUBLIC_URL secret manually."
  SPACE_URL="${REPL_PUBLIC_URL:-http://localhost:7860}"
fi

echo "🌐 Public URL: ${SPACE_URL}"

# ── 6. Register Telegram webhook ──────────────────────────────────────────────
WEBHOOK_URL="${SPACE_URL}/telegram-webhook"
echo "🔗 Registering Telegram webhook: ${WEBHOOK_URL}"

RESULT=$(curl -s \
  "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/setWebhook" \
  -d "url=${WEBHOOK_URL}" \
  -d "secret_token=${TELEGRAM_WEBHOOK_SECRET:-openclaw-secret}" \
  -d "allowed_updates=[\"message\",\"callback_query\"]")

if echo "$RESULT" | grep -q '"ok":true'; then
  echo "✅ Telegram webhook registered"
else
  echo "⚠️  Webhook: $RESULT"
fi

# ── 7. Send startup Telegram notification ─────────────────────────────────────
curl -s "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  -d "chat_id=${TELEGRAM_CHAT_ID}" \
  -d "text=🤖 OpenClaw is online on Replit! Powered by Gemma 4 ☁️%0AWorkspace available — I can download, create, and edit files. Send me a message!" \
  > /dev/null

echo "📤 Startup notification sent to Telegram"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Launching OpenClaw Gateway on :7860"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

exec openclaw gateway start
