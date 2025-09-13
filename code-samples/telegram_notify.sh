#!/bin/bash

STAGE=$1
STATUS=$2
MESSAGE=$3

# GitLab variables dan yoki hardcoded
BOT_TOKEN="${TELEGRAM_BOT_TOKEN:-8489331018:AAEqTeyAb-rSEFLt5xmBJDM01FSqJMX6_a0}"
CHAT_ID="${TELEGRAM_CHAT_ID:-8135506421}"

# Status emoji
case "$STATUS" in
    "success") EMOJI="✅" ;;
    "failed") EMOJI="❌" ;;
    "skipped") EMOJI="⏭️" ;;
    *) EMOJI="ℹ️" ;;
esac

# Xabar tayyorlash (oddiy formatda)
MESSAGE_TEXT="$EMOJI CI/CD Bildirishnoma - $STAGE
Loyiha: ${CI_PROJECT_NAME:-DO6_CICD}
Branch: ${CI_COMMIT_REF_NAME:-develop} 
Pipeline: #${CI_PIPELINE_ID:-123}
Holat: $STATUS

$MESSAGE

${CI_PIPELINE_URL:+Pipeline URL: $CI_PIPELINE_URL}"

# Telegramga xabar yuborish
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
    -d "chat_id=$CHAT_ID" \
    -d "text=$MESSAGE_TEXT"

echo "Telegram xabar yuborildi: $STAGE - $STATUS"