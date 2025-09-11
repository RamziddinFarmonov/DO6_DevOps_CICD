#!/bin/bash

STAGE=$1
STATUS=$2
MESSAGE=$3

# Test uchun (GitLab variables ishlamasa)
BOT_TOKEN="8489331018:AAEqTeyAb-rSEFLt5xmBJDM01FSqJMX6_a0"
CHAT_ID="8135506421"

# Status emoji
if [ "$STATUS" = "success" ]; then
    EMOJI="✅"
elif [ "$STATUS" = "failed" ]; then
    EMOJI="❌"
elif [ "$STATUS" = "skipped" ]; then
    EMOJI="⏭️"
else
    EMOJI="ℹ️"
fi

# Xabar tayyorlash (GitLab variables bilan)
MESSAGE_TEXT="$EMOJI *CI/CD Bildirishnoma - $STAGE*
    
*Loyiha:* ${CI_PROJECT_NAME:-DO6_CICD}
*Branch:* ${CI_COMMIT_REF_NAME:-develop}
*Pipeline:* #${CI_PIPELINE_ID:-123}
*Holat:* $STATUS

$MESSAGE

${CI_PIPELINE_URL:+[Pipeline Ko'rish]($CI_PIPELINE_URL)}"

# Telegramga xabar yuborish
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
    -H "Content-Type: application/json" \
    -d @- <<EOF
{
    "chat_id": "$CHAT_ID",
    "text": "$MESSAGE_TEXT",
    "parse_mode": "Markdown",
    "disable_web_page_preview": true
}
EOF

echo "Telegram bildirishnoma yuborildi: $STAGE - $STATUS"


