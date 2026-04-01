#!/bin/bash

# Shared helper. Usage: call_gemini MODEL SYSTEM_PROMPT USER_QUERY
# Streams the model's text response to stdout token by token, or prints "Error: ..." on failure.
call_gemini() {
  local model="$1"
  local system_prompt="$2"
  local user_query="$3"

  python3 - "$model" "$GEMINI_API_KEY" "$system_prompt" "$user_query" <<'PYEOF'
import json, sys, urllib.request, urllib.error

model, api_key, system_prompt, query = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
url = f"https://generativelanguage.googleapis.com/v1beta/models/{model}:streamGenerateContent?key={api_key}&alt=sse"

payload = json.dumps({
    "system_instruction": {"parts": [{"text": system_prompt}]},
    "contents": [{"parts": [{"text": query}]}]
}).encode()

req = urllib.request.Request(url, data=payload, headers={"Content-Type": "application/json"}, method="POST")

try:
    with urllib.request.urlopen(req) as resp:
        for line in resp:
            line = line.decode().strip()
            if not line.startswith("data: "):
                continue
            chunk = json.loads(line[6:])
            if "error" in chunk:
                print("Error:", chunk["error"].get("message", "unknown"), flush=True)
                sys.exit(1)
            try:
                text = chunk["candidates"][0]["content"]["parts"][0].get("text", "")
                print(text, end="", flush=True)
            except (KeyError, IndexError):
                pass
    print()
except urllib.error.HTTPError as e:
    body = json.loads(e.read())
    print("Error:", body.get("error", {}).get("message", str(e)))
    sys.exit(1)
PYEOF
}
