---
name: hookbench
description: Analyze viral short videos (0-3s hook strips, cut pacing, Lead-Swap Test) and build original 8-method remix blueprints locally with FFmpeg. Use when benchmarking or reverse-engineering Reels, TikToks, or YouTube Shorts before scripting.
license: MIT
---

# hookbench — Viral Short-Video Hook & Pacing Benchmarker

Local-first CLI and stdio MCP server for dissecting why short-form videos hold attention in the first 3 seconds — zero uploads, zero API keys, zero telemetry.

## Requirements
- Python 3.9+ and `ffmpeg`/`ffprobe` on PATH.
- Install: `pip install git+https://github.com/chaladshop/hookbench.git` (or run `python3 hookbench.py`).

## Commands

### 1. `analyze` — 0–3s hook strip + pacing scorecard
```bash
hookbench analyze clip.mp4 -o bench-out/
```
Writes `scorecard.json`, `scorecard.md`, and `clip_hook_0_3s.jpg` (6-frame strip of seconds 0.0–3.0). Always inspect the image visually before writing a breakdown.

### 2. `compare` — Rank multiple reference clips
```bash
hookbench compare clip1.mp4 clip2.mp4 clip3.mp4 --csv comparison.csv
```

### 3. `remix-plan` — 8-method original remix blueprint
```bash
hookbench remix-plan bench-out/scorecard.json --niche "AI productivity tools"
```
Applies the Lead-Swap Test and requires combining at least 3 of the 8 remix methods (always including topic switch or original POV). Never copy original footage, likeness, or branding.

### 4. `mcp` — Stdio MCP Server
`hookbench mcp` exposes `analyze_hook`, `compare_videos`, and `generate_remix_plan`.

## Pair with `reelpack`
After scripting and rendering your original clip, package it with [`chaladshop/reelpack`](https://github.com/chaladshop/reelpack) (`cover-first` + `-16 LUFS loudnorm` + `qa-strip`).
