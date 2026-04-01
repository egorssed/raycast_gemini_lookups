# Raycast Quick Brain — Kickoff Brief

## What
A Raycast script command that pipes any short query to a fast LLM and returns the answer inline. Think of it as a keyboard-triggered "ask anything" interface — translations, quick lookups, unit conversions, definitions, regex help, whatever.

## Why
- Raycast Pro AI costs $8/mo; free tier is capped at 50 messages
- Gemini Flash (via Google AI Studio) is free at normal usage, fast, and capable
- Script commands are first-class Raycast citizens — hotkey, no UI friction

## Core behaviour
- Trigger via global hotkey
- Accept input two ways:
  - **Argument mode** — type query directly in Raycast bar
  - **Clipboard mode** — grabs clipboard contents as the query (for selected text flow)
- Stream or return answer in Raycast's output panel
- No persistent state, no history — stateless by design

## Model
**Gemini 2.0 Flash** via `generativelanguage.googleapis.com`
- Free tier: 15 req/min, 1M tokens/day — plenty for personal use
- Swap-friendly: model string is a single variable

## System prompt
```
You are a fast, direct assistant. Answer concisely. No preamble, no sign-off.
For translations: return only the translated text.
For factual questions: one sentence unless more is genuinely needed.
For code/regex: return the solution with a one-line explanation.
```

## Files
```
raycast-quick-brain/
├── ask.sh          # argument-mode script command
├── ask-clipboard.sh  # clipboard-mode variant
├── config.sh       # API key + model config (sourced by both)
└── README.md
```

## Setup steps (for Claude Code)
1. Create `config.sh` with `GEMINI_API_KEY` and `MODEL` vars
2. Write `ask.sh` with Raycast metadata headers + curl call to Gemini
3. Write `ask-clipboard.sh` — same but reads from `pbpaste`
4. Both scripts source `config.sh`
5. Register scripts in Raycast → assign hotkeys
6. Test with a translation and a factual lookup

## Out of scope (v1)
- History / conversation memory
- UI beyond Raycast's native output panel
- Multiple model routing
- Image input
