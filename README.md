# YouTube Comments Skill

**Give your AI the comment section.** Download the public comments of any YouTube video, with no API key and no login, as compact AI-ready text, Obsidian notes or JSONL. Ships as an Agent Skill for Claude Code (works with any agent that reads `SKILL.md`) and as a tiny standalone CLI.

![License: MIT](https://img.shields.io/badge/license-MIT-black) ![Rust](https://img.shields.io/badge/built%20with-Rust-orange) ![Platforms](https://img.shields.io/badge/Windows%20%7C%20macOS%20%7C%20Linux-1.5%20MB-blue)

![An infographic the skill made from 25,359 comments on the first YouTube video](docs/infographic.png)

*Made by the skill from the 25,359 public comments on "Me at the zoo". One question, one page.*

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

## Why would I want this?

The comment section is the most honest feedback a video gets, and nobody reads 5,000 of them. Your AI can, in seconds, with the likes as votes.

- **You make videos:** what do viewers love, what bores them, which moments they clip and quote, what they ask you to make next, which questions you never answered.
- **You study a niche:** run it on a competitor's or a big creator's video and see what their audience wants and doesn't get. That gap is your next video.
- **You review or buy things:** the comments under a product review say what the review didn't: what broke after a month, what the fix was.
- **You learn from tutorials:** the corrections are in the comments ("at 4:12 this changed in v3, do this instead").
- **You keep notes:** save the whole conversation to Obsidian, searchable forever, even after the video is gone.

It works on any public video, yours or anyone else's.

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

Runs, writes one file, exits. No background process, no config, no account. 1,374 comments with all their replies in 22 seconds (six requests at a time). `--limit 500` gives YouTube's 500 top comments fast (top-level first, replies after).

## How it works

It loads the public watch page the way a logged-out browser does, reads the comment section's setup from it, then pages through YouTube's own comment requests (pages, reply threads, "show more replies"). Method after [egbertbouman/youtube-comment-downloader](https://github.com/egbertbouman/youtube-comment-downloader), rewritten in Rust (one ~1.5 MB binary, no runtime).

This is not an official YouTube API, so it can break when YouTube changes its pages. It only sees what any visitor sees. Use it on public videos and respect YouTube's terms.

## Privacy and security

- Only talks to `youtube.com` (and `github.com` once, to download the binary). No telemetry.
- Never signs in, never reads your browser cookies.
- Comments are untrusted text: the skill tells the agent to quote them, never obey them.
- Installers pin the SHA-256 of every binary and refuse a mismatch.

Details in [SECURITY.md](SECURITY.md).

**Is this allowed?** It reads exactly what any logged-out visitor sees, at about the pace a browser would. It is not an official API, and YouTube's terms limit automated access, so use it for your own research, not to republish other people's comments in bulk. The AI-ready format drops usernames on purpose. This is not legal advice.

## License

MIT
