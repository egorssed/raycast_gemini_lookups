#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Translate
# @raycast.mode fullOutput
# @raycast.packageName Quick Brain
# @raycast.icon 🔤
# @raycast.description Dictionary-style Russian ↔ English translation
# @raycast.argument1 { "type": "text", "placeholder": "Word or phrase" }

QUERY="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"
source "$SCRIPT_DIR/lib.sh"

MODEL="gemini-2.5-flash-lite"

SYSTEM_PROMPT='You are a bilingual dictionary (Russian ↔ English).

Given a single word, produce a dictionary entry in this exact plain-text format:

<word>  <part of speech>  <gender if Russian noun>
1. <translation1>, <translation2>, ...
   <back-translations in source language, comma-separated>
2. <next meaning>
   <back-translations>
...

Rules:
- If input is Russian → translate to English. If English → translate to Russian.
- Part of speech: noun / verb / adj / adv / prep (English abbreviations always).
- Gender only for Russian nouns: m / f / n.
- Order meanings by frequency of use, most common first.
- Include 5-12 meaning groups; fewer for simple words.
- Entry 1 lists all close primary synonyms. Each numbered entry has its own back-translations.
- For multi-word phrases: skip the header line, give 2-4 best translations as a plain numbered list, no back-translations.
- No markdown, no bold, no extra commentary. Plain text only.'

call_gemini "$MODEL" "$SYSTEM_PROMPT" "$QUERY"
