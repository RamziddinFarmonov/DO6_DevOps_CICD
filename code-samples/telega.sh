#!/bin/bash

STAGE=$1
STATUS_FILE=$2
STATUS="Failed"

if [ -f "$STATUS_FILE" ] && [ "$(cat $STATUS_FILE)" = "success" ]; then
  STATUS="Success"
elif [ ! -f "$STATUS_FILE" ]; then
  STATUS="Skipped"
fi

MESSAGE="Pipeline Update - DO6_CICD
Project: $CI_PROJECT_NAME
Stage: $STAGE
Status: $STATUS
Pipeline: $CI_PIPELINE_ID
Link: $CI_PROJECT_URL/pipelines/$CI_PIPELINE_ID"

curl -s -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" \
  -d chat_id="$TELEGRAM_CHAT_ID" \
  -d text="$MESSAGE"