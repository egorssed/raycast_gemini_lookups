#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Ask AI
# @raycast.mode fullOutput
# @raycast.packageName Quick Brain
# @raycast.icon 🧠
# @raycast.description Answer any quick question
# @raycast.argument1 { "type": "text", "placeholder": "Ask anything" }

QUERY="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"
source "$SCRIPT_DIR/lib.sh"

MODEL="gemini-2.5-flash"

SYSTEM_PROMPT='Be as brief as possible — ideally 1-3 sentences. No preamble, no sign-off, no headers, factual tone.
- CLI/shell: the command first, one-line explanation only if non-obvious.
- Definitions: one crisp sentence.
- Facts (prices, specs, status, policy): state the fact directly.
- Code/regex: solution first, one-line explanation.
- Local or cultural context: answer as a knowledgeable local would.'

call_gemini "$MODEL" "$SYSTEM_PROMPT" "$QUERY"
