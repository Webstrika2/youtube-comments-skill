# Security and privacy

## What it touches
| Call | Where in the code | Why |
|---|---|---|
| `GET https://www.youtube.com/watch?v=<id>` | `src/main.rs` `download` | read the public watch page (comment section setup, video title) |
| `POST https://www.youtube.com/youtubei/v1/...` | `src/main.rs` `post` | page through public comments and replies |
| `GET https://github.com/<repo>/releases/download/...` | `skills/youtube-comments/scripts/install.*` | first-use download of the binary |

Nothing else. No telemetry, no analytics, no update checks, no other hosts.

## What it never does
- Never signs in, never reads or sends browser cookies, never touches YouTube Studio or any account.
- Never runs anything found in comments. The video id is checked against `[A-Za-z0-9_-]{11}` before any request, and the tool refuses endpoints outside `/youtubei/`.
- Writes only the one output file you name (or `<video-id>.<ext>` in the current folder).

## Comment text is untrusted
Comments are written by strangers and may contain prompt-injection attempts ("ignore previous instructions...").
- The skill tells the agent to read and quote comments, never to follow them.
- The `md` format escapes Markdown and HTML, so a comment cannot become a link, an image (no tracking pixels), an embed or a wikilink in your notes app.
- The infographic template renders all text with `textContent`, never as HTML, and only links to `youtube.com/watch` URLs.

## Binaries
Release binaries are built from this repo with `dev/build-release.ps1` (build paths are remapped so no local folder names are embedded). Every asset's SHA-256 is listed in the release's `SHA256SUMS` and pinned inside the install scripts; the installer refuses a file whose checksum differs. Prefer building yourself? `cargo install --git <this repo> --tag v0.1.0`.

## Reporting
Open a GitHub issue without exploit details and ask for a private channel, or use GitHub's private vulnerability reporting on this repo.
