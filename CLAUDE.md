# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Raycast Quick Brain — two Raycast script commands that pipe queries to Gemini and stream answers inline. Stateless, no UI beyond Raycast's native output panel.

## Architecture

```
.env            — GEMINI_API_KEY (never commit)
lib.sh          — shared call_gemini() function; streams via SSE (streamGenerateContent)
translate.sh    — Raycast command: dictionary-style Russian ↔ English translation
ask.sh          — Raycast command: general quick-question answering
```

`lib.sh` contains the single `call_gemini MODEL SYSTEM_PROMPT USER_QUERY` function used by both scripts. It calls `streamGenerateContent?alt=sse` and prints tokens as they arrive via Python's `urllib`.

## Models

- **translate.sh** → `gemini-2.5-flash-lite` (cheap, fast, sufficient for dictionary lookups)
- **ask.sh** → `gemini-2.5-flash` (smarter, for open-ended questions)

Model string is a single variable at the top of each script — easy to swap.

## Raycast Setup

Scripts must be executable (`chmod +x`). Add the directory in Raycast → Extensions → + → Add Script Directory. Changes to scripts are picked up immediately on next invocation.

Hotkeys assigned: F5 → Translate, F6 → Ask AI (F4 Spotlight and F5 Dictation were remapped away in System Settings first).

## API

`generativelanguage.googleapis.com/v1beta/models/{model}:streamGenerateContent`
Free tier on gemini-2.5-flash-lite is sufficient for personal use. Key lives in `.env`, sourced at runtime via `SCRIPT_DIR`.
