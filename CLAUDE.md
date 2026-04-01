# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Raycast Quick Brain — a set of Raycast script commands that pipe short queries to Gemini 2.0 Flash and return answers inline. Stateless, no UI beyond Raycast's native output panel.

## Architecture

- `config.sh` — shared config sourced by all script commands; holds `GEMINI_API_KEY` and `MODEL` vars
- `ask.sh` — argument-mode script command (query typed in Raycast bar)
- `ask-clipboard.sh` — clipboard-mode variant (reads from `pbpaste`)

Both scripts must include Raycast metadata headers (see https://github.com/raycast/script-commands) and call the Gemini REST API via `curl`.

## API

Gemini via `generativelanguage.googleapis.com`. Free tier: 15 req/min, 1M tokens/day.

## Key Constraints

- Scripts must be executable (`chmod +x`) with proper shebangs
- `config.sh` contains the API key — never commit it with a real key; use a placeholder
- System prompt is intentionally terse: concise answers, no preamble, no sign-off
- Stateless by design — no history, no conversation memory
