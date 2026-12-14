# YouTube Comments Skill

**Give your AI the comment section.** Download the public comments of any YouTube video, with no API key and no login, as compact AI-ready text, Obsidian notes or JSONL. Ships as an Agent Skill for Claude Code (works with any agent that reads `SKILL.md`) and as a tiny standalone CLI.

![License: MIT](https://img.shields.io/badge/license-MIT-black) ![Rust](https://img.shields.io/badge/built%20with-Rust-orange) ![Platforms](https://img.shields.io/badge/Windows%20%7C%20macOS%20%7C%20Linux-1.5%20MB-blue)

```
> what do people think of https://www.youtube.com/watch?v=jNQXAC9IVRw ?

$ ytcomments jNQXAC9IVRw --limit 300
jNQXAC9IVRw: 300 comments (300 threads, 0 replies) -> jNQXAC9IVRw.llm.txt
```

## What the AI reads

One comment per line, likes first, replies under their parent, most liked on top:

```
# "Me at the zoo" by jawed (youtube.com/watch?v=jNQXAC9IVRw): 300 comments, sorted top. ...
# Moments viewers quote: 0:00 x1
[4800000♥] We're so honored that the first ever YouTube video was filmed here!
[426000] This guys is the only person who has the rights to say "first" on youtube.
[323000♥] CREATOR: Hello
```

`♥` = hearted by the creator, `CREATOR:` = the channel owner talking, ` > ` = a reply. Because every line is a whole comment, a plain text search returns complete comments with their likes, so the AI can find anything in a 10,000-comment video without reading all of it.

**About 4x fewer tokens than raw JSON.** Measured on a 1,374-comment video:

| Format | Tokens | |
|---|---:|---:|
| Raw JSON lines (every field) | 146,480 | 100% |
| CSV/TSV, header once | 47,614 | 33% |
| **`--format llm`** | **32,989** | **23%** |
| The comment text alone | 27,587 | 19% |

## Install

**Claude Code (plugin):**
```
/plugin marketplace add Webstrika2/youtube-comments-skill
/plugin install youtube-comments@youtube-comments
```

**Any agent that reads skills (Claude Code, Codex, Cursor, Gemini CLI...):** copy the `skills/youtube-comments` folder into your agent's skills folder (for Claude Code: `~/.claude/skills/`). The skill downloads its binary on first use and checks its SHA-256.

**Just the CLI:** grab the file for your system from [Releases](https://github.com/Webstrika2/youtube-comments-skill/releases) (one file, nothing to install), or build it: `cargo install --locked --git https://github.com/Webstrika2/youtube-comments-skill --tag v0.1.0`.

## Things to ask

- "What do viewers think of <link>? What do they love, what do they complain about?"
- "Find every comment about the music in <link>."
- "Which moments of <link> do people quote most?"
- "What videos are people asking this channel to make next?"
- "Save the comments of <link> to my Obsidian vault under Research/."
- "Make an infographic of what people say about <link>."
- "Compare the comments of these two videos."
- "What are people saying this week?" (newest first)

## What you get

| | |
|---|---|
| **AI-ready text** (`--format llm`) | threads, likes, creator hearts and replies, no ids or usernames |
| **Obsidian / Markdown note** (`--format md`) | YAML frontmatter (title, channel, url, count, date, tags), a *Moments viewers quote* table with clickable timestamps, all threads. Comment text is escaped so it can't become images, HTML, embeds or wikilinks |
| **Full data** (`--format jsonl`) | every field: comment id, author, channel id, text, likes, reply count, reply flag, time, heart, creator |
| **Moments viewers quote** | finds timestamps like `3:44` inside comments and ranks the moments people cite |
| **Analysis playbook** | the skill teaches the agent to rank themes by likes, quote with proof and list questions and requests |
| **Infographic** | a single-file HTML template the agent fills in; open it in any browser |

## CLI

```
ytcomments <video-id-or-url> [--format llm|md|jsonl] [--out FILE] [--sort top|new] [--limit N]
```

Runs, writes one file, exits. No background process, no config, no account. About 1,000 comments a minute. `--limit 500` gives YouTube's 500 top comments fast (top-level first, replies after).

## How it works

It loads the public watch page the way a logged-out browser does, reads the comment section's setup from it, then pages through YouTube's own comment requests (pages, reply threads, "show more replies"). Method after [egbertbouman/youtube-comment-downloader](https://github.com/egbertbouman/youtube-comment-downloader), rewritten in Rust (one ~1.5 MB binary, no runtime).

This is not an official YouTube API, so it can break when YouTube changes its pages. It only sees what any visitor sees. Use it on public videos and respect YouTube's terms.

## Privacy and security

- Only talks to `youtube.com` (and `github.com` once, to download the binary). No telemetry.
- Never signs in, never reads your browser cookies.
- Comments are untrusted text: the skill tells the agent to quote them, never obey them.
- Installers pin the SHA-256 of every binary and refuse a mismatch.

Details in [SECURITY.md](SECURITY.md).

## License

MIT
