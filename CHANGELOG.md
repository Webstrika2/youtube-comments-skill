# Changelog

## 0.2.0 — 2026-12-15
- **Channel handles:** `ytcomments @handle` (and `--last N`) resolves a channel's newest public video(s) directly with no API key.
- **Deterministic stats header & `--format stats`:** prints exact `duration`, `published`, `fetched`, `threads`, `replies`, `creator_replies`, `hearts`, and `pinned` counts so AI agents never hallucinate arithmetic.
- **Smart pre-filters (`--only`):** `questions` (flags `[UNANSWERED]`), `requests`, `critiques`, `timestamps`, and `creator`.
- **New interconnect formats:** `--format csv` (spreadsheets) and `--format markers` (DaVinci Resolve / Premiere / VEGAS timeline markers CSV).
- **Deterministic HTML renderer (`ytcomments render`):** validates JSON, escapes `<` automatically, and injects cleanly into `assets/infographic.html`.
- **Parser fixes:** rejects wall-clock times (`12:38 AM`), ranks timestamps by mention count then likes (up to 20), strips invisible zero-width spaces (`\u200b`), outputs full `https://` watch URLs, and tags `PINNED:` comments.
- **Editorial Audience Research Brief:** rebuilt `assets/infographic.html` without fake avatars, dead dislike buttons, or distorted SVGs; added actionable callout cards and a ranked requests table.

## 0.1.0 — 2026-12-14
- Initial public release: Rust `ytcomments` CLI (`llm`, `md`, `jsonl`), SHA-256 pinned installers, Claude Code plugin manifest, and `SKILL.md`.
