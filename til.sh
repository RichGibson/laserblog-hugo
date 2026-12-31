#!/bin/zsh
# til <topic> "Title of the thing you learned"
# Example: til ffmpeg "Extract individual frames from video"

SITE=~/projects/websites/laserblog-hugo

if [[ $# -lt 2 ]]; then
  echo "Usage: til <topic> \"Title\""
  echo "Example: til ffmpeg \"Extract individual frames from video\""
  exit 1
fi

TOPIC="$1"
TITLE="$2"
DATE=$(date +%Y-%m-%d)

# Slugify title: lowercase, spaces to hyphens, strip non-alphanumeric
SLUG=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9 ]//g' | sed 's/ /-/g' | sed 's/--*/-/g')

DIR="$SITE/content/til/$TOPIC"
FILE="$DIR/${SLUG}.md"

mkdir -p "$DIR"

if [[ -f "$FILE" ]]; then
  echo "File already exists: $FILE"
  ${EDITOR:-nvim} "$FILE"
  exit 0
fi

cat > "$FILE" << EOF
---
title: "$TITLE"
date: $DATE
draft: false
categories:
  - TIL
tags:
  - $TOPIC
  - til
---

EOF

echo "Created: $FILE"
${EDITOR:-nvim} "$FILE"
