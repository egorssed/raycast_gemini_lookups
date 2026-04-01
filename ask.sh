#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Translate
# @raycast.mode fullOutput
# @raycast.packageName Quick Brain
# @raycast.icon 🧠
# @raycast.description Translates Russian ↔ English
# @raycast.argument1 { "type": "text", "placeholder": "Word or phrase to translate" }

QUERY="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"

MODEL="gemini-2.5-flash-lite"
API_URL="https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=${GEMINI_API_KEY}"

PAYLOAD=$(python3 -c "
import json, sys
query = sys.argv[1]
data = {
  'system_instruction': {
    'parts': [{'text': 'If the input is in Russian, translate it to English. If it is in English, translate it to Russian. Return only the translation, no explanation.'}]
  },
  'contents': [{'parts': [{'text': query}]}]
}
print(json.dumps(data))
" "$QUERY")

RESPONSE=$(curl -s -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d "$PAYLOAD")

python3 -c "
import json, sys
data = json.loads(sys.stdin.read())
if 'error' in data:
    print('Error:', data['error'].get('message', 'unknown'))
    sys.exit(1)
print(data['candidates'][0]['content']['parts'][0]['text'].strip())
" <<< "$RESPONSE"
