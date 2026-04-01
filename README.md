# Raycast Quick Brain

Two Raycast script commands that pipe queries to Google Gemini and stream answers inline. No subscription, no UI friction.

## Commands

| Command | Hotkey | Model | Purpose |
|---|---|---|---|
| Translate | F5 | gemini-2.5-flash-lite | Dictionary-style Russian ↔ English |
| Ask AI | F6 | gemini-2.5-flash | Quick factual questions, CLI one-liners, definitions |

## Setup

**1. Get a free Gemini API key**
Go to [aistudio.google.com](https://aistudio.google.com) → Get API key.

**2. Add your key**
```
cp .env.example .env
# edit .env and replace the placeholder with your key
```

**3. Make scripts executable**
```bash
chmod +x translate.sh ask.sh
```

**4. Add to Raycast**
Raycast → Preferences → Extensions → **+** → Add Script Directory → select this folder.

**5. Assign hotkeys**
In Extensions, click each command and set a hotkey. F5/F6 work well if you first disable Dictation and keyboard backlight shortcuts in System Settings → Keyboard.

## Files

```
.env            — GEMINI_API_KEY (never committed)
lib.sh          — shared call_gemini() streaming helper
translate.sh    — Raycast: dictionary translation
ask.sh          — Raycast: quick answers
```

## Translation output format

Modelled after Yandex Translate — word, part of speech, numbered meanings with back-translations:

```
ошибка  noun  f
1. mistake, error, fault
   ошибаться, погрешность, недочет
2. failure, bug, glitch
   сбой, неисправность
...
```

## Swapping models

Each script has a single `MODEL=` variable at the top. Any model listed by the [Gemini API](https://ai.google.dev/gemini-api/docs/models) works as a drop-in replacement.
