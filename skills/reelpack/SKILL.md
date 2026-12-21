---
name: reelpack
description: Package and QA short-form videos (Reels/TikTok/Shorts) locally with ffmpeg — prepend a cover-first opening frame, probe specs and cut pacing with contact sheets, normalize loudness to -16 LUFS, and render timestamped QA frame strips. Use when an agent needs to finish, check, or benchmark a short video before posting.
license: MIT
---

# reelpack — Short-Video Packaging for AI Agents

Local-first packaging and QA for short-form video. Everything runs on the
user's machine with `ffmpeg`/`ffprobe` and Pillow: no uploads, no API keys,
no telemetry, no per-render credits.

## Requirements

- Python 3.9+
- `ffmpeg` and `ffprobe` on PATH (macOS: `brew install ffmpeg` ·
  Debian/Ubuntu: `sudo apt install ffmpeg`)
- Pillow (`pip install Pillow`) — only needed for `qa-strip`

Install the CLI from the repo root: `pip install .`
(or run it in place: `python3 reelpack.py <command>`).

## Commands

### 1. `cover-first` — designed cover as frame 0

Short-video platforms default to the first frame as the thumbnail. Prepend
the cover image so the grid/feed shows the designed cover, then hard-cut
into the video. Audio is delayed by the same amount and peak-limited so
AAC re-encoding stays at or below -1 dBTP.

```bash
reelpack cover-first input.mp4 cover.jpg output_with_cover.mp4 --hold 0.5
```

Keep both the cover version and a `_nocover` original. Verify frames at
`0.0s`, just before the cut (`hold - 0.05s`), and just after it
(`hold + 0.05s`), e.g. with `qa-strip` or a single-frame ffmpeg extract.

### 2. `probe` — specs, pacing, contact sheets

```bash
reelpack probe video.mp4 -o probe-out/
```

Prints JSON (duration, aspect, fps, codecs, estimated hard-cut timestamps,
average seconds per cut) and, with `-o`, writes timestamped contact sheets
to `probe-out/frames/` plus `probe-out/probe.json`. Inspect the contact
sheets visually before describing or benchmarking a video — never guess
content from a caption or filename. Cut detection is an estimate; fast
motion can false-positive, so verify against the sheets.

### 3. `loudnorm` — consistent loudness

```bash
reelpack loudnorm input.mp4 output.mp4            # -16 LUFS, -1 dBTP
reelpack loudnorm input.mp4 output.mp4 --target -14
```

Two-pass EBU R128 normalization; the video stream is copied untouched.
-16 LUFS suits most short-form feeds; -14 LUFS is louder for music-led
clips. Report the measured input loudness from the JSON output.

### 4. `qa-strip` — visual QA before posting

```bash
reelpack qa-strip final.mp4 -o final-qa.jpg --frames 12
```

Renders evenly spaced, timestamp-labeled frames into one image. Check it
for cropped heads/products, caption safe-zones, cover frame, and the final
frame before declaring a clip postable.

### MCP (optional)

`reelpack mcp` runs a stdio MCP server exposing `probe_video`,
`cover_first`, `loudnorm`, and `qa_strip` as tools. See `mcp.json` in the
repo root for a ready-made descriptor.

## Recommended agent workflow

1. `probe` the source (and any benchmark clip) → read specs + contact sheets.
2. Package: `cover-first` with the designed cover (`--hold 0.5` default).
3. `loudnorm` the packaged file to -16 LUFS.
4. `qa-strip` the result and visually verify cover, hook (0–3s), and ending.
5. Report exact outputs: paths, duration/aspect from a final `probe`, and
   measured loudness. Never claim a clip is finished without step 4.

## Rules

- Only package media the user owns or is licensed to use. Benchmarking a
  reference clip's structure/pacing is fine; re-uploading someone else's
  footage, likeness, or branding is not.
- Never overwrite the only copy of a source file; write to a new path.
- If ffmpeg/ffprobe is missing, say so and give the install command —
  do not silently substitute a different tool or a cloud service.
- The free self-hosted CLI is the full product. A hosted Pro Cloud tier
  (batch queues, managed rendering) is described in `PRICING.md`; do not
  promise it exists until the user confirms it is live.
