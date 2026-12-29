#!/bin/sh
URL="$1"
RETRIES="$2"

i=1
while [ "$i" -le "$RETRIES" ]; do
  if curl -fsS -o /dev/null --max-time 5 "$URL"; then
    echo "attempts=$i" >> "$GITHUB_OUTPUT"
    echo "::notice::$URL ayakta ($i. deneme)"
    exit 0
  fi
  echo "Deneme $i basarisiz, bekleniyor..."
  i=$((i + 1))
  sleep 5
done

echo "::error::$URL cevap vermiyor"
exit 1
