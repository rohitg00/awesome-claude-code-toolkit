# Render & Token Guard Skill

> **Rulebook for projects involving heavy media processing, video rendering (Remotion/FFmpeg), or 3D/WebGL on laptops.**
> Run `/render-and-token-guard` in your AI agent to verify compliance.

---

## Overview

Heavy rendering tasks (video, 3D, ML inference) destroy agent context windows and burn API tokens. This skill enforces strict delegation rules: **the agent plans, the user executes**.

**Core Principle**: *Agent sessions are for code, not compute.*

---

## 1. Mandatory Delegation Rules

### ❌ NEVER Run in Agent Session

| Command Category | Examples | Reason |
|------------------|----------|--------|
| **Video rendering** | `npx remotion render`, `ffmpeg -i input.mp4 ...`, `node render.js` | Minutes-hours of output, thousands of tokens |
| **Dev servers** | `npm run dev`, `next dev`, `vite dev` | Infinite output, blocks session |
| **Production builds** | `npm run build`, `next build`, `turbo run build` | Verbose output, 10k+ tokens |
| **ML training/inference** | `python train.py`, `ollama run`, `python -m torch` | Long-running, GPU memory |
| **3D/WebGL baking** | `blender -b`, `three.js` build scripts | Heavy compute, verbose logs |
| **Database migrations (heavy)** | `prisma migrate deploy` on large DB | Can hang, verbose |
| **Docker builds** | `docker build`, `docker compose up --build` | Layer output floods context |
| **Test watchers** | `vitest --watch`, `jest --watch`, `playwright test --headed` | Continuous output |

### ✅ ALWAYS Delegate to User Terminal

```bash
# Agent says: "Run this in your terminal:"
npm run build
# or
npx remotion render src/Video.tsx output/video.mp4 --concurrency=4
# or
ffmpeg -i input.mp4 -c:v libx264 -preset fast -crf 23 output.mp4
```

### Agent's Role: Plan & Validate Only

| Agent Does | User Does |
|------------|-----------|
| Write render scripts/configs | Execute render commands |
| Design FFmpeg filter chains | Run FFmpeg |
| Create Remotion compositions | Run `remotion render` |
| Write GPU shader code | Run WebGL/Three.js app |
| Configure CI/CD for renders | Push to trigger CI |
| **Validate output** (check file exists, size, duration) | **Run the actual compute** |

---

## 2. Token-Safe Agent Patterns

### Pattern: Render Script Generation

```typescript
// Agent creates this file - user runs it
// scripts/render-video.ts
import { renderMedia, selectComposition } from '@remotion/renderer';
import { Video } from '../src/components/Video';

async function main() {
  const composition = await selectComposition({
    serveUrl: 'http://localhost:3000', // User must run `remotion preview` first
    id: 'main-video',
    inputProps: { title: 'My Video', data: [...] },
  });

  await renderMedia({
    composition,
    serveUrl: 'http://localhost:3000',
    codec: 'h264',
    outputLocation: 'output/video.mp4',
    inputProps: { title: 'My Video', data: [...] },
    // Token-safe settings:
    concurrency: 4,           // Don't max out CPU
    logLevel: 'warn',         // Reduce output
    onProgress: ({ progress }) => {
      if (progress % 10 === 0) console.log(`${Math.round(progress * 100)}%`);
    },
  });
}

main().catch(console.error);
```

**Agent outputs**: "Created `scripts/render-video.ts`. Run with: `npx tsx scripts/render-video.ts` (after starting `remotion preview` in another terminal)."

### Pattern: FFmpeg Command Generation

```typescript
// Agent creates this - user copies to terminal
// scripts/ffmpeg-commands.ts
export const ffmpegCommands = {
  // Fast encode for preview
  preview: `ffmpeg -i input.mp4 -c:v libx264 -preset veryfast -crf 28 -c:a aac -b:a 128k -y preview.mp4`,

  // Production quality
  production: `ffmpeg -i input.mp4 -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k -movflags +faststart -y output.mp4`,

  // Web-optimized (H.264 + AAC, faststart)
  web: `ffmpeg -i input.mp4 -c:v libx264 -preset slow -crf 22 -profile:v high -level 4.1 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart -y output.web.mp4`,

  // Extract frames (for thumbnails)
  thumbnails: `ffmpeg -i input.mp4 -vf "fps=1,scale=320:-1" -y thumbs/thumb_%04d.jpg`,

  // Audio only
  audio: `ffmpeg -i input.mp4 -vn -c:a libmp3lame -q:a 2 -y audio.mp3`,
};
```

**Agent outputs**: "Run `ffmpegCommands.production` in your terminal. Estimated time: 2-5 min depending on video length."

### Pattern: Validation Only (No Execution)

```typescript
// Agent validates output AFTER user runs render
// scripts/validate-render.ts
import { statSync } from 'fs';
import ffprobe from 'ffprobe';
import ffprobeStatic from 'ffprobe-static';

export async function validateRender(outputPath: string, expectedDurationSec: number) {
  // 1. File exists and has size
  const stats = statSync(outputPath);
  if (stats.size === 0) throw new Error('Output file is empty');
  if (stats.size < 10000) throw new Error('Output file suspiciously small');

  // 2. Probe with ffprobe (fast, minimal output)
  const info = await ffprobe(outputPath, { path: ffprobeStatic.path });

  const videoStream = info.streams.find(s => s.codec_type === 'video');
  if (!videoStream) throw new Error('No video stream found');

  const duration = parseFloat(videoStream.duration || '0');
  const durationDiff = Math.abs(duration - expectedDurationSec);

  if (durationDiff > 2) {
    throw new Error(`Duration mismatch: expected ${expectedDurationSec}s, got ${duration}s`);
  }

  console.log(`✅ Validated: ${outputPath}`);
  console.log(`   Duration: ${duration.toFixed(1)}s (expected ${expectedDurationSec}s)`);
  console.log(`   Resolution: ${videoStream.width}x${videoStream.height}`);
  console.log(`   Codec: ${videoStream.codec_name}`);
  console.log(`   Size: ${(stats.size / 1024 / 1024).toFixed(1)} MB`);
}
```

**Agent says**: "After you run the render, I'll validate the output with `npx tsx scripts/validate-render.ts output/video.mp4 30`."

---

## 3. Fast Encoding Presets

### Video (FFmpeg/Remotion)

| Use Case | Preset | CRF | Notes |
|----------|--------|-----|-------|
| **Preview/iteration** | `veryfast` / `ultrafast` | 28-30 | Fastest encode, larger file |
| **Development** | `fast` | 25-28 | Good balance |
| **Production (web)** | `medium` / `slow` | 20-23 | Best quality/size |
| **Archive** | `veryslow` | 18-20 | Maximum quality |

**Remotion-specific**:

```typescript
// remotion.config.ts
export const remotionConfig = {
  // Fast preview renders
  preview: {
    codec: 'h264',
    crf: 28,
    preset: 'veryfast',
    concurrency: 2,
  },

  // Production renders
  production: {
    codec: 'h264',
    crf: 22,
    preset: 'medium',
    concurrency: 4, // Adjust for CPU cores
  },

  // High quality (4K, archival)
  highQuality: {
    codec: 'h264',
    crf: 18,
    preset: 'slow',
    concurrency: 2,
  },

  // ProRes for editing
  prores: {
    codec: 'prores',
    profile: 'prores_ks',
    preset: 'medium',
  },
};
```

### 3D/WebGL (Three.js, Babylon.js)

| Scenario | Recommendation |
|----------|----------------|
| **Local dev** | Use `requestAnimationFrame` loop, cap at 30fps via `setTimeout` |
| **Shadow maps** | Disable on laptop; use baked shadows or screen-space AO |
| **Post-processing** | Limit to 1-2 passes (FXAA + tone mapping); avoid bloom/SSAO |
| **Textures** | Max 2K on laptop; use compressed formats (KTX2/Basis) |
| **GPU memory** | Monitor with `chrome://gpu`; keep < 2GB VRAM usage |

```typescript
// Agent suggests this config for laptop-friendly 3D
const laptopRenderConfig = {
  // Render loop
  targetFPS: 30,
  useRAF: true,

  // Shadows (disable on battery)
  shadows: navigator.hardwareConcurrency >= 8,
  shadowMapSize: 1024, // Not 2048/4096

  // Post-processing
  postProcessing: ['fxaa', 'tonemapping'],
  // No: bloom, ssao, ssr, dof, motion blur

  // Textures
  maxTextureSize: 2048,
  useCompressedTextures: true,

  // Level of detail
  lodBias: 1.5, // Lower detail at distance
};
```

---

## 4. Artifact Cleanup Rules

### Temporary Files That Must Be Cleaned

| Artifact | Location | Cleanup Trigger |
|----------|----------|-----------------|
| Remotion cache | `.remotion/cache/` | After each render |
| FFmpeg temp segments | `/tmp/ffmpeg*/`, `*.ts` | After concat |
| Three.js texture cache | `localStorage`, `indexedDB` | On unload |
| WebGL shader cache | Browser cache | Manual clear |
| Node.js build artifacts | `dist/`, `.next/`, `build/` | Before commit |
| Test screenshots/videos | `test-results/`, `playwright-report/` | After CI |

### Cleanup Script Template

```bash
#!/usr/bin/env bash
# scripts/cleanup-render-artifacts.sh
# Run after rendering completes

set -euo pipefail

echo "Cleaning render artifacts..."

# Remotion cache
rm -rf .remotion/cache
rm -rf .remotion/chunks

# FFmpeg temp files
rm -f /tmp/ffmpeg* 2>/dev/null || true
rm -f *.ts *.m3u8 2>/dev/null || true

# Build outputs (keep if needed for deployment)
# rm -rf dist .next build

# Test artifacts
rm -rf test-results playwright-report coverage

# OS temp
find /tmp -maxdepth 1 -name 'remotion-*' -user "$USER" -mtime +1 -exec rm -rf {} + 2>/dev/null || true

echo "Cleanup complete"
```

**Agent enforces**: "Add `cleanup-render-artifacts.sh` to your `package.json` post-render script."

---

## 5. Laptop-Specific Guardrails

### Battery & Thermal Protection

```typescript
// Agent adds this to render scripts
async function checkSystemHealth(): Promise<{ ok: boolean; warnings: string[] }> {
  const warnings: string[] = [];

  // Check battery (Linux/macOS)
  try {
    const { stdout } = await execa('pmset', ['-g', 'batt']); // macOS
    // Or: upower -i /org/freedesktop/UPower/devices/battery_BAT0 (Linux)
    if (stdout.includes('discharging') && !stdout.includes('100%')) {
      warnings.push('Running on battery - consider plugging in for long renders');
    }
  } catch {}

  // Check thermal (macOS)
  try {
    const { stdout } = await execa('osascript', ['-e', 'tell application "System Events" to get (do shell script "istats cpu temp")']);
    const temp = parseFloat(stdout);
    if (temp > 85) warnings.push(`CPU at ${temp}°C - thermal throttling likely`);
  } catch {}

  // Check memory
  const mem = process.memoryUsage();
  if (mem.heapUsed > 2 * 1024 * 1024 * 1024) {
    warnings.push('Node heap > 2GB - risk of OOM');
  }

  return { ok: warnings.length === 0, warnings };
}
```

### Concurrency Limits

| Machine Type | Max Concurrency | FFmpeg Threads |
|--------------|-----------------|----------------|
| **MacBook Air (M1/M2)** | 2 | 2 |
| **MacBook Pro (M1/M2/M3)** | 4 | 4 |
| **Windows laptop (integrated GPU)** | 2 | 1 |
| **Windows laptop (dGPU)** | 4 | 4 |
| **Linux laptop** | `nproc - 1` | `nproc - 1` |

```typescript
// Agent calculates safe concurrency
function getSafeConcurrency(): number {
  const cpus = navigator.hardwareConcurrency || require('os').cpus().length;
  const isLaptop = /laptop|notebook/i.test(navigator.userAgent) ||
                   require('fs').existsSync('/sys/class/power_supply/BAT0');

  if (isLaptop) return Math.max(1, cpus - 2);
  return cpus;
}
```

---

## 6. CI/CD Offloading (The Right Way)

### GitHub Actions for Heavy Renders

```yaml
# .github/workflows/render.yml
name: Render Video
on:
  workflow_dispatch:
    inputs:
      composition:
        description: 'Composition ID'
        required: true
        type: string
      props:
        description: 'JSON input props'
        required: false
        type: string

jobs:
  render:
    runs-on: ubuntu-latest
    timeout-minutes: 60
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Install FFmpeg
        run: sudo apt-get update && sudo apt-get install -y ffmpeg

      - name: Build
        run: npm run build

      - name: Render
        env:
          COMPOSITION: ${{ github.event.inputs.composition }}
          PROPS: ${{ github.event.inputs.props }}
        run: |
          npx remotion render \
            --serve-url=http://localhost:3000 \
            --codec=h264 \
            --crf=22 \
            --preset=medium \
            --concurrency=4 \
            --output=output/video.mp4 \
            "$COMPOSITION" \
            "$PROPS"

      - name: Upload artifact
        uses: actions/upload-artifact@v4
        with:
          name: rendered-video
          path: output/video.mp4
          retention-days: 7
```

**Agent rule**: "For renders > 30 seconds, use CI. Never run production renders locally."

---

## 7. Checklist for Agent Sessions

Run `/render-and-token-guard` to verify:

- [ ] **No heavy commands** in agent session (build, render, dev, docker, train)
- [ ] **Render scripts generated** as files, not executed inline
- [ ] **FFmpeg commands** output as copy-paste strings
- [ ] **Validation scripts** created for post-render verification
- [ ] **Fast presets** used for iteration (veryfast/fast, CRF 28+)
- [ ] **Production presets** documented (medium/slow, CRF 20-23)
- [ ] **Concurrency limited** for laptop (max 2-4)
- [ ] **Cleanup script** exists and is referenced in package.json
- [ ] **CI workflow** exists for production renders
- [ ] **Health checks** in render scripts (battery, thermal, memory)
- [ ] **3D/WebGL config** has laptop fallbacks (shadows off, reduced post-proc)
- [ ] **Token budget noted**: "This render will take ~X min, use CI for production"

---

## Quick Reference

| Task | Agent Action | User Action |
|------|--------------|-------------|
| Create Remotion composition | Write TSX component | — |
| Configure render settings | Write `remotion.config.ts` | — |
| **Execute render** | **FORBIDDEN** | Run `npx remotion render ...` |
| Design FFmpeg filter | Write filter chain in TS | — |
| **Run FFmpeg** | **FORBIDDEN** | Paste command in terminal |
| Validate output | Write validation script | Run validation script |
| Clean artifacts | Write cleanup script | Run cleanup (or auto via post-script) |
| Production render | Write CI workflow | Trigger via GitHub Actions |

---

## Running the Audit

```bash
# In your AI agent session
/render-and-token-guard
```

The agent will scan for violations (executed heavy commands, missing cleanup, no CI workflow) and provide remediation.

---

## References

- [Remotion Rendering Docs](https://www.remotion.dev/docs/rendering)
- [FFmpeg Preset Guide](https://trac.ffmpeg.org/wiki/Encode/H.264)
- [Three.js Performance Tips](https://threejs.org/docs/#manual/en/intro/Performance-tips)
- [GitHub Actions for Media](https://github.com/marketplace/actions?query=video)
- [WebGPU for Compute](https://webgpu.io/) — future alternative to local GPU

---

*Part of prod-ready-agent — https://github.com/mamytov1106-sketch/prod-ready-agent
