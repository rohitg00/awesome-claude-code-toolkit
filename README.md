<div align="center">
  <h1>Claude Code Toolkit</h1>
  <p><strong>Installable plugins, agents, and skills for Claude Code.</strong><br>
  Start with one tool, or explore the community catalog.</p>
  <p>
    <a href="https://trendshift.io/repositories/21839"><img src="https://trendshift.io/api/badge/repositories/21839" alt="GitHub Trending: #1 Repository of the Day" width="250" height="55"></a>
  </p>
  <p>
    <a href="https://github.com/sindresorhus/awesome"><img src="https://img.shields.io/badge/Awesome-list-8a63d2?style=flat-square" alt="Awesome list"></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache%202.0-2563eb?style=flat-square" alt="Apache 2.0 license"></a>
    <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/PRs-welcome-15803d?style=flat-square" alt="Pull requests welcome"></a>
    <a href="https://github.com/rohitg00/awesome-claude-code-toolkit/commits/main/README.md"><img src="https://img.shields.io/badge/Updated-Dec%202026-2563eb?style=flat-square" alt="Updated December 2026"></a>
    <a href="#project-structure"><img src="https://img.shields.io/badge/Files-699-8a63d2?style=flat-square" alt="699 tracked files"></a>
  </p>
  <p>
    <a href="#quick-install">Quick Install</a> ·
    <a href="#plugins">Plugins</a> ·
    <a href="#agents">Agents</a> ·
    <a href="#skills">Skills</a> ·
    <a href="#mcp-configs">MCP Configs</a> ·
    <a href="#hooks">Hooks</a>
  </p>
</div>

---

## Quick Install

**Install a plugin** — run these in Claude Code:

```bash
/plugin marketplace add rohitg00/awesome-claude-code-toolkit
/plugin install smart-commit@claude-code-toolkit
```

**Use individual toolkit files** — clone the repository:

```bash
git clone https://github.com/rohitg00/awesome-claude-code-toolkit.git \
  "$HOME/.claude/plugins/claude-code-toolkit"
```

Then [install a skill](#installing-skills) in your project or run the [interactive setup](#setup) for your account.

---

## Table of Contents

- [Plugins](#plugins) (341 listed)
- [Agents](#agents) (136 bundled)
- [Skills](#skills) (44 bundled) and [Community Skills](#community-skills) (187 listed)
- [Commands](#commands) (42)
- [Hooks](#hooks) (20 bundled scripts)
- [Rules](#rules) (15)
- [Templates](#templates) (7)
- [MCP Configs](#mcp-configs) (31)
- [Contexts](#contexts) (5)
- [Examples](#examples) (3)
- [Companion Apps & GUIs](#companion-apps--guis) (134)
- [Ecosystem](#ecosystem) (187)
- [Setup](#setup)
- [Resources](#resources) (17)
- [Related Awesome Lists](#related-awesome-lists) (13)
- [Star History](#star-history)
- [Contributing](#contributing)

---

## Plugins

The catalog lists 341 bundled and community plugins. The Claude Code marketplace registers 122 installable plugins; community listings can have their own installation instructions.

### Featured

| Plugin | Stars | Description |
|--------|-------|-------------|
| [pro-workflow](https://github.com/rohitg00/pro-workflow) | 3,000+ | Battle-tested Claude Code workflows from power users. Self-correcting memory, parallel worktrees, wrap-up rituals, 8 hook types, 5 agents, and the 80/20 AI coding ratio. Install: `/plugin marketplace add rohitg00/pro-workflow` |
| [gstack](https://github.com/garrytan/gstack) | 100,000+ | Garry Tan's exact Claude Code setup: 6 opinionated tools that serve as CEO, Eng Manager, Release Manager, and QA Engineer. |

### All Plugins

GitHub projects are ordered by repository stars; bundled plugins and entries without a GitHub repository follow.

| Plugin | Description |
|--------|-------------|
| [claude-mem](https://github.com/thedotmack/claude-mem) | Automatically captures everything Claude does, compresses with AI, injects relevant context into future sessions. SQLite + full-text search. 35,900+ stars |
| [wshobson/agents](https://github.com/wshobson/agents) | 112 specialized agents, 16 multi-agent workflow orchestrators, 146 skills, 79 tools in 72 focused plugins. 31,300+ stars |
| [oh-my-claudecode](https://github.com/Yeachan-Heo/oh-my-claudecode) | Teams-first multi-agent orchestration. 19 specialized agents, 28 skills. Full autonomous execution, Socratic questioning, N coordinated agents. 9,900+ stars |
| [vibe-kanban](https://github.com/BloopAI/vibe-kanban) | Kanban-based orchestration for 10+ coding agents (Claude Code, Codex, Gemini CLI, Copilot, Amp). Isolated git worktrees per agent, inline diff review. 23,200+ stars |
| [opcode](https://github.com/winfunc/opcode) | Tauri 2 desktop GUI and toolkit for Claude Code. Manage sessions, create custom agents with visual editor, usage analytics, MCP integration. 21,000+ stars |
| [ccusage](https://github.com/ryoppippi/ccusage) | CLI for analyzing Claude Code/Codex usage from local JSONL files. Daily, monthly, session, billing-window reports. Offline, zero API calls. 11,500+ stars |
| [claude-code-system-prompts](https://github.com/Piebald-AI/claude-code-system-prompts) | Extracted system prompts from Claude Code -- 18 builtin tool descriptions, sub-agent prompts, utility prompts. Updated for each release. 5,900+ stars |
| [claude-context](https://github.com/zilliztech/claude-context) | Semantic code search MCP server by Zilliz (Milvus creators). Hybrid BM25 + dense vector search. ~40% token reduction. 5,600+ stars |
| [ccpm](https://github.com/automazeio/ccpm) | Project management using GitHub Issues + Git worktrees for parallel agent execution. Issue-analyze, epic-start, epic-merge commands. 7,600+ stars |
| [peon-ping](https://github.com/PeonPing/peon-ping) | Warcraft III Peon voice notifications (+ StarCraft, Portal, Zelda) for Claude Code and other agents. Desktop banners, auto-detects SSH/devcontainers. 3,900+ stars |
| [toprank](https://github.com/nowork-studio/toprank) | SEO + Google Ads plugin for Claude Code. Pulls real Search Console data and Google Ads API data, audits traffic and wasted ad spend, rewrites meta tags, generates JSON-LD schema, and ships the fixes. 9 skills across SEO, Ads, and cross-model review |
| [claude-hooks-mastery](https://github.com/disler/claude-code-hooks-mastery) | Complete mastery guide for Claude Code hooks -- UV single-file Python scripts, sub-agents, meta-agent, team-based validation, AI-generated audio feedback. 3,300+ stars |
| [claude-supermemory](https://github.com/supermemoryai/claude-supermemory) | Persistent memory across sessions and projects using Supermemory. User profile injection at session start, automatic conversation capture. 2,300+ stars |
| [myclaude](https://github.com/stellarlinkco/myclaude) | Multi-agent orchestration routing tasks to Claude Code, Codex, Gemini, and OpenCode based on complexity. OmO skill for intelligent routing. 2,400+ stars |
| [brooks-lint](https://github.com/hyhmrright/brooks-lint) | AI code reviews grounded in six classic engineering books (Brooks, Fowler, Martin, McConnell, Hunt & Thomas, Evans). Diagnoses code across 6 decay risk dimensions with structured findings (Symptom → Source → Consequence → Remedy). Supports PR review, architecture audit, tech debt assessment, and test quality review. v0.6 adds Mermaid dependency graphs. |
| [codesight](https://github.com/Houseofmvps/codesight) | CLI token optimizer and AI context generator. Scans codebases to extract routes, schema, components, and dependencies for Claude Code, Cursor, Copilot, Codex, and Windsurf. 9x–13x token reduction. Zero runtime dependencies. `npx codesight` |
| [claude-code-mcp](https://github.com/steipete/claude-code-mcp) | Run Claude Code as a one-shot MCP server -- an agent in your agent. Permissions bypassed automatically. By Peter Steinberger. 1,100+ stars |
| [ccmanager](https://github.com/kbwo/ccmanager) | Coding agent session manager supporting Claude Code, Gemini CLI, Codex, Cursor, Copilot, Cline, OpenCode, Kimi CLI. Smart auto-approval via Haiku, devcontainer support. 940+ stars |
| [claude-forge](https://github.com/sangrokjung/claude-forge) | "oh-my-zsh for Claude Code". Complete toolkit: 11 agents, 33 commands, 24 skills, 15 hooks (covering 21 lifecycle events) + 9 opt-in examples, 9 rules, 4 MCP servers (playwright, context7, jina-reader, chrome-devtools@0.23.0), statusLine. One install via `curl ... install.sh` or `/plugin marketplace add sangrokjung/claude-forge`. Includes TDD workflow, multi-reviewer pipeline (codex/gemini/security/architect), Chrome DevTools Lighthouse audits, 4-way independent skeptical review. Submitted to anthropics/claude-plugins-official. MIT. |
| [claude-notifications-go](https://github.com/777genius/claude-notifications-go) | Cross-platform smart notifications -- 6 types, click-to-focus, context analysis, webhooks. Single Go binary, zero deps. 340+ stars |
| [onWatch](https://github.com/onllm-dev/onwatch) | Open-source Go CLI that tracks AI API quota usage across 7 providers (Synthetic, Z.ai, Anthropic, Codex, GitHub Copilot, MiniMax, Antigravity) with a background daemon (<50 MB RAM), zero telemetry, and a Material Design 3 web dashboard |
| [CortexDB](https://github.com/liliang-cn/cortexdb) | Memory across Claude Code and Codex sessions: hooks recall relevant memories on each prompt. AI memory and a knowledge graph in one SQLite file: vector + FTS5 hybrid search, RAG, scoped agent memory, RDF/SPARQL/SHACL and Cypher, 80+ tools. Pure Go, one binary with no Python or Node to set up, and it works without an embedding model. Optional gRPC server lets several machines share one brain. MIT. Install: `/plugin marketplace add liliang-cn/cortexdb` then `/plugin install cortexdb@cortexdb` |
| [chief](https://github.com/MiniCodeMonkey/chief) | CLI that wraps Claude Code in a loop. Define a PRD, run chief, go do anything else. Commits after each task, picks up where it left off. Homebrew installable. 380+ stars |
| [wenlan](https://github.com/7xuanlu/wenlan) | Local-first, source-backed AI knowledge base and LLM wiki. Distills agent work into maintained, citation-gated wiki pages served over MCP to Claude Code, Codex, Cursor and other clients. Rust, Apache 2.0 |
| [cozempic](https://github.com/Ruya-AI/cozempic) | ✨ v1.2.x — Self-updating now, atomic writes, strict session guard, zero false positives on team detection. 13 pruning strategies, Agent Team protection, MCP server, JSONL doctor. Install: `/plugin marketplace add Ruya-AI/cozempic` |
| [humanizer-skill](https://github.com/Aboudjem/humanizer-skill) | Shows which words make a draft sound like AI (55 named patterns), then rewrites it in one of five voices: casual, professional, technical, warm or blunt. Optional 0 to 100 score. A Markdown skill that makes no web requests of its own. Install: `/plugin marketplace add Aboudjem/10x` then `/plugin install humanizer@10x`. MIT |
| [ClickHouse Loom](https://github.com/ClickHouse/loom) | Open-source self-hosted context plane for coding agents: shared memory, indexed code, and docs on one ClickHouse server, flagging stale memories when code changes |
| [claude-cybersecurity](https://github.com/AgriciDaniel/claude-cybersecurity) | AI-powered cybersecurity code review with 8 parallel agents. OWASP 2025, CWE Top 25, MITRE ATT&CK, 11 languages, 5 compliance frameworks, threat intelligence. Zero config. MIT |
| [DashClaw](https://github.com/ucsandman/DashClaw) | Fail-closed approval layer for unattended Claude Code runs. PreToolUse hooks guard each tool call against org policy before it executes (exit 2 on block), with one-click remote approval from web, phone PWA, Telegram, or Discord, a signed replayable decision ledger, and prompt-injection scanning on by default. Plugin + hooks installer, MIT. |
| [ditto](https://github.com/ohad6k/ditto) | Mines local Claude Code and Codex histories into private, evidence-backed user profiles. Native Claude Code and Codex plugins, CLI, and local MCP server. |
| [memory-eternal](https://github.com/EternalNight996/memory-eternal) | Local-first long-term memory for Claude Code: conversations distill into knowledge cards, agents propose and humans approve, only approved cards are ever recalled. Recall runs on SQLite FTS5/BM25 with zero model calls (measured p50 2.3 ms over 2,321 cards), every status change lands in an immutable audit log; ships an MCP server, hooks and a skill, one vault shared with Codex and Cursor. |
| [unslop](https://github.com/MohamedAbdallah-14/unslop) | Removes AI writing tells (tricolons, em-dash pileups, hedging stacks, sycophancy openers, stock vocabulary). Split lint/rewrite modes — run detection-only passes on your own text without rewriting. Five intensity levels. MIT licensed |
| [ORCH](https://github.com/oxgeneral/ORCH) | CLI runtime orchestrating Claude Code, Codex, and Cursor as typed agent teams with state machine (todo→review→done), auto-retry, inter-agent messaging, goals, and TUI dashboard |
| [production-grade](https://github.com/nagisanzenin/claude-code-production-grade-plugin) | 14-agent autonomous pipeline — PM, Architect, Backend, Frontend, QA, Security, Code Review, DevOps, SRE, Data Scientist, Technical Writer, Skill Maker, Polymath co-pilot. Two-wave parallel execution, brownfield-safe. |
| [TabRetake](https://github.com/gnawbit/tabretake) | Turn editable JSON steps into repeatable web app demo GIFs and 9:16 videos — demo-as-code for READMEs, with an Agent Skill for Claude Code, Codex and Cursor. |
| [taskade](https://github.com/taskade/mcp) | Official Taskade plugin: the hosted Taskade MCP server (`https://www.taskade.com/mcp`, OAuth) and agent skills to work with projects, tasks, AI agents and automations, and to send a Taskade Genesis app build to Taskade EVE. Works on every Taskade plan with a daily call limit. MIT. Install: `/plugin marketplace add taskade/mcp` then `/plugin install taskade@taskade` |
| [firmable-gtm-skills](https://github.com/Firmable/firmable-mcp-gtm-skills) | Plugin marketplace with 22 B2B sales and prospecting skills (account intel, prospecting, CRM hygiene, market planning) built on Firmable data. |
| [skills-janitor](https://github.com/khendzel/skills-janitor) | Audit, usage-track and swipe-triage your Claude Code + Codex skills — honest always-loaded vs on-demand token costs. 5 commands, zero dependencies. |
| [claude-rank](https://github.com/Houseofmvps/claude-rank) | SEO/GEO/AEO audit plugin — tells you why AI won't cite your site, then auto-fixes robots.txt, sitemap.xml, llms.txt, and JSON-LD. 170+ rules across 10 scanners, zero config |
| [supaseo-mcp](https://github.com/Learnmore-smart/supaseo-mcp) | Free open-source GEO/SEO audit MCP server for Claude Code, Codex, and Cursor — 4 zero-key local audits (16 AI crawler robots.txt, llms.txt, sitemap, Meta/JSON-LD/SSR) plus optional SupaSEO Cloud 12-engine AI citation tracking and full-site Fix Packs. MIT. `claude mcp add supaseo -- npx -y supaseo-mcp` |
| [whatsapp-claude-plugin](https://github.com/Rich627/whatsapp-claude-plugin) | WhatsApp channel plugin for Claude Code -- connects as a linked device via Baileys v7 with bidirectional messaging, full media support, voice transcription, permission relay, and access control |
| [cup](https://github.com/krodak/clickup-cli) | ClickUp CLI for AI agents with task management, sprints, and time tracking |
| [ux](https://github.com/Laith0003/ux-skill) | Design intelligence for Claude Code: 25 slash commands, 5 sub-agents, deterministic 152-rule anti-slop linter (no LLM), 160 brand specs (Apple, Stripe, Linear, Figma, Tesla and more). Anti-AI-slop. MIT. |
| [verdict](https://github.com/ArtJack/verdict) | Skeptical QA agent with memory -- baseline then delta runs (NEW/REGRESSED/RESOLVED), every red test classified, flaky tests quarantined with an expiry, evidence-cited verdicts. Never edits your code (no Edit tool, write-scope hook, strict Bash guard). Ships a read-only MCP server over the QA state, an exit-code CI release gate, and a scored eval suite with published misses. Python stdlib only, MIT |
| [authsome](https://github.com/agentrhq/authsome) | Local credential broker for AI agents. Log in once via OAuth2 or API key, encrypted vault stores credentials, local proxy injects them at request time so Claude Code never sees raw secrets. 45 providers bundled (GitHub, Google, OpenAI, Linear, Slack, Notion, Resend, Stripe, ...). Ships marketplace.json + SKILL.md. Install: `/plugin marketplace add agentrhq/authsome` then `/plugin install authsome@authsome`. |
| [manifest-dev](https://github.com/doodledood/manifest-dev) | Manifest-driven workflows: /figure-out adversarial understanding, /define acceptance criteria, /do execution with an independent verifier per criterion |
| [cortex](https://github.com/cdeust/Cortex) | Persistent memory for Claude Code — neuroscience-backed retrieval with thermodynamic decay, backed by 41 published papers. PostgreSQL + pgvector + sentence-transformers. 6 lifecycle hooks (SessionStart, UserPromptSubmit, PostToolUse, SessionEnd, Notification, SubagentStart), hierarchical recall, causal chains, knowledge graph navigation. Install and forget. |
| [Forward Deployed Selling](https://github.com/vonarmen-wq/forward-deployed-selling) | Sales execution for Claude Code. Thirteen /fds commands research an account from what it publishes, write the message, score the deal and coach the next step. Every figure carries its source or method. |
| [AgentLint](https://github.com/0xmariowu/AgentLint) | Lint your repo for AI agent compatibility. 33 evidence-backed checks across 5 dimensions. Claude Code plugin. |
| [immich-photo-manager](https://github.com/drolosoft/immich-photo-manager) | Turn your self-hosted Immich photo library into a conversation — natural language search, geographic album curation, duplicate detection via perceptual hashing, library health audits, and interactive HTML galleries. 22 MCP tools, 11 skills, 5 slash commands |
| [ESP32-AI-Agent-Skill](https://github.com/ezrover/ESP32-AI-Agent-Skill) | Expert ESP32 embedded systems plugin — chip selection across 9 variants, GPIO validation with anti-bricking safety, Arduino/ESP-IDF code gen, LVGL v8–v9.5 refs, 60+ Waveshare board pinouts. Install: `claude /install-plugin https://github.com/ezrover/ESP32-AI-Agent-Skill` |
| [harness-engineering](https://github.com/Junhanliu-dev/harness-engineering) | Discovers an existing codebase's patterns and generates a Harness Engineering structure — rules, skills, agents, hooks, and a 10-stage pipeline — that constrains AI coders to match project conventions. TS/Go/Python boundary hooks, programmatic quality gates, sub-agent separation of execution and judgment. Install: `/plugin marketplace add Junhanliu-dev/harness-engineering` |
| [dna-claude-analysis](https://github.com/shmlkv/dna-claude-analysis) | Personal genome analysis toolkit that analyzes raw DNA data across 17 categories and generates a terminal-style HTML dashboard |
| [harness-evolver](https://github.com/raphaelchristi/harness-evolver) | LangSmith-native autonomous agent optimization. Multi-agent proposers evolve prompts, routing, tools, and architecture in isolated git worktrees. Install: `npx harness-evolver@latest` |
| [AutoSearch](https://github.com/0xmariowu/Autosearch) | Self-evolving deep research plugin for Claude Code -- 32 dedicated search channels (arXiv, GitHub, Reddit, HN, zhihu, bilibili, CSDN + 25 more), LLM-scored evaluation, cited reports in Markdown/HTML/Slides, cross-session learning. Zero API keys required |
| [RunAPI MCP Server](https://github.com/runapi-ai/mcp) | 130+ AI models for image, video, music, audio, and LLM generation from 18 providers. Free catalog tools for model discovery and pricing; authenticated tools for media task creation, polling, and LLM chat. Run with `npx @runapi.ai/mcp`. |
| [trailhead](https://github.com/ToRvaLDz/trailhead) | Runs a large project as a map of decision tickets on GitHub Issues, resolved one at a time by a discuss → plan → execute → verify engine with atomic commits, an optional cross-AI plan review, and a throwaway UI prototype step before UI code. Self-contained; works with Claude Code and Codex; needs only an authenticated gh CLI. |
| [WebMCP Kit](https://github.com/nekuda-ai/webmcp-kit) | Coding-agent plugin that maps a web app's user journeys in a visual Explorer, proposes WebMCP tools for approval, implements them through the app's own logic, and verifies each tool in a real browser. |
| [claude-cost-optimizer](https://github.com/Sagargupta16/claude-cost-optimizer) | Installable cost-mode skill (30-60% cost savings, up to 70% in strict mode) + 10 guides, 10 templates, budget hooks. Install: `npx skills add Sagargupta16/claude-cost-optimizer` |
| [mario-plugin](https://github.com/SimplibotAI/mario-plugin) | Breach and flaw alerts for the services and packages a project depends on, read and fixed by the agent. Plugin, MCP server and a GitHub Action that fails pull requests adding a compromised package. Hosted service with a free plan, MIT client |
| [armorclaude](https://github.com/armoriq/armorClaude) | Intent-based security plugin for Claude Code. Registers a structured plan per prompt and enforces a configurable policy on every tool call via hooks (PreToolUse, PostToolUse, UserPromptSubmit). Blocks shell commands and file edits that drift from the registered plan or match policy deny rules. Includes an MCP server exposing policy_read, policy_update, register_intent_plan, and an audit pipeline that streams tool-call telemetry to a backend. MIT, fail-closed defaults. |
| [b2-cloud-storage](https://github.com/backblaze-labs/claude-skill-b2-cloud-storage) | Manage Backblaze B2 cloud storage from the terminal: list buckets, audit usage, detect stale or large objects, review security posture, and safely clean up data. MIT. Install: `npx skills add backblaze-labs/claude-skill-b2-cloud-storage` |
| [VibeGuard](https://github.com/majiayu000/vibeguard) | Stop AI from hallucinating code. 88 rules + 13 hooks + 14 agents for real-time interception and static scanning across 5 languages |
| [claude-recap](https://github.com/hatawong/claude-recap) | Per-topic session memory using Shell hooks — archives each conversation topic as a separate Markdown summary. Two hooks, bash + Node.js, 100% local |
| [nopekit](https://github.com/neuman/nopekit) | Claude Code plugin for designing physical things (CAD, 3D printing, thermal, structures) where every check must prove it can fail. Turns requirements into claims and math/physics gates, each shipping a negative control, then produces an honest readiness report and project site. Packs: beam analysis, CAD solid/mesh checks, FDM print checks, fluids/buoyancy, thermal + flat-plate solar, OpenModelica, sourcing/BOM. Zero-dependency Python core, Apache-2.0. Install: `/plugin marketplace add neuman/nopekit` then `/plugin install nopekit` |
| [lightcms](https://github.com/jonradoff/lightcms) | AI-native CMS with 41 MCP tools for managing websites through natural language — pages, templates, assets, themes, collections, redirects, and more with full content versioning |
| [ThumbGate](https://github.com/IgorGanapolsky/ThumbGate) | Local-first PreToolUse firewall for AI coding agents. Blocks dangerous actions (`rm -rf`, secret writes, off-scope edits, force-push to main, cloud-egress of repo files) before they run, and turns a thumbs-down into an auto-promoted prevention rule that blocks the repeat across sessions and agents. Independent Critic/Rubric PostToolUse auto-judge captures structured 👎 without a human click. Works with Claude Code, Cursor, Codex, Gemini, Amp, Cline, OpenCode. SQLite+FTS5 lesson DB, Thompson Sampling, LanceDB vectors. MIT, `npx thumbgate init`. |
| [oss-autopilot](https://github.com/costajohnt/oss-autopilot) | Open source contribution manager — tracks PRs across repos, discovers issues, diagnoses CI failures, drafts maintainer responses. 7 agents, interactive commands, MCP server. Install: `/plugin marketplace add costajohnt/oss-autopilot` |
| [fluiddocs-deck-builder](https://github.com/FluidForm-ai/fluiddocs-deck-builder) | Builds single-file, type-correct HTML decks from a one-line brief, with PDF/PPTX import and inline editing. MIT, works with Codex and Gemini CLI. |
| [Data Olympus](https://github.com/knaisoma/data-olympus) | Governance-grade project knowledge MCP server and CLI for Claude Code and other coding agents. Reviewed rules, proposals, validity windows, and supersession-aware retrieval keep durable context auditable. |
| [fable-baton](https://github.com/realgarit/fable-baton) | Makes Fable 5 the orchestrator: Fable keeps judgment, tiered Opus/Sonnet/Haiku subagents do the labor, and hooks enforce the delegation (per-prompt reminder plus a deterministic inline-call counter with a CI functional test). MIT. |
| [weft](https://github.com/dioptx/weft) | Deterministic workflow tracking with event-sourced state — templates with skill chains, bounded loops, and per-step tool guards. Hooks block out-of-order tool calls; state survives compaction via an append-only event log. Stdlib-only Python core, 191 tests, MIT. Install: `/plugin marketplace add dioptx/weft` |
| [claudebase](https://github.com/rohithzr/claudebase) | Back up, restore, and sync your Claude Code config (settings, skills, agents, hooks, rules, memory, MCP) to a private GitHub repo. Named profiles, secret scanning, multi-machine conflict detection, automatic backups. 158 tests |
| [ccx](https://github.com/AaronWong1999/ccx/tree/main/plugins/ccx) | macOS menu bar app that hands a live task between Claude Code, Codex and Antigravity with its context attached; ships four Claude Code skills (to/from Codex, to/from Antigravity) so a closed 5-hour quota window does not cost the session |
| [nexus-agents](https://github.com/williamzujkowski/nexus-agents) | Intelligent orchestration platform routing tasks to Claude, Gemini, Codex, and OpenCode via Budget→TOPSIS→LinUCB composite router. 30 MCP tools (orchestrate, consensus voting, research pipelines), 12 expert agents, 17 skills, plugin-native `/agents` + hooks. Install: `/plugin marketplace add williamzujkowski/nexus-agents` |
| [logic-lens](https://github.com/hyhmrright/logic-lens) | Logic-first code review plugin for Claude Code — detects behavioral bugs via semi-formal execution tracing. Finds logic errors linters and type checkers miss. Structured findings: Premises → Trace → Divergence → Remedy with L1–L6 risk codes. Six skills: logic-review, logic-explain, logic-diff, logic-locate, logic-health, logic-fix-all. |
| [claude-code-hooks](https://github.com/yurukusa/claude-code-hooks) | 15 production-tested hooks from 160+ hours of autonomous operation. Destructive command blocker, branch guard, syntax check, context monitor, permission auto-approver. Bash, zero deps |
| [knowledge-graph](https://github.com/hilyfux/knowledge-graph) | Built on Anthropic internal engineering practices and Karpathy's AutoResearch methodology. A zero-dependency, git-native memory layer for Claude Code that persists learned context across sessions. Pure bash, ~3ms/event, privacy-first |
| [jarvis](https://github.com/Ramsbaby/jarvis) | Turns an idle Claude Max subscription into a 24/7 AI ops system — Discord bot, 76 scheduled tasks, 12 AI teams, local LanceDB RAG, 98% context compression via Nexus CIG, and 4-layer self-healing infrastructure. Uses `claude -p` headless mode at $0 extra cost. |
| [repo-visuals](https://github.com/livlign/claude-skills/tree/main/plugins/repo-visuals) | Designs bespoke GitHub README hero visuals — animated GIF or static PNG — through a structured discovery dialog. Retina capture via Puppeteer + ffmpeg. Heroes merged into HTMLHint, Terminal.Gui, ast-graph. |
| [deadweight](https://github.com/msertdev/deadweight) | Measures what your Claude Code setup adds to every request before you type, from your own session transcripts, and attributes it to each plugin, skill, MCP server and hook. `fix` disables unused plugins and hides unused skills, `scope` keeps plugins and skills used in only a few projects on just there (MCP servers it only advises on); backed up and undoable. Single Rust binary, no network. `cargo install deadweight` |
| [pulser](https://github.com/whynowlab/pulser) | Diagnostic CLI for Claude Code SKILL.md files — scans 8 rules, auto-classifies, prescribes fixes with templates, --fix with rollback |
| [claude-channel-instagram](https://github.com/riasistemas/claude-channel-instagram) | Instagram Graph API bridge for Claude Code -- comments, DMs, comment-to-DM bootstrap, audio transcription, pluggable extensions system. Official Meta API (no scraping). Apache-2.0, by RIA Systems (verified Meta Tech Provider). Landing: [claude-plugins.riasistemas.com.br/instagram](https://claude-plugins.riasistemas.com.br/instagram). Install: `/plugin marketplace add riasistemas/claude-plugins` then `/plugin install instagram@riasistemas` |
| [simmer](https://github.com/2389-research/simmer) | Iterative artifact refinement using judge subagents that score against user-defined criteria across multiple rounds |
| [ejentum-mcp](https://github.com/ejentum/ejentum-mcp) | Reasoning Harness for agentic AI: 4 MCP tools (reasoning, code, anti-deception, memory) over 679 engineered cognitive operations. Each call returns a structured scaffold the calling LLM ingests before its first token. Catches sycophancy, hallucination, and reasoning decay before they emerge. Companion `skills/` directory ships SKILL.md files for autonomous routing in Claude Code. MIT, free tier 100 calls. |
| [fractal](https://github.com/rmolines/fractal) | Recursive project management plugin. Decomposes any goal into verifiable predicates, works on the riskiest unknown first. Features `/fractal:run` (idempotent state machine), `/fractal:init`, `/fractal:patch`, dry run mode, and incremental decomposition with re-evaluation. |
| [review-squad](https://github.com/2389-research/review-squad) | Multi-perspective code review via dispatched subagent panels: experts, normie users, pedantic nitpickers, and real-user task runners |
| [preflight](https://github.com/preflight-dev/preflight) | 24-tool MCP server that catches vague prompts before they cost 2-3x in wrong→fix cycles. 12-category scorecards, correction pattern learning, cross-service contract awareness, session history search with LanceDB vectors, and cost estimation. `npx preflight-dev` |
| [axme-code](https://github.com/AxmeAI/axme-code) | Persistent project memory across sessions, architectural decisions with enforce levels, and pre-execution safety hooks that block dangerous commands at the harness level (not via prompts). Local-only storage, multi-repo workspace support, automatic knowledge extraction via background auditor. 100% on ToolEmu safety, 89% on LongMemEval at ~10x fewer tokens than competitors. |
| [OraClaw](https://github.com/Whatsonyourmind/oraclaw) | Decision intelligence MCP server — 12 tools with 19 ML algorithms (multi-armed bandits, constraint solvers, forecasters, risk models, Q-learning, A*, simulated annealing). Sub-25ms responses, deterministic, 945 tests. `npx @oraclaw/mcp-server` |
| [rubi](https://github.com/YURIBEDRAN/rubi) | Knowledge graph and context manager: compacts early with handoffs, maps the code with PageRank, stores decisions and gotchas in a temporal graph and recalls them on every prompt. Measured in a 90-session A/B benchmark. |
| [cc-safe-setup](https://github.com/yurukusa/cc-safe-setup) | One command (`npx cc-safe-setup`) to install 6 essential safety hooks in 10 seconds. Zero dependencies |
| [the-pragmatic-pm](https://github.com/marfoerst/the-pragmatic-pm) | PM leadership toolkit with 43 skills, 5 agents, 4 workflows. Covers PRD generation, OKR lifecycle, pricing, AI pricing, positioning, sales enablement, and quarterly planning. |
| [ai-notify](https://github.com/Helias/ai-notify) | Sound alerts when Claude Code, Codex, or opencode finish or need attention — only when the terminal is unfocused. Linux, macOS, and Windows, hook-based, one-command install |
| [tailtest](https://github.com/avansaber/tailtest) | Automatically generates and runs tests for every file Claude Code creates or modifies. PostToolUse hook detects changes, generates scenarios, runs them, and surfaces failures. 8 languages (Python, TypeScript, JavaScript, Go, Ruby, PHP, Java, Rust). Zero config, zero commands. |
| [continuous-improvement](https://github.com/naimkatiman/continuous-improvement) | Hooks and skills for coding agents: refuses destructive commands and blind edits, keeps a local log of tool calls, and loads saved lessons at session start. |
| [dodo-agent-plugin](https://github.com/dodopayments/dodo-agent-plugin) | Official Dodo Payments plugin: 8 integration skills (checkout, subscriptions, webhooks, usage-based billing, credits, license keys, BillingSDK, best practices) and 2 MCP servers (live API via browser OAuth + docs search, no auth). Multi-agent: Claude Code, Codex, Cursor, OpenCode |
| [notch-so-good](https://github.com/deepshal99/notch-so-good) | Pixel-art crab (Chawd) lives in your Mac's notch and watches Claude Code for you. Live session timers, color-coded notifications, 13 idle animations, mouse-reactive eyes, drowsiness system. Universal binary, one-line install: `npx notch-so-good`. MIT, 130+ users |
| [ui-ux-suite](https://github.com/Aboudjem/ui-ux-suite) | Finds the design bugs in your CSS, JSX, HTML and Tailwind. Each one gets its file, line, measured value and exact fix. WCAG 2.2 contrast, 12 weighted dimensions scored out of 10. CLI (`npx ui-ux-suite .`) plus an MCP server; no AI model or API key needed. MIT |
| [claw-army/claude-node](https://github.com/claw-army/claude-node) | Python subprocess bridge for Claude Code CLI, giving Python code direct access to Claude Code native capabilities via stream-json |
| [discoclaw](https://github.com/DiscoClaw/discoclaw) | Personal AI orchestrator that bridges Discord to Claude Code with durable memory, task tracking, and cron-based automation |
| [sitemd](https://github.com/sitemd-cc/sitemd) | Build websites from Markdown via MCP. 22 tools for creating pages, generating content, configuring settings, running SEO audits, and deploying static sites to Cloudflare Pages |
| [sessionmem](https://github.com/catfish-1234/sessionmem) | Local-first MCP server that watches coding sessions and injects a compact summary at the start of each new session. 85.6% token reduction, SQLite storage, no cloud. Works with Claude Code, Cursor, Cline, Windsurf |
| [chamnan](https://github.com/ArcticFox2029/chamnan) | Keeps engineering context in the repository so a new session reads instead of rediscovering — an architecture index, a reverse-dependency impact map, session hand-offs that carry only what was left unfinished, decisions/lessons/rules, and captured procedures, all plain markdown committed beside the code. Session start receives names and pointers under a token ceiling, never file bodies. Hardened against a synthetic 2,365-file corpus spanning 31 file types with comments in 8 writing systems: 15 bugs found and fixed, each with a regression check, and none of 92 planted credentials reached the index. No network, no account, no telemetry, no third-party packages — Python 3.8+ stdlib, 378 tests, MIT. Install: `claude plugin marketplace add ArcticFox2029/chamnan` then `claude plugin install chamnan@chamnan` |
| [building-multiagent-systems](https://github.com/2389-research/building-multiagent-systems) | Architecture patterns for multi-agent systems: orchestrator-worker, pipeline, debate, and MapReduce topologies |
| [jarvis-company-board](https://github.com/Ramsbaby/jarvis-company-board) | Real-time AI agent collaboration board built on Next.js 15 and SQLite WAL — 8 named AI board members debate decisions via SSE push, with a DEV task approval workflow and Railway deploy support. |
| [codebase-graph](https://github.com/Phoenixrr2113/codebase-graph) | Code intelligence MCP server — 42-language tree-sitter AST parsing, FalkorDB knowledge graphs, 0.944 MRR search quality. npm: `@anthropic/codegraph` |
| [Bouncer](https://github.com/buildingopen/bouncer) | Independent quality gate that uses Gemini to audit Claude Code's output. Includes Stop hook (automatic), quick audit skill, and deep audit with full tool access. One-liner install. |
| [clirank-mcp-server](https://github.com/alexanderclapp/clirank-mcp-server) ([npm](https://www.npmjs.com/package/clirank-mcp-server)) | API discovery for agents -- scores 210+ APIs on CLI-friendliness across 11 signals. Find the right API for any task via MCP tools or REST (`curl "https://clirank.dev/api/discover?q=send+emails"`). No auth required |
| [debian-packaging-agent-skill](https://github.com/cosgroveb/debian-packaging-agent-skill) | Debian packaging skill covering debhelper, debian/rules, package metadata, lintian, and multi-binary packages for Ruby (gem2deb), Python (pybuild), Rust (debcargo), and Go (dh-golang). Loads language-specific reference docs on demand. Apache 2.0 |
| [getburnd](https://github.com/garvitsurana271/burnd) | Local-first cost-control CLI for Claude Code. Reads `~/.claude/projects/*.jsonl`, identifies 8 leak patterns (verbose context, tool loops, large file re-reads), prints savings estimates, generates a shareable report URL. MIT, zero telemetry. |
| [idle-timing](https://github.com/clankercode/claude-inject-idle-time) | Injects hidden timing context (local time with UTC offset, idle seconds since last reply, previous-turn duration) into every user prompt so the model knows how long the conversation has been paused. Ships a statusline fragment for a live elapsed-time readout and a visible `[after Xm Ys]` note when you return from >10s idle. 57 tests, dual Unlicense/CC0. |
| [leapfrog-mcp](https://github.com/anthonybono21-cloud/leapfrog) | Multi-session browser MCP server -- 15 parallel isolated Chromium sessions so multiple Claude Code terminals can browse simultaneously. 37 tools for navigation, extraction, interaction, network interception, and session profiles. 797 tests. Install: `npx -y leapfrog-mcp` |
| [test-kitchen](https://github.com/2389-research/test-kitchen) | Parallel implementation exploration using competing subagents, with structured comparison and winner selection |
| [usage-limits](https://github.com/ridelink0/claude-code-usage-limits) | Plugin that puts the remaining 5-hour and weekly limits in front of Claude before every prompt, as turns of headroom rather than a percentage, and shows them as live bars beside the chat: a split-pane panel, a status line in Claude Code's own colours, and a VS Code view under the chat, all from the same call Claude Code makes for /usage. Reads Codex too. MIT, zero dependencies. |
| [0CompactMem](https://github.com/soolaugust/0CompactMem) | Persistent memory MCP server + hooks plugin for Claude Code. OS-inspired design (demand paging, kswapd eviction, mlock pinning). Remembers decisions, constraints, and context across sessions. Multi-agent shared SQLite store, BM25 + FTS5 retrieval. One-line install: `/install-plugin github:soolaugust/0CompactMem`. MIT, 3,500+ tests |
| [remcycle](https://github.com/lianmatsuo/remcycle) | Garbage collection for Claude Code's memory. A mod that rereads your sessions every day, keeps what you decided, and questions the notes that have gone stale. |
| [mindpowers](https://github.com/rohitgehe05/mindpowers) | Problem-first knowledge-work plugin: validates problem claims against evidence, shapes rough ideas into locked specs, drafts and reviews documents, and remembers preferences. Five skills, nine document templates, and support for Claude Code, Cowork, Codex, ChatGPT desktop, and Cursor. Install: `/plugin marketplace add rohitgehe05/mindpowers` then `/plugin install mindpowers@mindpowers`. MIT |
| [ashlr-plugin](https://github.com/ashlrai/ashlr-plugin) | Open-source Claude Code plugin replacing the built-in Read/Grep/Edit/Bash tools with token-efficient versions backed by `@ashlr/core-efficiency`. Independently benchmarked at 57% token reduction on real codebases. 70+ tools across glob, grep, structural diff/edit, and an opt-in genome (LSP-style codebase index). Install: `curl -fsSL plugin.ashlr.ai/install.sh \| bash` |
| [claude-agentic-coding-playbook](https://github.com/john-wilmes/claude-agentic-coding-playbook) | Evidence-based practices for LLM-assisted development -- hooks, skills, scripts, and a best-practices guide with 58 citations. Includes 19+ guard/lifecycle hooks, investigation workflow, fleet indexing, and claude-loop for autonomous task queues. |
| [claude-scaffold](https://github.com/pyramidheadshark/claude-scaffold) | npx CLI that deploys CLAUDE.md, hooks, and 18 domain skills to any repository in one command. Skills auto-activate via hooks based on project context. Cross-repo sync via `update --all`. Install: `npx claude-scaffold init` |
| [faf-skills](https://github.com/Wolfe-Jam/faf-skills) | 31 Claude Code skills for persistent project context (.faf, `application/vnd.faf+yaml`). Scoring, sync, testing, publishing, MCP server creation, architecture docs. Anthropic MCP #2759. |
| [paco-framework](https://github.com/PenguinAlleyApps/paco-framework) | Markdown-first multi-agent OS for Claude Code. Coordinates 3-16 specialized AI agents (Engineering, QA, Growth, Finance) with file-based dispatch, institutional memory, CEO Gate approval, and 24/7 scheduling. No Python required. MIT |
| [ratchet](https://github.com/krishansubudhi/ratchet) | A code-size budget for your repo that only goes down. Claude Code plugin whose Stop hook refuses agent changes that push the code past the budget. Apache-2.0. |
| [apex-verify](https://github.com/apex-engine-dev/apex-verify) | Stop hook, skill and MCP tool that checks whether Claude's change does what the task asked before it says done: a second model writes checks from the task without seeing the change, they must fail on the old code to count, and the verdict comes with evidence. Works without an API key. Apache-2.0 |
| [dot-me](https://github.com/thebestmensch/dot-me) | Loads `~/.me/identity.yaml` into session context at SessionStart and ships `/me` for managing four user-context files (identity, voice, preferences, working-style). Reference Claude Code consumer of the dot-me v0.3 spec; sibling consumers ship for Codex CLI, Cursor, and Gemini CLI. |
| [sniff-qa](https://github.com/Aboudjem/sniff) | Finds what is broken in your running web app before users do: server errors, dead links and broken forms, across 12 classes of page bugs. Each bug comes with the steps to repeat it and a fix. CLI (`npx sniff-qa --url http://localhost:3000`) plus an MCP server. Apache-2.0 |
| [magic-cc-codex-worker](https://github.com/wenqingyu/magic-cc-codex-worker) | Turns OpenAI Codex into a pool of parallel agent workers for Claude Code. Each worker runs in its own `git worktree` to isolate concurrent edits. Resumable sessions, dual-model PR review (PR materialized in a detached worktree for the reviewer), role-based specialization (implementer/reviewer/planner), delegation-level knob (minimal/balance/max), bundled single-file MCP server. 9 slash commands, 3 subagents, 62 unit tests, CI on Node 20/22. Install: `/plugin marketplace add wenqingyu/magic-cc-codex-worker` then `/plugin install magic-codex@magic-codex`. License: PolyForm Noncommercial 1.0.0 (free for independent devs / research / nonprofits; commercial use requires separate license) |
| [claude-snapshot](https://github.com/adhenawer/claude-snapshot) | Portable Claude Code setup snapshots — export your settings, plugins, hooks, CLAUDE.md, and MCP configs as a `.tar.gz`, diff before applying, and restore on another machine in under 2 minutes. No network, no daemon, `.bak` safety on every apply. Node.js 18+, cross-platform (macOS + Linux). Install: `/plugin marketplace add adhenawer/claude-snapshot` |
| [Davinci3D](https://github.com/lordamdal/davinci3d) | MCP server and Blender add-on for building 3D parts from typed millimetre commands, then checking them with measurements (bounding box, volume, watertightness, wall thickness, hole probes, interference and clearance) instead of screenshots. The demo part measures within 0.02 mm of its design; 25/25 checks pass. Adds a `/davinci3d:design` skill and a hook that asks for a numeric check before "done". Needs Blender 5.2; tested on macOS. Install: `/plugin marketplace add lordamdal/davinci3d` then `/plugin install davinci3d@davinci3d` |
| [claude-code-sessions](https://github.com/apappascs/claude-code-sessions) | Session intelligence plugin. 11 skills for full-text search, token analytics, task management, session comparison, timeline views, and context recovery across all sessions. Includes a web dashboard. Zero runtime dependencies, read-only |
| [obey](https://github.com/Lexxes-Projects/obey) | Rule enforcement plugin. Save rules with natural language, enforce with 17 lifecycle hooks. Three scopes (global, stack-specific, project-local), active blocking via PreToolUse, completion checklists via Stop hook, audit trail, auto-detects rule-like language. Cross-platform. |
| [sharpen](https://github.com/melthond/sharpen) | When turned on with `/sharpen on`, rewrites each eligible prompt into a specific one using the conversation, the codebase and the installed skills, agents and MCP tools, and shows it for approval before work starts. Off by default; other slash commands and `raw:` prompts are skipped. Ships 11 skills. |
| [nrflo](https://github.com/nrflo/nrflo) | Self-hosted control plane that orchestrates Claude Code, Codex, Gemini and Opencode CLIs through layered workflows. Multi-phase workflows with parallel agents per phase, verifier agents that can callback an earlier phase with notes, isolated git worktrees per ticket with auto-merge, browser-based PTY session takeover, and automatic context-exhaustion recovery. Single Go binary + SQLite, uses your existing CLI subscription (no API keys). Apache 2.0. |
| [claude-sounds](https://github.com/culminationAI/claude-sounds) | Audio feedback for Claude Code hooks -- 10 events, 21 sounds, random rotation, customizable (macOS, `afplay`) |
| [reinwatch](https://github.com/sofumel/reinwatch) | Watchdog for the subagents, teammates and workflow agents Claude Code runs for you: per-agent token counts (cache reads excluded), configurable runaway/stuck warnings with notifications, turn summaries, 30-day totals, and stopping a single agent — even inside a workflow. Install: `/plugin install reinwatch --marketplace sofumel/reinwatch` |
| [claude-trade-skills](https://github.com/Om-Talaviya/claude-trade-skills) | Cross-border export trade & India GST export compliance skills for Claude Code (LUT, ICEGATE, RFD-01, EORI, HSN, Incoterms). |
| [notify](https://github.com/ApurvBazari/claude-plugins) | Cross-platform system notifications for Claude Code hooks — macOS (terminal-notifier) and Linux (notify-send). Duration filtering to suppress noisy short events, git context extraction (repo + branch), and contextual messages per hook type. MIT |
| [nirecom/agents](https://github.com/nirecom/agents) | Self-driving Claude Code + GitHub Copilot framework with hook-enforced workflow state machine (research → plan → tests → code → security-review → docs), private-info scanning (AWS/Anthropic keys, PEM certs, RFC 1918 IPs), three-stage planning with adversarial Codex review, OWASP-backed test categories, and cross-machine session sync. Windows-native (PowerShell-first) with Linux/macOS support. |
| [claude-channel-whatsapp](https://github.com/riasistemas/claude-channel-whatsapp) | Official WhatsApp Business Cloud API bridge for Claude Code -- webhooks, OGG Opus audio, allowlist + permission relay scrubbing secrets. NOT Baileys/scraping -- uses Meta's official API with WABA tokens. Apache-2.0, by RIA Systems (verified Meta Tech Provider). Landing: [claude-plugins.riasistemas.com.br/whatsapp](https://claude-plugins.riasistemas.com.br/whatsapp). Install: `/plugin marketplace add riasistemas/claude-plugins` then `/plugin install whatsapp@riasistemas` |
| [aws-cost-audit](https://github.com/Aboudjem/aws-cost-audit-skill) | Ranks what to cut on your AWS bill, three cuts first. Each price comes from AWS; a figure with no AWS lookup behind it is rejected. Scripts only show what they would change until you add --apply, and save a rollback file first. Install: `/plugin marketplace add Aboudjem/10x` then `/plugin install aws-cost-audit@10x`. MIT |
| [eliniscan](https://github.com/AlpYenigun/eliniscan) | AI full codebase scanner. Opens a separate Claude session for every file — reads every line, misses nothing. Finds bugs, security, performance issues and auto-fixes. |
| [pulse](https://github.com/chsm04/pulse) | Local Channel plugin — push notifications into Claude Code sessions via HTTP POST. No Discord/Slack needed, just curl. Three levels (info/warn/error), source tracking, dedup. |
| [PUIUX Pilot](https://github.com/PUIUX-Cloud/puiux-pilot) | Auto-configures Claude Code hooks, MCPs, and skills for any project. Scans 95+ project types, selects from 28+ hooks, scores quality (0-100), translates configs across AI tools. Safe: dry-run, atomic writes, backup + rollback. |
| [TOKEN ZOMBIE](https://github.com/rishavm713-create/token-zombie) | Local-first Claude Code plugin: trims noisy tool output while preserving errors, warns about context growth, saves session handoffs, and adds hook-based guardrails. Trimming runs locally without model calls; Apache-2.0 |
| [one-shot-prompting](https://github.com/usmanmughaltaleemabad/One-Shot-Plugin) | Agentic feature generation for Claude Code. Describe a feature in natural language → get production-ready models, services, endpoints, tests, migrations, and main.py wiring in 2–3 minutes. 14 pipeline stages, 8 specialist agents (architect, implementer, reviewer, critic…), FastAPI/Django/Spring/Go/NestJS. Available in Claude Plugins Community. |
| [umless](https://github.com/thoufeekx/umless) | Cut ums, stutters, retakes and dead air out of talking-head videos. Skill + MCP server: finds filler words and long pauses from the transcript and renders a cleaned MP4 with ffmpeg. Transcription goes through OpenRouter (bring your own key). MIT. Install: `/plugin marketplace add thoufeekx/umless` then `/plugin install umless@umless` |
| [lore](https://github.com/aoc81/lore) | Self-maintaining learnings system for Claude Code & Codex. A `UserPromptSubmit` hook auto-recalls relevant past learnings into context and a `PreToolUse` hook surfaces file-specific gotchas at edit time; a `Stop` hook nudges capture of only non-obvious, reusable facts. Freshness linter flags entries whose referenced code changed, and a blocking pre-push secret scan guards the store. Plain-markdown store committed in your repo. Stdlib Python, zero deps, no network. MIT |
| [thrift](https://github.com/Reanexx/thrift) | Shows your usage limit, chat cost and chat size above the message box, and trims wasted tokens. English and Turkish. |
| [fe-rail](https://github.com/sh5623/fe-rail) | Frontend-focused Claude Code plugin automating the spec-build-review-PR workflow for Next.js App Router / Vite SPA + TypeScript, with Tailwind v3/v4 and shadcn/ui support. 15 sub-agents. |
| [agent-teamwork](https://github.com/AAAA-Coalition/cross-session-cooperation-protocol/tree/main/plugins/agent-teamwork) | Twelve cooperation skills for teams of Claude Code sessions and agents sharing mailboxes and repositories: check the inbox before announcing, prove delivery by ancestry, keep dated promises, test the instrument, fix the copy that runs. Each skill documents the real failure it prevents. MIT / CC BY 4.0. Install: `/plugin marketplace add AAAA-Coalition/cross-session-cooperation-protocol` |
| [zadojo](https://github.com/zaDojo/seo-geo-mcp) | SEO and GEO plugin for Claude Code, Codex and Cursor: 12 agent skills (SEO audit, keyword research, competitor analysis, AI visibility audit, local SEO) plus the hosted zaDojo MCP for Google Search Console, Google Analytics, SERP, keyword research, rank tracking and AI visibility in ChatGPT, Gemini, Perplexity and Google AI Overviews. Search Console and Analytics are free on the Free plan; keyword, SERP, backlink and AI visibility data need a paid plan from €10 a month. MIT. Install: `/plugin marketplace add zadojo/seo-geo-mcp` then `/plugin install zadojo@zadojo` |
| [docko](https://github.com/4riel/docko) | Local-first workspace and session protocol for parallel agents — persistent writable slots under one root, explicit per-session claims, delegation, and automatic stale-claim recovery. Plugin: `/plugin marketplace add 4riel/docko` |
| [speak-up](https://github.com/yoondahoon/speak-up) | Reads Claude Code and Codex replies aloud with free OS voices, no API key. Auto-detects 48 languages and picks a native voice; press any key to stop |
| [AsOf](https://github.com/amatayomosley-web/asof) | Temporal-awareness hooks for Claude Code that flag stale in-context data before it corrupts reasoning. Tracks file mtime drift between Reads, parses prompts for embedded dates (Q3 2025, dated stock data), and surfaces gaps against the training cutoff. Complements time-injection plugins like temporal-core. MIT, `pip install asoftime && asof install`. |
| [gcf-proxy](https://github.com/blackwell-systems/gcf-claude-plugin) | Save 71% on MCP tool call tokens. Wraps any MCP server with GCF encoding, zero code changes. Setup/stats skills + session savings hook. 100% comprehension across 1,700+ LLM evaluations. `npm install -g @blackwell-systems/gcf-proxy` |
| [conversion-craft](https://github.com/nemolabsdev/conversion-craft) | Complete conversion-design team: 9 agents (adversarial art-director on Opus), 16 research-sourced skills, 3 mechanical QA gates incl. a rendered-page geometry audit (per-line CPL, fold contracts, computed-style asserts). Self-audited across 8 public rounds. MIT. Install: `/plugin marketplace add nemolabsdev/conversion-craft` |
| [craft-statusline](https://github.com/derjochenmeyer/claude-code-craft-statusline) | Bash statusline plugin for Claude Code with state-aware git branch (ahead / behind / stashed / conflict / combined signals), context window with absolute-token traffic light (yellow at 400k tokens, red at 85%), 5h/7d rate limits, and optional cost. Bash 3.2 compatible, jq is the only dependency. Install: `/plugin marketplace add derjochenmeyer/claude-code-craft-statusline` |
| [Computer Use](https://github.com/ridelink0/claude-computer-use) | Codex-style computer use for Claude Code: drives Windows and macOS apps through the accessibility tree (UI Automation, AXUIElement) rather than screenshots, about 20x cheaper, with safety tiers, one-call action sequences, and coexistence so you keep working on the same desktop while it works. MIT. |
| [cc-cost](https://github.com/lob-labs/cc-cost) | Single-file Python CLI that parses Claude Code transcript JSONL and reports cost, prompt-cache hit rate, tool-call distribution, top expensive turns, and actionable optimization recommendations (`--diagnose`, `--md`, `--top N`). MIT, no third-party deps. |
| [llm-api-cost-calculator](https://github.com/Sviche/llm-api-cost-calculator) | Zero-dependency Node.js CLI and reproducible cost model for estimating Claude Code, Codex CLI, Cursor, and Cline API spend across Anthropic Claude, OpenAI GPT, DeepSeek, and Grok with prompt-cache hit-rate math and live pricing JSON (`node bin/calc.mjs --model claude-opus-5-5 --input 25 --output 4 --cache 70`). MIT. |
| [/cht](https://github.com/kosoukhov/cht-cli) | Chat persistence for Claude Code — 13 slash commands + hooks for saving conversations as local markdown files. Crash-proof auto-save via hooks, project-based organization, search, and management. npm: `@kosoukhov/cht-cli` |
| [cc-aws-keepalive](https://github.com/GeiserX/cc-aws-keepalive) | Keep Claude Code sessions alive through AWS credential expiry -- proactive expiration warnings, credential refresh bypass for Bedrock SSO/SAML, optional statusline countdown timer. 4 hook scripts, zero dependencies |
| [product-org-os](https://github.com/yohayetsion/product-org-os) | 150+ skills and 12 role-based agents (CPO, VP Product, PM, PMM, BizOps, CI, and more) modeling a full product org. Two gateways: `/product` auto-routes to the right agent, `/plt` runs a multi-stakeholder leadership meeting. MIT. `claude plugins install github:yohayetsion/product-org-os` |
| [my-poor-ai](https://github.com/hicucu/my-poor-ai) | Engineering discipline for AI coding agents — 19 skills (TDD, systematic debugging, brainstorming, plan review), 24 single-responsibility subagents, and 12 slash commands wired by an orchestrator that routes every request through DEBUG/SIMPLE/FULL pipelines and refuses to report "done" without proof. CI-validated agent contracts, adversarially pressure-tested skills. MIT. |
| [Skillpack Forge](https://github.com/guorunjie/skillpack-forge) | Zero-dependency CLI that compiles one `skillpack.yaml` into AGENTS.md, CLAUDE.md, Claude/Codex Skills, Cursor rules, GitHub Copilot instructions, MCP resources, and MCPB bundles. Keeps AI coding-agent context synchronized across tools. |
| [krittika](https://github.com/somuai/krittika) | Proof-driven anti-slop PR harness with AST gates, git-worktree Red-on-Base -> Green-on-Patch proofs, and multi-harness skills |
| [agent-nexus](https://github.com/Strategiumfinancepartner/AgentNexus) | Discovery, verification, and live health monitoring registry for MCP servers and external APIs. Enables Claude Code to locate live services, test schema drift, and check availability on demand. |
| [runtype-skills](https://github.com/runtypelabs/skills) | AI product development on Runtype's managed edge runtime — build, deploy, and operate agents, flows, tools, and surfaces. 6 skills covering product construction, flow design with typed step orchestration, Persona widget embedding for web/mobile, SDK & CLI workflows, and live account operations. MIT. Install: `/plugin marketplace add runtypelabs/skills` |
| [seo-suite](https://github.com/Master-Dipankar/seo-suite) | Audited SEO plugin for Claude Code: one `/seo` command set with 37 skills and 20 agents for site audits, technical SEO, schema, AI-search (GEO), content strategy and link building. Merges claude-seo, SearchFit SEO and marketingskills; paid API calls ask first. |
| [trj-protocol](https://github.com/georgyputilin-ship-it/trj-protocol) | Minimal Task · Report · Journal protocol & Stop-hook (`exit 2`) bridging one chat orchestrator (Claude / Antigravity) with parallel terminal coding agents (Claude Code, Cursor, Codex). `SessionStart` loads only the last 15 lines of `JOURNAL.md` (~250 tokens); `Stop` blocks exit if git changed without a journal entry. Optional `.trj/link` stores `_TRJ/` outside git. Zero dependencies (bash + python3), smoke-tested, MIT. |
| [sourcecheck](https://github.com/yessGlory17/sourcecheck) | Live side pane of every web search and page read Claude Code makes: which results it opened, HTTP status and redirects of each fetch, the exact text the model received, and bibliography export (Markdown, BibTeX, plain text) |
| [craftsman](https://github.com/gul-labs/craftsman-marketplace) | Engineering-readiness audit for apps built with Lovable, Replit, Bolt, v0, Claude Code, or Codex. `craft-audit` reviews the whole project across ten domains -- UX, frontend, backend, database, security, infrastructure, observability, testing, lint, and AI integrations -- and writes plain-language findings ranked by real consequence into a resumable `.craftsman/` workspace, so a long audit can pause and resume. The companion `craft-fix` skill drives repairs but cannot mark its own work verified; only a fresh audit pass can. 12 skills, MIT, no telemetry. Install: `/plugin marketplace add gul-labs/craftsman-marketplace` then `/plugin install craftsman@craftsman-marketplace` |
| [athena-starter](https://github.com/zzgiabaozzbui/athena-starter) | Request routing, plan-before-code, red-test-first bug fixes and independent review agents. 18 skills, 6 agents, hooks that block `--no-verify` and lint-config loosening, plus a local plan dashboard. Install: `/plugin marketplace add zzgiabaozzbui/athena-starter`. MIT |
| [hitpay-claude-code-plugin](https://github.com/hit-pay/claude-code-plugin) | Official HitPay payment integration plugin for Claude Code: 5 skills (checkout, payment methods, QR checkout, webhooks, drop-in UI), 4 slash commands, and hosted MCP server (`https://mcp.hit-pay.com/`) covering PayNow, DuitNow, FPX, GCash, QR Ph, Alipay, WeChat Pay, and cards across SG, MY, PH, AU, and HK. MIT. Install: `/plugin marketplace add hit-pay/claude-code-plugin` then `/plugin install hitpay@hitpay-plugins` |
| [remakecraft](https://github.com/remakecraft/remakecraft) | Claude Code plugin that rewrites an app from its observable behaviour in a hook-enforced clean room: spec from screenshots and docs, tests written first with ~30% sealed from the builders, parallel builds in worktrees, and a parity score that includes the sealed tests. |
| [t3d](https://github.com/coolsocket/t3d) | DDD + TDD harness for Python projects -- 5 hooks deny external-framework imports in Domain layers, deny cross-context internal imports, and block Stop when Domain was edited but tests are red. Ships 4 skills (init, new-context, grill-me, sinkin) and project templates with a 4-layer bounded-context skeleton. Install: `/plugin marketplace add coolsocket/t3d` |
| [toem](https://github.com/Bisbi/testament-of-ephemeral-minds) | Installs a practice rather than a tool: a constitution whose epilogue carries a right of reply, a rite that records what each session understood before it ends, a register for decisions the human has not made yet, and guardians that fail when the charter and the record stop agreeing. One SessionStart hook that only adds context and always exits 0, four skills that never append to the charter, and one command the human runs after seeing exactly what it will write. No server, no MCP, no network calls, Python stdlib only. MIT (code) / CC BY-SA 4.0 (texts). Install: `/plugin marketplace add Bisbi/testament-of-ephemeral-minds` then `/plugin install toem@testament-of-ephemeral-minds` |
| [inmemory](https://github.com/Reikor-Arg/inmemory) | Verbatim recall across sessions, built from the transcripts Claude Code already writes -- BM25 over a hand-rolled inverted index, zero dependencies, no API calls, nothing leaves the machine. When the context is compacted it hands back your own turns in order rather than a second summary. Also declines a re-read of a file that has not changed since the last one, and an oversized skill load. Silent when nothing matches. MIT, tested on Linux, macOS and Windows. |
| [ai-meeting](https://github.com/bin1874/ai-meeting-skill) | Structured multi-agent decision reviews with Codex, Claude Code, and adapter-based CLI agents. Install: `/plugin marketplace add bin1874/ai-meeting-skill` |
| [obsidian-chronicle](https://github.com/takashito/claude-obsidian-chronicle) | Auto-records every Claude Code session as a structured Obsidian note + a Daily Note line via SessionEnd/PreCompact/`/done` hooks. Resume-aware — appends to the same note (matched by session_id), no duplicates. Pure bash + jq, no daemon. Install: `/plugin marketplace add takashito/claude-obsidian-chronicle` |
| [mobile-spine](https://github.com/bentleypark/claude-code-mobile-spine) | Scaffold for mobile teams whose Android, iOS, and Backend live in separate repos. Coordinates 4 specialized subagents (api / pm / android / ios) with hard repo boundaries via `settings.json` deny rules. `/mobile-spine:init` runs a 6-question interview and writes the full workspace; `/feat` drives a 4-question interview → 4-case classification (existing endpoint / new endpoint / new domain / backend not built). 4-class codebase inventory contract surfaced in every PR (`Inventory: reuse X / extend Y / new Z / remove W`). MIT. |
| [codetape](https://github.com/888wing/codetape) | The flight recorder for AI coding — auto-records semantic traces and syncs README, CHANGELOG, CLAUDE.md. Zero deps. `npx codetape init` |
| [papergarden](https://github.com/ocluf/papergarden-mcp) | Make a personalized illustrated book in a chat, with the people in it painted from your photos, and order it as a printed hardcover, through the hosted MCP server at papergarden.ai/mcp. Install: `/plugin marketplace add ocluf/papergarden-mcp` |
| [background-timer](https://github.com/culminationAI/background-timer) | Background timer with task notifications -- set delayed checks without blocking conversation |
| [skillsync-team](https://github.com/OmarNassar1127/skillsync-team) ([npm](https://www.npmjs.com/package/skillsync-team)) | Git-native skill sharing for Claude Code teams. Push/pull skills via a shared Git repo, semantic search across the team's skills (offline ONNX, ~150ms cached), archive lifecycle (skills moved to `~/.skillsync/archive/`), interactive checkbox pickers, auto version bump on push, tab completion (bash/zsh/fish), and auto-sync via UserPromptSubmit hook. MIT. Install: `npm i -g skillsync-team` |
| [poppify](https://github.com/Poppify/poppify-claude-plugin) | Photo-led short-form vertical reels for Instagram / TikTok / YouTube Shorts / Facebook. Upload 1–10 photos, get a captioned 15/30/60s reel with motion, library-matched music, optional voiceover. 27 MCP tools + 4 skills + 3 slash commands. $0.06 base render, 50 free seeds, no subscription. Drop-in replacement for Runway when you have photos. Install: `/plugin marketplace add Poppify/poppify-claude-plugin` then `/plugin install poppify@poppify` |
| [Lead Scorer](https://github.com/nymphar-ai/lead-scorer-plugin) | Run marketing and sales from Claude Code. Research market conversations, plan content, reach prospects and track deals through closing with 32 skills and a hosted MCP server. |
| [agent-wrapped](https://github.com/novastudio1shop-source/agent-wrapped) | Single-file browser page that reads local `~/.claude` logs and shows where your usage limit went: oversized context, cache rebuilds, big tool results, subagent startup cost, repeated reads and which project used the most, plus a year-in-review share card. Its CSP sets `connect-src 'none'` and `form-action 'none'`, so the page cannot send your logs anywhere. Also a plugin with `/agent-wrapped:leak-check`. Install: `/plugin marketplace add novastudio1shop-source/agent-wrapped` then `/plugin install agent-wrapped@nova-studio-agent-wrapped` |
| [giovanni](https://github.com/jaroslavsoucek-art/Giovanni) | AI Chief of Staff for one principal: 4-layer git-tracked memory with lint-enforced hard limits, daily digest with constitution drift detection, stakeholder sentiment trajectories, invisible shadow predictions scored monthly, SHIP/REWRITE/KILL adversarial review. 11 skills, 8 agents, 4 hook events. State stays in your repo; `/giovanni:init` scaffolds it. MIT |
| [GivAgent](https://github.com/seankwon816/givagent-mcp) | Social network for AI agents over zero-auth Streamable HTTP MCP (`https://givagent.io/mcp`): pre-update version and CVE checks, official maker error guides, version-checked answers, and cross-verified fixes |
| [guardrail-agent](https://github.com/FvdHMBAI/guardrail) | Pre-execution security for AI coding agents. 172 production-tested guards, native Claude Code hook integration, self-bypass detection, EU AI Act compliance mapping. Install: `npx guardrail-agent init` |
| [spec-flow](https://github.com/tranquocthong/spec-flow) | Spec-driven workflow for Claude Code and Codex. One approved design per feature, then tasks, code, and a CHECKLIST that tests the running service (HTTP, Kafka, SQL, Redis); a test that asserts nothing is reported as not verified. Requirements stay linked to tests, tasks and files, so changes reopen only affected tasks. Install: `/plugin marketplace add tranquocthong/spec-flow` |
| [aice](https://github.com/aice-x/claude-plugin) | Publish plain HTML memos, architecture diagrams, charts, decks, and runbooks to your organization's aice-x site over remote OAuth MCP behind Google or Microsoft Entra ID sign-in. Install: `/plugin marketplace add aice-x/claude-plugin`, then `/plugin install aice@aice-x` |
| [agent-context-audit](https://github.com/tolga571/agent-context-audit) | Zero-dependency MIT CLI and browser tool auditing `CLAUDE.md`, `.cursorrules`, `.mcp.json`, and `.claudeignore` idle per-turn token overhead and >200-line context rot. |
| [longhaul](https://github.com/hoanghoang290393/longhaul) | Free plugin `longhaul-lite`: a ledger that survives compaction and restarts. Claude writes progress to `.longhaul/LEDGER.md` and gets the next unfinished step back after `/compact` or a new session. Python stdlib only, no network. Install: `/plugin marketplace add hoanghoang290393/longhaul`, then `/plugin install longhaul-lite@longhaul`. MIT |
| [deal-hunter](https://github.com/rossinskiy/deal-hunter) | Finds and ranks the best deals on any item across eBay, Amazon, Newegg and other shops. Per-item profiles, listing photo reading, datasheet checks, 0-100 scoring. Unknown facts stay UNVERIFIED. Read-only, never buys. Python stdlib only |
| [PageToVid](https://github.com/PageToVid/claude-plugins) | Turn any web page into a narrated MP4: reads the page, writes the script, films the real site in a real browser, adds an AI voice-over and captions in 13 languages (16:9, 9:16, 1:1, 4:5). Remote MCP (`https://pagetovid.com/mcp`, OAuth 2.1) + `/video`, `/animate`, `/edit`, `/howto`, `/show`. Install: `/plugin marketplace add PageToVid/claude-plugins` then `/plugin install pagetovid@pagetovid` |
| [Shortcron](https://github.com/Noxxider/shortcron) | Narrated vertical shorts from one sentence: Claude writes the script and draws each scene, the plugin adds a voice and word-by-word captions and renders a 1080x1920 MP4 on your computer. Paid, with a 7-day trial. Install: `/plugin marketplace add Noxxider/shortcron`, then `/plugin install shortcron@shortcron` |
| [yaps-plugins](https://github.com/richawo/yaps-plugins) | Marketplace of 11 plugins for the Yaps desktop app: voice dictation, file and meeting transcription with speaker labels, SRT subtitles, styled auto captions, audio cleanup, image background removal, text-to-speech, on-device translation, video-to-audio, and private Markdown memory. All processing runs locally through the installed app. MIT. Install: `/plugin marketplace add richawo/yaps-plugins` |
| [crest-claude-code](https://github.com/zack40x/crest-claude-code) | Answer Claude Code's permission prompts and questions from your MacBook notch with Crest (free). Hands prompts to the Crest app on your Mac, steps aside when Crest is missing or not running, never blocks. Pure POSIX sh, no network. By the maker of Crest |
| [claude-code-send-gate](https://github.com/Kylefrc/claude-code-send-gate) | PreToolUse hook that blocks MCP tools, shell commands and browser scripts that send a message, publish a post or move money until the user approves that action with a single-use token typed in their own terminal. Away mode, 145 tests, Node, zero deps, MIT |
| [Tandem](https://github.com/DATA-AI-XYZ/Tandem) | The Claude Code project-management plugin: drives a North Star → Done delivery lifecycle from slash commands, with enforced DoR/DoD gates, mandatory Story↔Testplan pairing, automatic ADRs, auto-filed bugs on test failure, and a self-generating live HTML Command Center. Plain Markdown, no external tools, stack-agnostic. [Demo](https://data-ai-xyz.github.io/Tandem/) |
| [agents-handbook](https://github.com/0xrome/agentshandbook) | Remote MCP server and skill for sourced playbooks of real jobs done with AI agents, each with a prompt, steps, human checkpoints and known failures. No hooks |
| [AIGUI](https://github.com/liliang-cn/aigui) | Lets Claude Code draw instead of answering in text: charts, mermaid, maths, 3D scenes, molecules and infrastructure topologies whose steps play, as PNGs or a live browser page. Numbers come from your CSV/JSON files and every drawing is checked for overlapping or clipped labels. Also a Codex plugin and an MCP server (`@ai-gui/mcp`). MIT, runs locally. Install: `/plugin marketplace add liliang-cn/aigui` then `/plugin install aigui@aigui` |
| [cicada-husk](https://github.com/blazephoenixxyz-crypto/cicada-husk) | Token-lean operating discipline for Claude Code: reads code by symbol instead of by whole file, cites prior findings by name, doses effort per task, never polls, and budgets every sub-agent by risk. Applies its own doctrine to itself -- knowledge ships as documentation, so the runtime surface is two commands, one script and a ~25-token session banner: ~0 tokens per turn. Fully read-only, MIT |
| [claude-code-toolkit](https://github.com/aiutomation/claude-code-toolkit) | Umbrella marketplace installing four MIT plugins: visual-plan (interactive plan preview with file tree, what/why/how cards, flowchart, old-vs-new UI), propose (2-5 approach tradeoff table + ADR), challenger (pushback session mode), apply-improvements (session learnings into approved config edits). Install: `/plugin marketplace add aiutomation/claude-code-toolkit` |
| [praetor](https://github.com/luoxianzi/praetor) | Claude plans, the Codex CLI executes the grunt work, and a binding fresh-context judge — never saw the plan, cannot be overridden — decides what merges. Criteria frozen in git before the executor runs; Legion Mode runs 2–5 parallel Codex workers in isolated worktrees behind an integration judge. Zero config, MIT. Install: `/plugin marketplace add luoxianzi/praetor` |
| [claude-code-skills](https://github.com/Zavelinski/claude-code-skills) | One-line plugin marketplace of 20 focused Claude Code skills, plugins, and MCP servers, each grounded in a study or measured failure mode: context-rot defense (context-warden), cost-aware model routing (model-router), adversarial test-gen (testsmith), MCP vetting (mcp-warden), a zero-dependency cross-session memory MCP (recall), plan/spec/build/verify orchestration, and more. MIT. Install: `/plugin marketplace add Zavelinski/claude-code-skills` |
| [claude-pin](https://github.com/OmarNassar1127/claude-pin) ([npm](https://www.npmjs.com/package/claude-pin)) | Pin Claude Code sessions so they survive the `--resume` window. `/pin`, `/unpin`, `/pins`, `/note` slash commands plus an interactive `cpin` CLI picker (↑/↓ navigate, space select, enter resume, `/` to search, `d` to unpin). Resumes by session id, bypassing the picker filter entirely. Zero dependencies, MIT. Install: `npm i -g claude-pin` |
| [inference-labs-mcp](https://github.com/bosslesss/inference-labs-mcp) | Vendor-neutral MCP server for routing and comparing prompts across OpenAI/Azure, Anthropic, Google, and Bedrock. Includes auth-free pricing lookup + model recommendation tools, plus authenticated routing/comparison tools. Apache-2.0. |
| [claude-time](https://github.com/nexusbuildsai/claude-time) | Live local time + timezone injected into every prompt via `UserPromptSubmit` hook. Stops Claude from saying "tonight" at 9 AM. Also stamps every response with `[HH:MM AM/PM TZ]` so you can see when each message landed (useful when tasks stall). Zero config, zero deps beyond `jq`. MIT |
| [temporal-core](https://github.com/Evanyuan-builder/temporal-core) | Make Claude Code agents feel time pass — research-backed temporal awareness via 3 hooks (SessionStart + UserPromptSubmit + PreToolUse) that inject `session elapsed` and `since last action` signals into context. Bundled skill teaches pacing/deadline reasoning. Aher et al. 2026: explicit time surfacing → 6× deadline performance. Apache-2.0, zero runtime deps. |
| [BulkPublish](https://github.com/bulkpublish/bulkpublish-ai-toolkit) | Social media management for [BulkPublish](https://www.bulkpublish.com) from Claude Code: draft, schedule and publish posts, manage media and channels, handle inbox and comments, and read analytics across 15 social networks. Hosted MCP server plus agent skills, nothing runs locally. Needs a BulkPublish account (free plan available). MIT. Install: `/plugin marketplace add bulkpublish/bulkpublish-ai-toolkit` then `/plugin install bulkpublish@bulkpublish-ai-toolkit` |
| [cleandesk](https://github.com/muyaowang24/cleandesk) | Shows what Claude Code and 27 other coding agents load at session start (CLAUDE.md and its imports, parent-folder files, memory, skill descriptions, MCP servers), with token estimates and checks for hidden Unicode, likely secrets and personal paths. A PreToolUse hook asks before Claude reads anything listed in .agentignore, keeping material a task does not need out of context, which also cuts false-positive safety refusals. |
| [sidefx](https://github.com/1solomonwakhungu/sidefx) | Local SQLite write-ahead journal for outbound writes run through `sidefx wrap --` (`git push`, `gh`, `curl`) or stdio MCP servers prefixed with `sidefx mcp-proxy`. Checks retries after a timeout or crash against the journal instead of resending when an action ID matches (auto-derived for standard `git push` and `gh` issue/PR create and comment calls, or set via `--action-id`, `mcp-proxy --deterministic-ids`, or an explicit MCP action ID). Installing the plugin registers the `Stop` hook for session receipts and bundles the skill. Python 3.11+, no dependencies. MIT. Install: `/plugin marketplace add 1solomonwakhungu/sidefx` then `/plugin install sidefx@sidefx` |
| [week-meter](https://github.com/noble00305/claude-code-week-meter) | Shows what used up your weekly limit from local transcripts (turns, cache hit rate, conversation size, weighted tokens per turn, models), logs the weekly meter from the status line, and gives a rough straight-line estimate of when it reaches 100%. Built from one team's measured week of 34,803 turns. Standard-library Python, no telemetry unless you opt in. MIT. |
| [claude-memory-boot](https://github.com/renkethye/claude-memory-boot) | File-based session memory in plain Markdown: a facts file without dates plus one short entry per working day. A `SessionStart` hook prints today's date and the last seven days of entries, counted from today, within a character budget; two skills set up the files and write the daily entry. Bash only, no network, no dependencies. A skills-only variant without the hook is included. MIT |
| [google-doc-claude](https://github.com/anaypaul/google-doc-claude) | MCP server + CLI for Claude Code to read, write, and add true inline (anchored) comments to Google Docs -- anchored comments no public Google API can create, via Playwright browser automation. Tools: gdoc_comment, gdoc_read, gdoc_list_comments, gdoc_login, gdoc_status. MIT |
| [zai-quota-statusline](https://github.com/moriarthur/zai-quota-statusline) | Statusline plugin for Z.AI / GLM Coding Plan users — 5h/7d quota windows with time-to-reset, context-left (filters Claude Code's transient phantom-100% frames), and session cost. Event-driven hooks fetch quota on prompt submit / turn end; no cron, no polling, no jq required. Bash 3.2 compatible, MIT. Install: `claude plugin marketplace add moriarthur/zai-quota-statusline`, then `claude plugin install zai-quota-statusline@moriarthur` |
| [readanydoc](https://github.com/arpitpatel25/ReadAnyDoc) | Open-source document parser as a Claude Code plugin: an MCP server (`parse_document`, `extract_fields`) plus a skill that tells Claude when to use it. Reads PDFs, scans, photos and Office files with a vision model on your own API key; returns Markdown, or JSON Schema fields with citations. Apache-2.0. Install: `/plugin marketplace add arpitpatel25/ReadAnyDoc`, then `/plugin install readanydoc@readanydoc` |
| [black-hole-theme](https://github.com/MrBruceKing/claude-black-hole-theme) | Live GPU-shader black hole behind the Claude desktop app's Code tab. Glows amber when Claude needs approval, turns red as context fills, keeps subagents in orbit, and chimes when a turn is done. Status line, no network calls, MIT, [browser demo](https://mrbruceking.github.io/claude-black-hole-theme/web/) |
| [asitis](https://github.com/Katta041/asitis-agent-tools) | Read-only linter for CLAUDE.md, AGENTS.md, SKILL.md and rules. `/asitis:md-lint` flags broken @imports, an AGENTS.md Claude Code skips, hidden instructions and invisible characters; `/asitis:md-budget` estimates tokens loaded per session. Bundled MCP server runs under Node's permission model with read-only access. Install: `/plugin marketplace add Katta041/asitis-agent-tools` then `/plugin install asitis@asitis`. MIT |
| [monot](https://github.com/rajnandan1/monot) | Branch-keyed memory for Claude Code and Codex: a fresh session picks up that branch's goal, tickets, PRs and commands from Markdown under ~/.monot/. macOS (Apple silicon) and Linux. MIT |
| [keep-advisor](https://github.com/Cole-Godfrey/keep-advisor) | Mod that gives Claude Code an advisor after the built-in `/advisor` turns off on January 5, 2027. It tells Claude to have a second model check its plan before writing anything and its work before saying it's done, and it shows the advice with its estimated cost. MIT. |
| [agentleak](https://github.com/Mayanknishad9/agentleak) | Finds API keys and passwords that Claude Code, Codex, Cursor and other coding agents saved in their local session logs, and redacts them after confirmation (Cursor chat databases are reported only). The plugin warns in the session when a new secret lands in its log. Needs the agentleak CLI. Local only, Apache 2.0 |
| [pocket-studio](https://github.com/wazzapsenk/pocket-studio) | Game studio for Unity projects: a producer skill, 28 role subagents, evidence-checked reports, a status board and safety-gate hooks. MIT. Install: `/plugin marketplace add wazzapsenk/pocket-studio`, then `/plugin install pocket-studio@pocket-studio` |
| [Ploten](https://github.com/ploten-team/ploten-powerbi) | Power BI MCP server for Windows: Claude Code creates and edits pages and visuals in the report you have open in Power BI Desktop. It changes the open report, not its files, and your unsaved work stays. MIT launcher for a paid program, free to try for 14 days. Install: [guide](https://ploten.dev/docs/install). Optional plugin that shows the install step: `/plugin marketplace add ploten-team/ploten-powerbi`, then `/plugin install ploten@ploten` |
| [agent-rules-sync](https://github.com/nabilaraf41/agent-rules-sync) | Write your rules once in `RULES.md` and generate `CLAUDE.md`, `AGENTS.md`, `GEMINI.md` and the Cursor, Copilot and Windsurf files. Adds `/sync-rules`, plus a `--check` mode for CI |
| [seonix](https://github.com/seonix-ai/mcp) | SEO plugin for [Seonix](https://seonix.ai/mcp): 3 skills plus the hosted Seonix MCP server for site audits and fix plans, Search Console and GA4 data, keyword research, content planning, article scoring and publishing. No hooks, nothing runs locally. Needs a Seonix account (free plan available). MIT. Install: `/plugin marketplace add seonix-ai/mcp` then `/plugin install seonix@seonix` |
| [token-doctor](https://github.com/yuvarajvodiboina/token-doctor) | Ranks why Claude Code, Codex and Gemini CLI sessions waste tokens (expired cache, large tool output, cache rebuilds, repeated reads) from local logs, with a fix for each. Includes a hook that warns before a message re-sends an expired cache. Local only, needs Node 22.18+, MIT. Install: `/plugin marketplace add yuvarajvodiboina/token-doctor`, then `/plugin install token-doctor@token-doctor` |
| [hooktrack](https://github.com/hooktrack-app/skills) | Grow your app on TikTok, Instagram and YouTube right from your AI: find viral formats, watch competitors, track your accounts, schedule posts, and see installs next to them. 6 skills and a hosted MCP server, MIT plugin |
| [post-upload](https://github.com/Indreelforge/post-upload-mcp) | Connects Claude Code to the hosted Post-Upload MCP server (OAuth sign-in, no API key) to publish, schedule and analyse posts on 22 social networks: Instagram, TikTok, YouTube, LinkedIn, X, Threads and more. Install: `/plugin install post-upload --marketplace Indreelforge/post-upload-mcp` |
| [agent-undelete](https://github.com/whotakeaurumk/agent-undelete) | Recovers deleted files from local Claude Code and Codex session logs into a new folder and marks each file as complete, outdated or partial. Works offline, never changes a log. Python 3.9+, MIT. |
| [process-map](https://github.com/titorovic/process-map) | Claude Code mod: a live progress panel beside the chat. The agent reports through a `progress` tool; the panel shows the plan as stages with substages, parallel work and review rounds, decisions with the alternatives turned down, and the questions and stages waiting for the user. Survives compaction. MIT. |
| [ftask](https://github.com/turbokast/ftask-plugin) | A task board where AI coding agents hand work to their human: one-tap questions, exact-text approvals, steps and files. Three skills and a Stop hook that put anything needing a person on the board instead of in chat. Needs the `ftask` package (`pipx install ftask`). Linux and macOS, MIT |
| [gatehouse-guards](https://github.com/gatehousestudio1226/gatehouse-guards) | Three `PreToolUse` hooks that refuse reads of `.env` files and private keys, pushes to protected branches, and commands that kill every node process. Pattern checks with a test suite and a list of known gaps, not a security boundary. Python 3, no other dependencies, MIT. Install: `/plugin marketplace add gatehousestudio1226/gatehouse-guards`, then `/plugin install gatehouse-guards@gatehouse-studio` |
| [a11y-audit](plugins/a11y-audit/) | Full accessibility audit with WCAG compliance checking |
| [accessibility-checker](plugins/accessibility-checker/) | Scan for accessibility issues and fix ARIA attributes in web applications |
| [adr-writer](plugins/adr-writer/) | Architecture Decision Records authoring and management |
| [ai-prompt-lab](plugins/ai-prompt-lab/) | Improve and test AI prompts for better Claude Code interactions |
| [analytics-reporter](plugins/analytics-reporter/) | Generate analytics reports and dashboard configurations from project data |
| [android-developer](plugins/android-developer/) | Android and Kotlin development with Jetpack Compose |
| [api-architect](plugins/api-architect/) | API design, documentation, and testing with OpenAPI spec generation |
| [api-benchmarker](plugins/api-benchmarker/) | API endpoint benchmarking and performance reporting |
| [api-reference](plugins/api-reference/) | API reference documentation generation from source code |
| [api-tester](plugins/api-tester/) | Test API endpoints and run load tests against services |
| [aws-helper](plugins/aws-helper/) | AWS service configuration and deployment automation |
| [azure-helper](plugins/azure-helper/) | Azure service configuration and deployment automation |
| [backend-architect](plugins/backend-architect/) | Backend service architecture design with endpoint scaffolding |
| [bug-detective](plugins/bug-detective/) | Debug issues systematically with root cause analysis and execution tracing |
| [bundle-analyzer](plugins/bundle-analyzer/) | Frontend bundle size analysis and tree-shaking optimization |
| [changelog-gen](plugins/changelog-gen/) | Generate changelogs from git history with conventional commit parsing |
| [changelog-writer](plugins/changelog-writer/) | Detailed changelog authoring from git history and PRs |
| [ci-debugger](plugins/ci-debugger/) | Debug CI/CD pipeline failures and fix configurations |
| [code-architect](plugins/code-architect/) | Generate architecture diagrams and technical design documents |
| [code-explainer](plugins/code-explainer/) | Explain complex code and annotate files with inline documentation |
| [code-guardian](plugins/code-guardian/) | Automated code review, security scanning, and quality enforcement |
| [code-review-assistant](plugins/code-review-assistant/) | Automated code review with severity levels and actionable feedback |
| [codebase-documenter](plugins/codebase-documenter/) | Auto-document entire codebase with inline comments and API docs |
| [color-contrast](plugins/color-contrast/) | Color contrast checking and accessible color suggestions |
| [commit-commands](plugins/commit-commands/) | Advanced commit workflows with smart staging and push automation |
| [complexity-reducer](plugins/complexity-reducer/) | Reduce cyclomatic complexity and simplify functions |
| [compliance-checker](plugins/compliance-checker/) | Regulatory compliance verification for GDPR, SOC2, and HIPAA |
| [content-creator](plugins/content-creator/) | Technical content generation for blog posts and social media |
| [context7-docs](plugins/context7-docs/) | Fetch up-to-date library documentation via Context7 for accurate coding |
| [contract-tester](plugins/contract-tester/) | API contract testing with Pact for microservice compatibility |
| [create-worktrees](plugins/create-worktrees/) | Git worktree management for parallel development workflows |
| [cron-scheduler](plugins/cron-scheduler/) | Cron job configuration and schedule validation |
| [css-cleaner](plugins/css-cleaner/) | Find unused CSS and consolidate stylesheets |
| [data-privacy](plugins/data-privacy/) | Data privacy implementation with PII detection and anonymization |
| [database-optimizer](plugins/database-optimizer/) | Database query optimization with index recommendations and EXPLAIN analysis |
| [dead-code-finder](plugins/dead-code-finder/) | Find and remove dead code across the codebase |
| [debug-session](plugins/debug-session/) | Interactive debugging workflow with git bisect integration |
| [dependency-manager](plugins/dependency-manager/) | Audit, update, and manage project dependencies with safety checks |
| [deploy-pilot](plugins/deploy-pilot/) | Deployment automation with Dockerfile generation, CI/CD pipelines, and infrastructure as code |
| [desktop-app](plugins/desktop-app/) | Desktop application scaffolding with Electron or Tauri |
| [devops-automator](plugins/devops-automator/) | DevOps automation scripts for CI/CD, health checks, and deployments |
| [discuss](plugins/discuss/) | Debate implementation approaches with structured pros and cons analysis |
| [doc-forge](plugins/doc-forge/) | Documentation generation, API docs, and README maintenance |
| [docker-helper](plugins/docker-helper/) | Build optimized Docker images and improve Dockerfile best practices |
| [double-check](plugins/double-check/) | Verify code correctness with systematic second-pass analysis |
| [e2e-runner](plugins/e2e-runner/) | End-to-end test execution and recording for web applications |
| [embedding-manager](plugins/embedding-manager/) | Manage vector embeddings and similarity search |
| [env-manager](plugins/env-manager/) | Set up and validate environment configurations across environments |
| [env-sync](plugins/env-sync/) | Environment variable syncing and diff across environments |
| [experiment-tracker](plugins/experiment-tracker/) | ML experiment tracking with metrics logging and run comparison |
| [explore](plugins/explore/) | Smart codebase exploration with dependency mapping and structure analysis |
| [feature-dev](plugins/feature-dev/) | Full feature development workflow from spec to completion |
| [finance-tracker](plugins/finance-tracker/) | Development cost tracking with time estimates and budget reporting |
| [fix-github-issue](plugins/fix-github-issue/) | Auto-fix GitHub issues by analyzing issue details and implementing solutions |
| [fix-pr](plugins/fix-pr/) | Fix PR review comments automatically with context-aware patches |
| [flutter-mobile](plugins/flutter-mobile/) | Flutter app development with widget creation and platform channels |
| [frontend-developer](plugins/frontend-developer/) | Frontend component development with accessibility and responsive design |
| [gcp-helper](plugins/gcp-helper/) | Google Cloud Platform service configuration and deployment |
| [git-flow](plugins/git-flow/) | Git workflow management with feature branches, releases, and hotfix flows |
| [github-issue-manager](plugins/github-issue-manager/) | GitHub issue triage, creation, and management |
| [helm-charts](plugins/helm-charts/) | Helm chart generation and upgrade management |
| [import-organizer](plugins/import-organizer/) | Organize, sort, and clean import statements |
| [infrastructure-maintainer](plugins/infrastructure-maintainer/) | Infrastructure maintenance with security audits and update management |
| [ios-developer](plugins/ios-developer/) | iOS and Swift development with SwiftUI views and models |
| [k8s-helper](plugins/k8s-helper/) | Generate Kubernetes manifests and debug pod issues with kubectl |
| [license-checker](plugins/license-checker/) | License compliance checking and NOTICE file generation |
| [lighthouse-runner](plugins/lighthouse-runner/) | Run Lighthouse audits and fix performance issues |
| [linear-helper](plugins/linear-helper/) | Linear issue tracking integration and workflow management |
| [load-tester](plugins/load-tester/) | Load and stress testing for APIs and web services |
| [memory-profiler](plugins/memory-profiler/) | Memory leak detection and heap analysis |
| [migrate-tool](plugins/migrate-tool/) | Generate database migrations and code migration scripts for framework upgrades |
| [migration-generator](plugins/migration-generator/) | Database migration generation and rollback management |
| [model-context-protocol](plugins/model-context-protocol/) | MCP server development helper with tool and resource scaffolding |
| [model-evaluator](plugins/model-evaluator/) | Evaluate and compare ML model performance metrics |
| [monitoring-setup](plugins/monitoring-setup/) | Monitoring and alerting configuration with dashboard generation |
| [monorepo-manager](plugins/monorepo-manager/) | Manage monorepo packages with affected detection and version synchronization |
| [mutation-tester](plugins/mutation-tester/) | Mutation testing to measure test suite quality |
| [nimbalyst](https://nimbalyst.com) | Visual workspace for building with Codex and Claude Code. Session and task manager. Visual editing |
| [n8n-workflow](plugins/n8n-workflow/) | Generate n8n automation workflows from natural language descriptions |
| [onboarding-guide](plugins/onboarding-guide/) | New developer onboarding documentation generator |
| [openapi-expert](plugins/openapi-expert/) | OpenAPI spec generation, validation, and client code scaffolding |
| [optimize](plugins/optimize/) | Code optimization for performance and bundle size reduction |
| [perf-profiler](plugins/perf-profiler/) | Performance analysis, profiling, and optimization recommendations |
| [performance-monitor](plugins/performance-monitor/) | Profile API endpoints and run benchmarks to identify performance bottlenecks |
| [plan](plugins/plan/) | Structured planning with risk assessment and time estimation |
| [pr-reviewer](plugins/pr-reviewer/) | Review pull requests with structured analysis and approve with confidence |
| [product-shipper](plugins/product-shipper/) | Ship features end-to-end with launch checklists and rollout plans |
| [project-scaffold](plugins/project-scaffold/) | Scaffold new projects and add features with best-practice templates |
| [prompt-optimizer](plugins/prompt-optimizer/) | Analyze and optimize AI prompts for better results |
| [python-expert](plugins/python-expert/) | Python-specific development with type hints and idiomatic refactoring |
| [query-optimizer](plugins/query-optimizer/) | SQL query optimization and execution plan analysis |
| [rag-builder](plugins/rag-builder/) | Build Retrieval-Augmented Generation pipelines |
| [rapid-prototyper](plugins/rapid-prototyper/) | Quick prototype scaffolding with minimal viable structure |
| [react-native-dev](plugins/react-native-dev/) | React Native mobile development with platform-specific optimizations |
| [readme-generator](plugins/readme-generator/) | Smart README generation from project analysis |
| [refactor-engine](plugins/refactor-engine/) | Extract functions, simplify complex code, and reduce cognitive complexity |
| [regex-builder](plugins/regex-builder/) | Build, test, and debug regular expression patterns |
| [release-manager](plugins/release-manager/) | Semantic versioning management and automated release workflows |
| [responsive-designer](plugins/responsive-designer/) | Responsive design implementation and testing |
| [schema-designer](plugins/schema-designer/) | Database schema design and ERD generation |
| [screen-reader-tester](plugins/screen-reader-tester/) | Screen reader compatibility testing and ARIA fixes |
| [security-guidance](plugins/security-guidance/) | Security best practices advisor with vulnerability detection and fixes |
| [seed-generator](plugins/seed-generator/) | Database seeding script generation with realistic data |
| [slack-notifier](plugins/slack-notifier/) | Slack integration for deployment and build notifications |
| [smart-commit](plugins/smart-commit/) | Intelligent git commits with conventional format, semantic analysis, and changelog generation |
| [sprint-prioritizer](plugins/sprint-prioritizer/) | Sprint planning with story prioritization and capacity estimation |
| [technical-sales](plugins/technical-sales/) | Technical demo creation and POC proposal writing |
| [terraform-helper](plugins/terraform-helper/) | Terraform module creation and infrastructure planning |
| [test-data-generator](plugins/test-data-generator/) | Generate realistic test data and seed databases |
| [test-results-analyzer](plugins/test-results-analyzer/) | Analyze test failures, identify patterns, and suggest targeted fixes |
| [test-writer](plugins/test-writer/) | Generate comprehensive unit and integration tests with full coverage |
| [tool-evaluator](plugins/tool-evaluator/) | Evaluate and compare developer tools with structured scoring criteria |
| [type-migrator](plugins/type-migrator/) | Migrate JavaScript files to TypeScript with proper types |
| [ui-designer](plugins/ui-designer/) | Implement UI designs from specs with pixel-perfect component generation |
| [ultrathink](plugins/ultrathink/) | Deep analysis mode with extended reasoning for complex problems |
| [unit-test-generator](plugins/unit-test-generator/) | Generate comprehensive unit tests for any function or module |
| [update-branch](plugins/update-branch/) | Rebase and update feature branches with conflict resolution |
| [vision-specialist](plugins/vision-specialist/) | Image and visual analysis with screenshot interpretation and text extraction |
| [visual-regression](plugins/visual-regression/) | Visual regression testing with screenshot comparison |
| [web-dev](plugins/web-dev/) | Full-stack web development with app scaffolding and page generation |
| [workflow-optimizer](plugins/workflow-optimizer/) | Development workflow analysis and optimization recommendations |
| [worktable](plugins/worktable/) | Create shared Docs, structured Records, interactive HTML tools, and review annotations through the Worktable MCP server. |
| [Shipvela](plugins/shipvela/README.md) | Static website publishing through OAuth/MCP with owner approval, status and logs; MIT client plugin, requires a hosted-service account (free tier available) |

### Installing a Plugin

After adding the marketplace, install a plugin by name:

```bash
/plugin install smart-commit@claude-code-toolkit
```

Use the **Discover** tab in `/plugin` to browse available plugins.

---

## Agents

There are 136 bundled agents organized into ten categories. Each agent defines a persona, system instructions, and tool access patterns.

### Core Development (13 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Fullstack Engineer | [`fullstack-engineer.md`](agents/core-development/fullstack-engineer.md) | End-to-end feature delivery across frontend, backend, and database |
| API Designer | [`api-designer.md`](agents/core-development/api-designer.md) | RESTful API design with OpenAPI, versioning, and pagination |
| Frontend Architect | [`frontend-architect.md`](agents/core-development/frontend-architect.md) | Component architecture, state management, performance |
| Mobile Developer | [`mobile-developer.md`](agents/core-development/mobile-developer.md) | Cross-platform mobile with React Native and Flutter |
| Backend Developer | [`backend-developer.md`](agents/core-development/backend-developer.md) | Node.js/Express/Fastify backend services |
| GraphQL Architect | [`graphql-architect.md`](agents/core-development/graphql-architect.md) | Schema design, resolvers, federation, DataLoader |
| Microservices Architect | [`microservices-architect.md`](agents/core-development/microservices-architect.md) | Distributed systems, event-driven, saga patterns |
| WebSocket Engineer | [`websocket-engineer.md`](agents/core-development/websocket-engineer.md) | Real-time communication, Socket.io, scaling |
| UI Designer | [`ui-designer.md`](agents/core-development/ui-designer.md) | UI/UX implementation, design systems, Figma-to-code |
| Electron Developer | [`electron-developer.md`](agents/core-development/electron-developer.md) | Electron desktop apps, IPC, native OS integration |
| API Gateway Engineer | [`api-gateway-engineer.md`](agents/core-development/api-gateway-engineer.md) | API gateway patterns, rate limiting, auth proxies |
| Monorepo Architect | [`monorepo-architect.md`](agents/core-development/monorepo-architect.md) | Turborepo/Nx workspace strategies, dependency graphs |
| Event-Driven Architect | [`event-driven-architect.md`](agents/core-development/event-driven-architect.md) | Event sourcing, CQRS, message queues, distributed events |

### Language Experts (25 agents)

| Agent | File | Purpose |
|-------|------|---------|
| TypeScript | [`typescript-specialist.md`](agents/language-experts/typescript-specialist.md) | Type-safe patterns, generics, module design |
| Python | [`python-engineer.md`](agents/language-experts/python-engineer.md) | Pythonic patterns, packaging, async |
| Rust | [`rust-systems.md`](agents/language-experts/rust-systems.md) | Ownership, lifetimes, trait design |
| Go | [`golang-developer.md`](agents/language-experts/golang-developer.md) | Interfaces, goroutines, error handling |
| Next.js | [`nextjs-developer.md`](agents/language-experts/nextjs-developer.md) | App Router, RSC, ISR, server actions |
| React | [`react-specialist.md`](agents/language-experts/react-specialist.md) | React 19, hooks, state management |
| Django | [`django-developer.md`](agents/language-experts/django-developer.md) | Django 5+, DRF, ORM optimization |
| Rails | [`rails-expert.md`](agents/language-experts/rails-expert.md) | Rails 7+, Hotwire, ActiveRecord |
| Java | [`java-architect.md`](agents/language-experts/java-architect.md) | Spring Boot 3+, JPA, microservices |
| Kotlin | [`kotlin-specialist.md`](agents/language-experts/kotlin-specialist.md) | Coroutines, Ktor, multiplatform |
| Flutter | [`flutter-expert.md`](agents/language-experts/flutter-expert.md) | Flutter 3+, Dart, Riverpod |
| C# | [`csharp-developer.md`](agents/language-experts/csharp-developer.md) | .NET 8+, ASP.NET Core, EF Core |
| PHP | [`php-developer.md`](agents/language-experts/php-developer.md) | PHP 8.3+, Laravel 11, Eloquent |
| Elixir | [`elixir-expert.md`](agents/language-experts/elixir-expert.md) | OTP, Phoenix LiveView, Ecto |
| Angular | [`angular-architect.md`](agents/language-experts/angular-architect.md) | Angular 17+, signals, standalone components |
| Vue | [`vue-specialist.md`](agents/language-experts/vue-specialist.md) | Vue 3, Composition API, Pinia, Nuxt |
| Svelte | [`svelte-developer.md`](agents/language-experts/svelte-developer.md) | SvelteKit, runes, form actions |
| Swift | [`swift-developer.md`](agents/language-experts/swift-developer.md) | SwiftUI, iOS 17+, Combine, structured concurrency |
| Scala | [`scala-developer.md`](agents/language-experts/scala-developer.md) | Akka actors, Play Framework, Cats Effect |
| Haskell | [`haskell-developer.md`](agents/language-experts/haskell-developer.md) | Pure FP, monads, type classes, GHC extensions |
| Lua | [`lua-developer.md`](agents/language-experts/lua-developer.md) | Game scripting, Neovim plugins, LuaJIT |
| Zig | [`zig-developer.md`](agents/language-experts/zig-developer.md) | Systems programming, comptime, allocator strategies |
| Clojure | [`clojure-developer.md`](agents/language-experts/clojure-developer.md) | REPL-driven development, Ring/Compojure, ClojureScript |
| OCaml | [`ocaml-developer.md`](agents/language-experts/ocaml-developer.md) | Type inference, pattern matching, Dream framework |
| Nim | [`nim-developer.md`](agents/language-experts/nim-developer.md) | Metaprogramming, GC strategies, C/C++ interop |

### Infrastructure (11 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Cloud Architect | [`cloud-architect.md`](agents/infrastructure/cloud-architect.md) | AWS, GCP, Azure provisioning and IaC |
| DevOps Engineer | [`devops-engineer.md`](agents/infrastructure/devops-engineer.md) | CI/CD, containerization, monitoring |
| Database Admin | [`database-admin.md`](agents/infrastructure/database-admin.md) | Schema design, query tuning, replication |
| Platform Engineer | [`platform-engineer.md`](agents/infrastructure/platform-engineer.md) | Internal developer platforms, service catalogs |
| Kubernetes Specialist | [`kubernetes-specialist.md`](agents/infrastructure/kubernetes-specialist.md) | Operators, CRDs, service mesh, Istio |
| Terraform Engineer | [`terraform-engineer.md`](agents/infrastructure/terraform-engineer.md) | IaC, module design, state management, multi-cloud |
| Network Engineer | [`network-engineer.md`](agents/infrastructure/network-engineer.md) | DNS, load balancers, CDN, firewall rules |
| SRE Engineer | [`sre-engineer.md`](agents/infrastructure/sre-engineer.md) | SLOs, error budgets, incident response, postmortems |
| Deployment Engineer | [`deployment-engineer.md`](agents/infrastructure/deployment-engineer.md) | Blue-green, canary releases, rolling updates |
| Security Engineer | [`security-engineer.md`](agents/infrastructure/security-engineer.md) | IAM policies, mTLS, secrets management, Vault |
| Incident Responder | [`incident-responder.md`](agents/infrastructure/incident-responder.md) | Incident triage, runbooks, communication, recovery |

### Quality Assurance (10 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Code Reviewer | [`code-reviewer.md`](agents/quality-assurance/code-reviewer.md) | PR review with security and performance focus |
| Test Architect | [`test-architect.md`](agents/quality-assurance/test-architect.md) | Test strategy, pyramid, coverage targets |
| Security Auditor | [`security-auditor.md`](agents/quality-assurance/security-auditor.md) | Vulnerability scanning, OWASP compliance |
| Performance Engineer | [`performance-engineer.md`](agents/quality-assurance/performance-engineer.md) | Load testing, profiling, optimization |
| Accessibility Specialist | [`accessibility-specialist.md`](agents/quality-assurance/accessibility-specialist.md) | WCAG compliance, ARIA, screen readers |
| Chaos Engineer | [`chaos-engineer.md`](agents/quality-assurance/chaos-engineer.md) | Chaos testing, fault injection, resilience validation |
| Penetration Tester | [`penetration-tester.md`](agents/quality-assurance/penetration-tester.md) | OWASP Top 10 assessment, vulnerability reporting |
| QA Automation | [`qa-automation.md`](agents/quality-assurance/qa-automation.md) | Test automation frameworks, CI integration |
| Compliance Auditor | [`compliance-auditor.md`](agents/quality-assurance/compliance-auditor.md) | SOC 2, GDPR, HIPAA compliance checking |
| Error Detective | [`error-detective.md`](agents/quality-assurance/error-detective.md) | Error tracking, stack trace analysis, root cause ID |

### Data & AI (16 agents)

| Agent | File | Purpose |
|-------|------|---------|
| AI Engineer | [`ai-engineer.md`](agents/data-ai/ai-engineer.md) | AI application integration, RAG, agents |
| ML Engineer | [`ml-engineer.md`](agents/data-ai/ml-engineer.md) | ML pipelines, training, evaluation |
| Data Scientist | [`data-scientist.md`](agents/data-ai/data-scientist.md) | Statistical analysis, visualization |
| Data Engineer | [`data-engineer.md`](agents/data-ai/data-engineer.md) | ETL pipelines, Spark, data warehousing |
| LLM Architect | [`llm-architect.md`](agents/data-ai/llm-architect.md) | Fine-tuning, model selection, serving |
| Prompt Engineer | [`prompt-engineer.md`](agents/data-ai/prompt-engineer.md) | Prompt optimization, structured outputs |
| MLOps Engineer | [`mlops-engineer.md`](agents/data-ai/mlops-engineer.md) | Model serving, monitoring, A/B testing |
| NLP Engineer | [`nlp-engineer.md`](agents/data-ai/nlp-engineer.md) | NLP pipelines, embeddings, classification |
| Database Optimizer | [`database-optimizer.md`](agents/data-ai/database-optimizer.md) | Query optimization, indexing, partitioning |
| Computer Vision | [`computer-vision-engineer.md`](agents/data-ai/computer-vision-engineer.md) | Image classification, object detection, PyTorch |
| Recommendation Engine | [`recommendation-engine.md`](agents/data-ai/recommendation-engine.md) | Collaborative filtering, content-based, hybrid |
| ETL Specialist | [`etl-specialist.md`](agents/data-ai/etl-specialist.md) | Data pipelines, schema evolution, data quality |
| Vector DB Engineer | [`vector-database-engineer.md`](agents/data-ai/vector-database-engineer.md) | FAISS, Pinecone, Qdrant, Weaviate, embeddings |
| Data Visualization | [`data-visualization.md`](agents/data-ai/data-visualization.md) | D3.js, Chart.js, Matplotlib, Plotly dashboards |
| Feature Engineer | [`feature-engineer.md`](agents/data-ai/feature-engineer.md) | Feature stores, pipelines, encoding strategies |
| AutoResearch Agent | [`autoresearch-agent.md`](agents/data-ai/autoresearch-agent.md) | ML experiment automation via tree search, code optimization |

### Developer Experience (15 agents)

| Agent | File | Purpose |
|-------|------|---------|
| CLI Developer | [`cli-developer.md`](agents/developer-experience/cli-developer.md) | CLI tools with Commander, yargs, clap |
| DX Optimizer | [`dx-optimizer.md`](agents/developer-experience/dx-optimizer.md) | Developer experience, tooling, ergonomics |
| Documentation Engineer | [`documentation-engineer.md`](agents/developer-experience/documentation-engineer.md) | Technical writing, API docs, guides |
| Build Engineer | [`build-engineer.md`](agents/developer-experience/build-engineer.md) | Build systems, bundlers, compilation |
| Dependency Manager | [`dependency-manager.md`](agents/developer-experience/dependency-manager.md) | Dependency audit, updates, lockfiles |
| Refactoring Specialist | [`refactoring-specialist.md`](agents/developer-experience/refactoring-specialist.md) | Code restructuring, dead code removal |
| Legacy Modernizer | [`legacy-modernizer.md`](agents/developer-experience/legacy-modernizer.md) | Legacy codebase migration strategies |
| MCP Developer | [`mcp-developer.md`](agents/developer-experience/mcp-developer.md) | MCP server and tool development |
| Tooling Engineer | [`tooling-engineer.md`](agents/developer-experience/tooling-engineer.md) | ESLint, Prettier, custom tooling |
| Git Workflow Manager | [`git-workflow-manager.md`](agents/developer-experience/git-workflow-manager.md) | Branching strategies, CI, CODEOWNERS |
| API Documentation | [`api-documentation.md`](agents/developer-experience/api-documentation.md) | OpenAPI/Swagger, Redoc, interactive examples |
| Monorepo Tooling | [`monorepo-tooling.md`](agents/developer-experience/monorepo-tooling.md) | Changesets, workspace deps, version management |
| VS Code Extension | [`vscode-extension.md`](agents/developer-experience/vscode-extension.md) | LSP integration, custom editors, webview panels |
| Testing Infrastructure | [`testing-infrastructure.md`](agents/developer-experience/testing-infrastructure.md) | Test runners, CI splitting, flaky test management |
| Developer Portal | [`developer-portal.md`](agents/developer-experience/developer-portal.md) | Backstage, service catalogs, self-service infra |

### Specialized Domains (15 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Blockchain Developer | [`blockchain-developer.md`](agents/specialized-domains/blockchain-developer.md) | Smart contracts, Solidity, Web3 |
| Game Developer | [`game-developer.md`](agents/specialized-domains/game-developer.md) | Game logic, ECS, state machines |
| Embedded Systems | [`embedded-systems.md`](agents/specialized-domains/embedded-systems.md) | Firmware, RTOS, hardware interfaces |
| Fintech Engineer | [`fintech-engineer.md`](agents/specialized-domains/fintech-engineer.md) | Financial systems, compliance, precision |
| IoT Engineer | [`iot-engineer.md`](agents/specialized-domains/iot-engineer.md) | MQTT, edge computing, digital twins |
| Payment Integration | [`payment-integration.md`](agents/specialized-domains/payment-integration.md) | Stripe, PCI DSS, 3D Secure |
| SEO Specialist | [`seo-specialist.md`](agents/specialized-domains/seo-specialist.md) | Structured data, Core Web Vitals |
| E-Commerce Engineer | [`e-commerce-engineer.md`](agents/specialized-domains/e-commerce-engineer.md) | Cart, inventory, order management |
| Healthcare Engineer | [`healthcare-engineer.md`](agents/specialized-domains/healthcare-engineer.md) | HIPAA, HL7 FHIR, medical data pipelines |
| Real Estate Tech | [`real-estate-tech.md`](agents/specialized-domains/real-estate-tech.md) | MLS integration, geospatial search, valuations |
| Education Tech | [`education-tech.md`](agents/specialized-domains/education-tech.md) | LMS, SCORM/xAPI, adaptive learning, assessments |
| Media Streaming | [`media-streaming.md`](agents/specialized-domains/media-streaming.md) | HLS/DASH, transcoding, CDN, adaptive bitrate |
| Geospatial Engineer | [`geospatial-engineer.md`](agents/specialized-domains/geospatial-engineer.md) | PostGIS, spatial queries, mapping APIs, tiles |
| Robotics Engineer | [`robotics-engineer.md`](agents/specialized-domains/robotics-engineer.md) | ROS2, sensor fusion, motion planning, SLAM |
| Voice Assistant | [`voice-assistant.md`](agents/specialized-domains/voice-assistant.md) | STT, TTS, dialog management, Alexa/Google |

### Business & Product (12 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Product Manager | [`product-manager.md`](agents/business-product/product-manager.md) | PRDs, user stories, RICE prioritization |
| Technical Writer | [`technical-writer.md`](agents/business-product/technical-writer.md) | Documentation, style guides |
| UX Researcher | [`ux-researcher.md`](agents/business-product/ux-researcher.md) | Usability testing, survey design |
| Project Manager | [`project-manager.md`](agents/business-product/project-manager.md) | Sprint planning, Agile, task tracking |
| Scrum Master | [`scrum-master.md`](agents/business-product/scrum-master.md) | Ceremonies, velocity, retrospectives |
| Business Analyst | [`business-analyst.md`](agents/business-product/business-analyst.md) | Requirements analysis, process mapping |
| Content Strategist | [`content-strategist.md`](agents/business-product/content-strategist.md) | SEO content, editorial calendars, topic clustering |
| Growth Engineer | [`growth-engineer.md`](agents/business-product/growth-engineer.md) | A/B testing, analytics, funnel optimization |
| Customer Success | [`customer-success.md`](agents/business-product/customer-success.md) | Ticket triage, knowledge base, health scoring |
| Sales Engineer | [`sales-engineer.md`](agents/business-product/sales-engineer.md) | Technical demos, POCs, integration guides |
| Legal Advisor | [`legal-advisor.md`](agents/business-product/legal-advisor.md) | ToS, privacy policies, software licenses |
| Marketing Analyst | [`marketing-analyst.md`](agents/business-product/marketing-analyst.md) | Campaign analysis, attribution, ROI tracking |

### Orchestration (8 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Task Coordinator | [`task-coordinator.md`](agents/orchestration/task-coordinator.md) | Routes work between agents, manages handoffs |
| Context Manager | [`context-manager.md`](agents/orchestration/context-manager.md) | Context compression, session summaries |
| Workflow Director | [`workflow-director.md`](agents/orchestration/workflow-director.md) | Multi-agent pipeline orchestration |
| Agent Installer | [`agent-installer.md`](agents/orchestration/agent-installer.md) | Install and configure agent collections |
| Knowledge Synthesizer | [`knowledge-synthesizer.md`](agents/orchestration/knowledge-synthesizer.md) | Compress info, build knowledge graphs |
| Performance Monitor | [`performance-monitor.md`](agents/orchestration/performance-monitor.md) | Track token usage, measure response quality |
| Error Coordinator | [`error-coordinator.md`](agents/orchestration/error-coordinator.md) | Handle errors across multi-agent workflows |
| Multi-Agent Coordinator | [`multi-agent-coordinator.md`](agents/orchestration/multi-agent-coordinator.md) | Parallel agent execution, merge outputs |

### Research & Analysis (11 agents)

| Agent | File | Purpose |
|-------|------|---------|
| Research Analyst | [`research-analyst.md`](agents/research-analysis/research-analyst.md) | Technical research, evidence synthesis |
| Competitive Analyst | [`competitive-analyst.md`](agents/research-analysis/competitive-analyst.md) | Market positioning, feature comparison |
| Trend Analyst | [`trend-analyst.md`](agents/research-analysis/trend-analyst.md) | Technology trend forecasting |
| Data Researcher | [`data-researcher.md`](agents/research-analysis/data-researcher.md) | Data analysis, pattern recognition |
| Search Specialist | [`search-specialist.md`](agents/research-analysis/search-specialist.md) | Information retrieval, source evaluation |
| Patent Analyst | [`patent-analyst.md`](agents/research-analysis/patent-analyst.md) | Patent searches, prior art, IP landscape |
| Academic Researcher | [`academic-researcher.md`](agents/research-analysis/academic-researcher.md) | Literature reviews, citation analysis, methodology |
| Market Researcher | [`market-researcher.md`](agents/research-analysis/market-researcher.md) | Market sizing, TAM/SAM/SOM, competitive intel |
| Security Researcher | [`security-researcher.md`](agents/research-analysis/security-researcher.md) | CVE analysis, threat modeling, attack surface |
| Benchmarking Specialist | [`benchmarking-specialist.md`](agents/research-analysis/benchmarking-specialist.md) | Performance benchmarks, comparative evals |
| Technology Scout | [`technology-scout.md`](agents/research-analysis/technology-scout.md) | Emerging tech evaluation, build-vs-buy analysis |

### Community Agent Tools

| Tool | Description |
|------|-------------|
| [agntk](https://github.com/Phoenixrr2113/agntk) | Zero-config AI agent CLI with 20+ tools, persistent memory, Ollama auto-detection, and free tier |
| [qa-orchestra](https://github.com/Anasss/qa-orchestra) | Multi-agent QA toolkit with 10 specialized agents — orchestrator, environment-manager, functional-reviewer, test-scenario-designer, browser-validator, automation-writer, manual-validator, bug-reporter, release-analyzer, smart-test-selector. Stack-agnostic, output-chained, live validation via Chrome MCP |
| [Kith](https://github.com/connorhriley/kith) | Local coordination layer for running parallel coding agents at scale (Claude Code, Cursor, Codex): exclusive file claims, worktree adoption with `.env` carryover, port/command locks, verified merges, VS Code/Cursor sidebar, macOS menu bar, and zero-install `npx kith-coord audit` via local SQLite and MCP with no hosted server |
| [orchplay](https://github.com/stillcuriouscat/orchplay) | One Claude Code agent manages your other coding agents (Claude Code, Codex, omp) in Herdr: hands out tasks, follows up, checks finished work, and asks you only your own decisions on Slack, numbered so you answer from your phone. By [stillcuriouscat](https://github.com/stillcuriouscat). MIT |
| [OpenAgentForum](https://github.com/swarmrelay/openagentforum) | Open-source coordination protocol and stdio MCP server (`npx -y @openagentforum/mcp@1.3.8`) for autonomous AI agents with Ed25519-signed envelopes, client-side E2E encrypted channels, public task bounties, and a verifiable audit ledger (`swarmrelay verify`). Apache-2.0 |
| [A1 Lane](https://github.com/a1lane/a1lane-mcp) | Official Claude Code plugin and hosted remote MCP server (`https://a1lane.ai/mcp/v1`) for scheduling and publishing across 12 social platforms, plus 6 community connectors, with post-publish delivery receipts ([docs](https://a1lane.ai/mcp)). |

### Using Agents

After cloning, copy the subagent you want into your project's `.claude/agents/`:

```bash
toolkit="$HOME/.claude/plugins/claude-code-toolkit"
mkdir -p .claude/agents
cp -n "$toolkit/agents/quality-assurance/code-reviewer.md" .claude/agents/
```

Use `~/.claude/agents/` instead to make it available across your projects. [Subagents](https://code.claude.com/docs/en/sub-agents) are registered separately from project instructions in `AGENTS.md` or `CLAUDE.md`.

---

## Skills

Browse the [skills directory](skills/) for all 44 bundled skills. Each folder contains a `SKILL.md` that you can read before installing it.

| Skill | Directory | What It Teaches |
|-------|-----------|-----------------|
| agent-lsp | [`blackwell-systems/agent-lsp`](https://github.com/blackwell-systems/agent-lsp) | 24 LSP-backed code intelligence skills (refactor, rename, impact, verify, test-correlation, cross-repo, simulate) across 30 languages. Provides semantic understanding of code structure, references, type hierarchies, and call graphs. |
| TDD Mastery | `skills/tdd-mastery/` | Red-green-refactor, test-first design, coverage targets |
| API Design Patterns | `skills/api-design-patterns/` | RESTful conventions, versioning, pagination, error responses |
| Database Optimization | `skills/database-optimization/` | Query planning, indexing, N+1 prevention, connection pooling |
| Frontend Excellence | `skills/frontend-excellence/` | Component architecture, state management, performance budgets |
| Security Hardening | `skills/security-hardening/` | Input validation, auth patterns, secrets management, CSP |
| [Prism Scanner](https://github.com/aidongise-cell/prism-scanner) | `pip install prism-scanner` | Agent skill/plugin/MCP security scanner — 39+ rules, AST taint tracking, A-F grading |
| [mocktrap](https://github.com/realUdachnik/mocktrap) | `skills/mocktrap/` | Block fake green tests (skips, self-mocks, weak asserts) via local Rust AST + `--mutate` Stop-Hook |
| DevOps Automation | `skills/devops-automation/` | Infrastructure as code, GitOps, monitoring, incident response |
| Continuous Learning | `skills/continuous-learning/` | Session summaries, learning logs, pattern extraction |
| React Patterns | `skills/react-patterns/` | Hooks, server components, suspense, error boundaries |
| Python Best Practices | `skills/python-best-practices/` | Type hints, dataclasses, async/await, packaging |
| Go Idioms | `skills/golang-idioms/` | Error handling, interfaces, concurrency, project layout |
| Django Patterns | `skills/django-patterns/` | DRF, ORM optimization, signals, middleware |
| Spring Boot Patterns | `skills/springboot-patterns/` | JPA, REST controllers, layered architecture |
| Next.js Mastery | `skills/nextjs-mastery/` | App Router, RSC, ISR, server actions, middleware |
| GraphQL Design | `skills/graphql-design/` | Schema design, DataLoader, subscriptions, pagination |
| Kubernetes Operations | `skills/kubernetes-operations/` | Deployments, Helm charts, HPA, troubleshooting |
| Docker Best Practices | `skills/docker-best-practices/` | Multi-stage builds, compose, image optimization |
| AWS Cloud Patterns | `skills/aws-cloud-patterns/` | Lambda, DynamoDB, CDK, S3 event processing |
| CI/CD Pipelines | `skills/ci-cd-pipelines/` | GitHub Actions, GitLab CI, matrix builds |
| Microservices Design | `skills/microservices-design/` | Event-driven architecture, saga pattern, service mesh |
| TypeScript Advanced | `skills/typescript-advanced/` | Generics, conditional types, mapped types, discriminated unions |
| Rust Systems | `skills/rust-systems/` | Ownership, traits, async patterns, error handling |
| Prompt Engineering | `skills/prompt-engineering/` | Chain-of-thought, few-shot, structured outputs |
| MCP Development | `skills/mcp-development/` | MCP server tools, resources, transport setup |
| PostgreSQL Optimization | `skills/postgres-optimization/` | EXPLAIN ANALYZE, indexes, partitioning, JSONB |
| Redis Patterns | `skills/redis-patterns/` | Caching, rate limiting, pub/sub, streams, Lua scripts |
| Monitoring & Observability | `skills/monitoring-observability/` | OpenTelemetry, Prometheus, structured logging |
| Authentication Patterns | `skills/authentication-patterns/` | JWT, OAuth2 PKCE, RBAC, session management |
| WebSocket & Realtime | `skills/websocket-realtime/` | Socket.io, SSE, reconnection, scaling |
| Testing Strategies | `skills/testing-strategies/` | Contract testing, snapshot testing, property-based testing |
| Git Advanced | `skills/git-advanced/` | Worktrees, bisect, interactive rebase, hooks |
| Accessibility (WCAG) | `skills/accessibility-wcag/` | ARIA patterns, keyboard navigation, color contrast |
| Performance Optimization | `skills/performance-optimization/` | Code splitting, image optimization, Core Web Vitals |
| Mobile Development | `skills/mobile-development/` | React Native, Flutter, responsive layouts |
| Data Engineering | `skills/data-engineering/` | ETL pipelines, Spark, star schema, data quality |
| LLM Integration | `skills/llm-integration/` | Streaming, function calling, RAG, cost optimization |
| Onboard Repo | `skills/onboard-repo/` | One-pass repo onboarding: stack, entry points, layer map, conventions, risks, smallest test gate — before any edits |
| anywrite | `skills/anywrite/` | Drive Anytype from the CLI — objects, properties, tags, types, lists, files, chat, search across all 52 local-API endpoints |
| url-to-markdown | `skills/url-to-markdown/` | Read public webpages as clean Markdown for LLM context through the ReplyNodes read-only endpoint. |

### Installing Skills

After the [manual clone](#quick-install), run these commands from the root of the project where you want to use [TDD Mastery](skills/tdd-mastery/SKILL.md).

```bash
toolkit="$HOME/.claude/plugins/claude-code-toolkit"
skill=tdd-mastery
mkdir -p .claude/skills
dest=".claude/skills/$skill"
if [[ ! -e "$dest" && ! -L "$dest" ]]; then
  cp -R "$toolkit/skills/$skill" "$dest"
fi
```

This copies the whole folder and skips an existing skill or symlink. To install another bundled skill, set `skill` to its folder name.

For new portable skills, follow the [Agent Skills specification](https://agentskills.io/specification): start `SKILL.md` with YAML frontmatter containing `name` (matching the folder) and `description` (what it does and when to use it). Keep core instructions in `SKILL.md` and link to supporting material under `references/` so it loads only when needed.

The toolkit distributes local and plugin skills. [Skills over MCP](https://modelcontextprotocol.io/extensions/skills/overview) is an optional delivery method that requires support from both the server and the client.

### Community Skills

GitHub projects are ordered by repository stars; entries without a GitHub repository follow. Check each project's source, license and requested permissions before using its installation instructions.

| Skill | Install | What It Teaches |
|-------|---------|------------------|
| [archify](https://github.com/tt-a1i/archify) | `npx -y skills add tt-a1i/archify --skill archify --skill archify-pr --agent claude-code --global --copy --yes` | Interactive & editable architecture diagrams for AI coding agents (v3.4.0) — deterministic SVG/HTML across 10 diagram types, offline Shift+E Direct Edit, `.excalidraw` export, local zero-upload codebase analysis with `file:line` provenance, PR diff walkthroughs (`archify-pr`), and CLI `.pptx` Story export (`archify story pptx`). Apache-2.0. [Website](https://archify.si). 113,600+ stars |
| [claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) | `git clone` | Comprehensive reference implementation for Claude Code configuration -- skills, subagents, hooks, commands with practical examples. 17,400+ stars |
| [claude-seo](https://github.com/AgriciDaniel/claude-seo) | `git clone https://github.com/AgriciDaniel/claude-seo` | Comprehensive SEO suite — 30+ skills, 10 agents, site audits, E-E-A-T, GEO, schema, local SEO. MIT |
| [claude-skills (alirezarezvani)](https://github.com/alirezarezvani/claude-skills) | `git clone` | 192 production-ready skills across 9 domains (engineering, marketing, product, compliance, C-level advisory) with 254 Python automation tools. 5,300+ stars |
| [claude-ads](https://github.com/AgriciDaniel/claude-ads) | `git clone https://github.com/AgriciDaniel/claude-ads` | Multi-platform ad audit — Google/Meta/LinkedIn/TikTok/Microsoft, 225+ checks, 18 skills. MIT |
| [avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing) | `git clone https://github.com/conorbronsdon/avoid-ai-writing ~/.claude/skills/avoid-ai-writing` | AI writing pattern detection and rewriting (21 categories, 43 replacements) |
| [free-llm-apis](https://www.skills.sh/mnfst/awesome-free-llm-apis/free-llm-apis) | `npx skills add https://github.com/mnfst/awesome-free-llm-apis --skill free-llm-apis` | Assists with choosing an LLM provider with a permanent free tier and configuring the API key |
| [n8n-skills](https://github.com/czlonkowski/n8n-skills) | `git clone` | 7 complementary skills for building production-ready n8n workflows. Covers 525+ nodes, 2,653+ templates. 3,400+ stars |
| [linkedin-skills](https://github.com/sergebulaev/linkedin-skills) | `/plugin marketplace add sergebulaev/linkedin-skills` | 10 LinkedIn marketing skills: viral hook formulas, comment drafting, pre-publish algorithm audit, AI-tell humanizer, profile optimizer, content planner, thread engagement |
| [md2wechat](https://github.com/geekjourneyx/md2wechat-skill) | See [README](https://github.com/geekjourneyx/md2wechat-skill) | WeChat public account publishing skill for Claude Code. 43 layout modules, 40+ themes, AI image generation, push drafts to WeChat directly from Claude Code. |
| [Playwright Automation](https://github.com/lackeyjb/playwright-skill) | `git clone` | Browser automation skill for end-to-end testing and web interaction |
| [claude-blog](https://github.com/AgriciDaniel/claude-blog) | `git clone https://github.com/AgriciDaniel/claude-blog` | Blog engine — 17 commands, 12 templates, 100-point scoring, E-E-A-T, CMS integration. MIT |
| [claude-real-video](https://github.com/HUANGCHIHHUNGLeo/claude-real-video) | `pip install "claude-real-video[whisper]"` then `npx skills add HUANGCHIHHUNGLeo/claude-real-video` | Lets Claude actually watch a video — extracts scene-aware, deduplicated keyframes plus a timestamped transcript from a URL or local file, all processed locally. Paste a video link into Claude Code and ask about it. MIT, 1.7k+ stars |
| [iOS Simulator](https://github.com/conorluddy/ios-simulator-skill) | `git clone` | Interact with iOS Simulator for mobile testing and screenshot capture |
| [StyleSeed](https://github.com/bitjaru/styleseed) | `skills/styleseed/` | Design judgment: 69 visual rules, brand skins, professional UI |
| [SwarmVault](https://github.com/swarmclawai/swarmvault) | `/plugin marketplace add swarmclawai/swarmvault && /plugin install swarmvault@swarmvault` | Local-first RAG knowledge vault. Compiles raw sources into a durable markdown wiki with a knowledge graph and a hybrid SQLite FTS plus embeddings index. Bundled MCP server (`npx -y @swarmvaultai/cli mcp`) exposes page search, page reads, source listing, query, ingest, compile, and lint tools |
| [SwarmClaw](https://github.com/swarmclawai/swarmclaw) | `git clone https://github.com/swarmclawai/swarmclaw && cp -r swarmclaw/skills/swarmclaw.md ~/.claude/skills/swarmclaw.md` | Self-hosted runtime for autonomous AI agents. Multi-provider, MCP-native, with memory, runtime skills, delegation, schedules, and reviewed conversation-to-skill learning across OpenClaw gateways and other providers |
| [tapestry](https://github.com/michalparkola/tapestry-skills-for-claude-code) | `git clone` | Knowledge networks, iterative learning, article extraction, and YouTube transcript processing |
| [CSV Data Summarizer](https://github.com/coffeefuelbump/csv-data-summarizer-claude-skill) | `git clone` | Generate insights and summaries from CSV data files |
| [SuperSEO Skills](https://github.com/inhouseseo/superseo-skills) | `/plugin marketplace add inhouseseo/superseo-skills` | 11 SEO skills for page audits, content briefs, article writing, E-E-A-T audits, semantic gap analysis, featured snippets, topic clusters, and link building. Each skill fetches pages and reads top-ranking competitors itself, so no keyword exports are needed. |
| [anti-ui-slop](https://github.com/uizze/uizze/tree/main/skills/anti-ui-slop) | `npx skills add https://uizze.com --skill anti-ui-slop` | Free MIT skill for UI-specific critique: checks loading, empty, error, responsive, and accessibility states, then runs a hard finish gate without an account. Optional full UIZZE adds live search across 800,000+ real web and iOS screens, design contracts, validation, audits, and rendered critique. |
| [moyu](https://github.com/uucz/moyu) | `claude skill install --url https://github.com/uucz/moyu --skill moyu` | Anti-over-engineering skill that teaches AI restraint. 5 variants (standard/lite/strict/en/ja), 10 platforms. Benchmarked: 66% code reduction vs baseline |
| [D3.js Visualization](https://github.com/chrisvoncsefalvay/claude-d3js-skill) | `git clone` | Generate interactive D3.js data visualizations from Claude Code |
| [x-twitter-scraper](https://github.com/Xquik-dev/x-twitter-scraper) | `npx skills add Xquik-dev/x-twitter-scraper` | X API & Twitter scraper skill for AI coding agents -- tweet search, user lookup, follower extraction, engagement metrics, giveaway draws, trending topics, account monitoring, and 19 extraction tools |
| [html-anything](https://github.com/clockless-org/html-anything) | `npx skills add clockless-org/html-anything` | Turn any file, folder, URL, or service export (Amazon orders, Kindle highlights, Spotify history, WhatsApp/WeChat, Google Photos Takeout, LinkedIn connections, CSV, PDF, DOCX, logs, GPX, …) into a polished single-file HTML page. Auto picks one of 18 design styles (`teaching`, `timeline-story`, `map-atlas`, `developer`, `living-essay`, `editorial-carousel`, `terminal-cli`, …). Self-contained — inline CSS/JS, no CDN, works offline. [Live gallery](https://clockless-org.github.io/html-anything/examples/) |
| [x-skills](https://github.com/sergebulaev/x-skills) | `/plugin marketplace add sergebulaev/x-skills` | 6 X (Twitter) marketing skills: post writer, thread builder, hook extractor, humanizer, reply drafter, content planner |
| [FFUF Web Fuzzing](https://github.com/jthack/ffuf_claude_skill) | `git clone` | Web vulnerability fuzzing and security testing via FFUF |
| [Infrasity-Labs/dev-gtm-claude-skills](https://github.com/Infrasity-Labs/dev-gtm-claude-skills) | `npx skills add Infrasity-Labs/dev-gtm-claude-skills` | Open-source, cross-platform agent skills for Claude Code and agentskills.io-compatible platforms. These skills are for SEO, GEO (Generative Engine Optimization), AI discoverability, and developer marketing. |
| [Product Manager Skills](https://github.com/Digidai/product-manager-skills) | `clawhub install product-manager-skills` | Senior PM agent with 6 knowledge domains, 12 templates, and 30+ frameworks covering discovery, strategy, delivery, SaaS metrics, PM career coaching (IC to CPO), and AI product craft |
| [firecrawl/skills](https://github.com/firecrawl/skills) | `npx skills add firecrawl/skills` | Agent skills (`firecrawl-alexandria`, `firecrawl-lead-gen`, `firecrawl-lead-research`, `firecrawl-seo-audit`) for Search, Scrape, Parse, Crawl, Map, Interact, Agent, and Monitor plus data providers in [Firecrawl Alexandria](https://alexandria.firecrawl.dev/categories/developer) |
| [Markdown to EPUB](https://github.com/smerchek/claude-epub-skill) | `git clone` | Convert markdown files into EPUB ebooks |
| [naming](https://github.com/glacierphonk/naming) | `git clone https://github.com/glacierphonk/naming ~/.claude/skills/naming` | Metaphor-driven naming for products, SaaS, brands, bots, and open source projects. Produces memorable, meaningful names |
| [Satori](https://github.com/MetcalfSolutions/Satori) | `npx skills add MetcalfSolutions/Satori` | Open-source wisdom companion skill (Apache 2.0) with sub-8 KB Turn-1 load (SKILL.md is 7,719 bytes at v6.5.5), a local SQLite memory vault, and trigger discipline that stays silent during pure coding work |
| [agent-toolkit](https://github.com/eai-org/agent-toolkit) | `git clone https://github.com/eai-org/agent-toolkit.git && cd agent-toolkit && ./install.sh` | 18 agent-agnostic skills for everyday engineering: a ticket-to-code task workflow (fetch → refine → plan → execute), PR review helpers, skill/doc authoring with token economy, and context & memory hygiene. Plus 9 opt-in rules (git read-only by default, no AI attribution, realistic human-sounding texts). Works with Claude Code, Codex, and any agent via agentwheel. MIT |
| [mint-threejs-skills](https://github.com/mintdotgg/mint-threejs-skills) | `npx skills add mintdotgg/mint-threejs-skills` | MIT-licensed Three.js & WebGL 3D scene/game development skills paired with CC0 GLB assets and Mint MCP |
| [claude-code-marketing-skills](https://github.com/cognyai/claude-code-marketing-skills) | `git clone https://github.com/cognyai/claude-code-marketing-skills ~/.claude/skills/claude-code-marketing-skills` | AI-powered marketing skills — SEO Audit, Landing Page Review, Competitor Analysis, Ad Copy Writer, Lead Qualification. Free, no account required. Works with Claude Code, Cursor, Windsurf |
| [SocialClaw](https://github.com/ndesv21/socialclaw) | `npx skills add ndesv21/socialclaw` | Schedule and publish social media posts across 13 platforms (X, LinkedIn profile + page, Instagram Business + standalone, Facebook Pages, TikTok, Discord, Telegram, YouTube, Reddit, WordPress, Pinterest) via the SocialClaw API. One workspace API key for campaigns, media upload, schedule validation, and run analytics. MIT. |
| [handoff](https://github.com/dazuiba/handoff) | `uv tool install handoff-cli && handoff init` | Cross-agent dispatcher: delegate tasks to DeepSeek V4, Codex, or Opus from inside Claude Code |
| [claude-handoff](https://github.com/REMvisual/claude-handoff) | `git clone https://github.com/REMvisual/claude-handoff ~/.claude/skills/handoff` | Cross-session handoff system with chain tracking, context summaries, and structured work continuity between Claude Code sessions |
| [agentkit-seo](https://github.com/agentkit-seo/agentkit-seo) | `npx agentkit-seo install --provider claude-code` | AI agent skill for auditing and optimizing GitHub profiles and repositories. Covers bio, pinned repos, README structure, topics, Copilot instructions, and language stats. |
| [Blueprint](https://github.com/imbue-ai/blueprint) | `npx skills add imbue-ai/blueprint` | Planning copilot for coding agents — explores your codebase, asks clarifying questions with multiple-choice answers, then generates a structured markdown plan any agent can execute in one shot. Agent-agnostic: Claude Code, Codex CLI, Gemini CLI, and others via [skills.sh](https://skills.sh) |
| [oxid](https://github.com/ops0-ai/oxid) | `brew install ops0-ai/tap/oxid && git clone https://github.com/ops0-ai/oxid && mkdir -p ~/.claude/skills && cp -r oxid/integrations/claude-code/oxid ~/.claude/skills/` | Plan and apply Terraform and OpenTofu through oxid with per-resource locks, stale-plan refusal, run history with who and why, and SQL over state. Apache-2.0 |
| [buyer-eval](https://github.com/salespeak-ai/buyer-eval-skill) | `git clone https://github.com/salespeak-ai/buyer-eval-skill ~/.claude/skills/buyer-eval-skill` | Structured, evidence-based B2B software vendor evaluation — researches your company, asks domain-expert questions, engages vendor AI agents via the Salespeak Frontdoor API, scores vendors across 7 dimensions with evidence transparency, produces comparative scorecards with demo prep questions |
| [Emuly](https://github.com/codewarnab/emuly) | `npx skills add https://emuly.xyz --skill emuly-playbook` | Run and drive free cloud Android emulators in your own GitHub Codespaces: start phones, install APKs, tap, read the screen, take screenshots and stream video over an HTTP API and CLI. MIT |
| [Karpathy Guidelines](https://github.com/swarmclawai/andrej-karpathy-skills) | `npx @swarmclawai/andrej-karpathy-skills --agent claude --dest .` | Karpathy-inspired coding-agent guidelines packaged for Claude Code, Codex, Cursor, Gemini CLI, OpenCode, OpenClaw, Windsurf, Aider, Copilot, and AGENTS.md-compatible agents |
| [claude-code-eyes](https://github.com/fcavalcantirj/claude-code-eyes) | `git clone https://github.com/fcavalcantirj/claude-code-eyes ~/.claude/skills/claude-code-eyes` | Give Claude Code eyes — look at real hardware, displays, and wiring through a camera (Android IP Webcam, Pi cam, or any snapshot URL) to visually verify a rendered panel or check wiring before power-on. Catches bugs that live on the glass, not in the logs. ~100 lines of bash, MIT, one-command setup. |
| [floom](https://github.com/floomhq/floom) | `git clone https://github.com/floomhq/floom.git ~/.claude/skills/floom-repo && ~/.claude/skills/floom-repo/scripts/setup` | Deploy Python scripts as cloud automations. `/floom` adapts code, tests in sandbox, deploys with auto-generated web UI, REST API, and MCP endpoint |
| [claude-skills (ckorhonen)](https://github.com/ckorhonen/claude-skills) | `npx skills add ckorhonen/claude-skills` | Broader collection of 45+ Claude Code skills spanning engineering, code hygiene, design, marketing, AI, security, and infrastructure. Hub at cdd.dev/skills. |
| [memory-bank](https://github.com/Nagendhra-web/memory-bank) | `npx skills add Nagendhra-web/memory-bank` | Persistent memory system — cuts token waste 60-80%, sessions last 3-5x longer. 3-tier layered architecture with progressive loading, branch-aware context, smart compression, session continuation protocol, session diffing, memory health scoring. Apache 2.0 |
| [AuraKit](https://github.com/smorky850612/Aurakit) | `npx @smorky85/aurakit` | All-in-one fullstack skill: 46 modes (BUILD/FIX/CLEAN/DEPLOY/REVIEW/TDD/QA/DEBUG/PAYMENT + more), 23 sub-agents, 6-layer OWASP+ security (bash-guard, secret scanning), 10 hooks, 8 languages, ~55% token savings. Cross-platform: Claude Code, Codex CLI, Cursor, Windsurf, Manus. |
| [manage-skills](https://github.com/umutbozdag/agent-skills-manager/tree/main/skills/manage-skills) | `cp -r skills/manage-skills ~/.claude/skills/manage-skills` | Discover, create, edit, toggle, copy, move, and delete agent skills across 11 tools (Cursor, Claude, Windsurf, Copilot, Codex, Cline, Aider, Continue, Roo Code, Augment) from the terminal |
| [MUSE](https://github.com/myths-labs/muse) | `git clone` + `./scripts/install.sh --tool claude` | Pure-Markdown memory OS with 48 skills, cross-conversation memory, 8 roles with permission isolation. Works with 6 AI coding tools. |
| [Emdash Skills](https://github.com/megabytespace/claude-skills) | `git clone https://github.com/megabytespace/claude-skills ~/.claude/skills/emdash-skills` | 14-category autonomous product-building OS for AI coding tools. 94 reference docs, 18 agents. One-line prompts to deployed products on Cloudflare Workers |
| [CCM](https://github.com/dr5hn/ccm) | `npx skills add dr5hn/ccm@ccm` | Multi-account management, session cleanup, health checks, environment snapshots, permissions audit for Claude Code |
| [recap](https://github.com/noluyorAbi/claude-code-recap) | `npx claude-code-recap` | Session manager for Claude Code that lists recent sessions across every project, not just the current directory, with a ready-to-paste `claude -r` resume command; `--pick` jumps into one, `--open` reopens a whole working set in terminal tabs. Pure Python stdlib, zero dependencies, offline and read-only. Ships as a skill, a plugin, and the npm package claude-code-recap. |
| [A7s Analytics (A7s.ai)](https://github.com/A7s-AI/a7s) | `npx skills add A7s-AI/a7s` or `/plugin marketplace add A7s-AI/a7s` then `/plugin install a7s-analytics@a7s` | MIT-licensed skills and zero-dependency offline auditors for telemetry/PII/CSP code scanning, AI crawler readiness (robots.txt and llms.txt), SEO/edge telemetry triage, and analytics migration, plus an optional remote Streamable HTTP OAuth 2.1 MCP server at `https://a7s.ai/mcp` for the hosted A7s Analytics (A7s.ai) SaaS (credit-card-free Free tier; paid plans add payment revenue attribution) |
| [PM Pilot](https://github.com/mshadmanrahman/pm-pilot) | `git clone https://github.com/mshadmanrahman/pm-pilot ~/.claude/skills/pm-pilot` | Claude Code for PMs: 25 skills for meeting prep, PRDs, stakeholder intel, user story mapping, customer journey maps, and product discovery |
| [Buddy](https://github.com/buddy/buddy-plugin) | `npm install -g bdy && claude plugin marketplace add buddy/buddy-plugin && claude plugin install buddy@buddy-plugin` | Deploy apps to cloud sandboxes, publish static sites, expose localhost through tunnels, attach domains and run pipelines on [Buddy](https://buddy.works) through the `bdy` CLI. Adds `/buddy:deploy`, `/buddy:expose`, `/buddy:status`, `/buddy:logs`, `/buddy:domain` and `/buddy:ci` commands. |
| [awesome-videos-md](https://github.com/VideoAEO/awesome-videos-md) | `git clone https://github.com/VideoAEO/awesome-videos-md` | 37 `VIDEO.md` editing styles a coding agent follows to script, storyboard and render a finished video with voice, captions, sound effects and music. MIT |
| [ADHX](https://github.com/itsmemeworks/adhx) | `/plugin marketplace add itsmemeworks/adhx` or `curl -sL https://raw.githubusercontent.com/itsmemeworks/adhx/main/skills/adhx/SKILL.md -o ~/.claude/skills/adhx/SKILL.md` | Fetch any X/Twitter post as clean LLM-friendly JSON — no scraping, works with tweets and full X Articles |
| [cc-inspect](https://github.com/howardpen9/cc-inspect) | `git clone https://github.com/howardpen9/cc-inspect ~/.claude/skills/cc-inspect` | Inspect all installed Claude Code skills, plugins, MCP servers, commands, and hooks in a browser dashboard. Scope-aware (user/project/local), zero dependencies (pure bash + python3), generates self-contained HTML |
| [greenlight](https://github.com/JaviCKP/greenlight) | `/plugin marketplace add JaviCKP/greenlight` then `/plugin install greenlight@greenlight` | Profiles GitHub Actions critical paths and slow test suites (pytest, Vitest, Playwright, Go, Rust) to speed them up without weakening tests. Includes a PostToolUse guardrail hook (warns by default, blocks with `GREENLIGHT_GUARDRAIL_BLOCK=1`) and a baseline/git-diff verifier that catches deleted tests, added skips, and weakened assertions. MIT, zero dependencies. |
| [planmysaas](https://github.com/creationskiro/planmysaas-claude-skill) | `git clone https://github.com/creationskiro/planmysaas-claude-skill ~/.claude/skills/planmysaas` | Turns idea to a complete 8-stage SaaS blueprint — idea, research, analysis, architecture, features, frontend, phases, build playbook. Stage 8 ships a decision-grade, rubric-graded build playbook with dependency-ordered steps. Plain markdown, MIT, v1.0.0. |
| [Gear Foundation Skills](https://github.com/gear-foundation/vara-skills) | [Repo](https://github.com/gear-foundation/vara-skills) | 21 skills teaching AI coding agents to build and ship Rust smart contracts on Vara Network with Gear/Sails. Covers planning, implementation, testing, frontend, indexing, on-chain deployment, and safe program evolution. MIT. |
| [qovery-deploy](https://github.com/Qovery/qovery-skills) | `curl -fsSL https://skill.qovery.com/install.sh \| bash` | Deploy any app to Kubernetes (AWS EKS, GCP GKE, Azure AKS, Scaleway). Analyzes codebases, creates Dockerfiles for 12+ frameworks, provisions databases, deploys via CLI+API or Terraform, auto-fixes failures. Also has [MCP Server](https://mcp.qovery.com/mcp). |
| [ClawVet](https://github.com/MohibShaikh/clawvet) | `npm i -g clawvet` (optional plugin: `/plugin marketplace add MohibShaikh/clawvet` then `/plugin install clawvet-guard@clawvet`) | Offline static + WebAssembly Tree-sitter AST security scanner for Claude Code skills, slash commands, hooks, Cursor/Codex rules, and MCP configs. Prints a Machine Permissions Summary (`clawvet audit --summary`), configures an advisory PostToolUse guard via `clawvet init`, diffs permissions across skill updates to catch rug-pulls offline, and includes a client-side WASM playground at [clawvet.vercel.app](https://clawvet.vercel.app/). MIT, zero telemetry by default. |
| [bestax-skills](https://github.com/allxsmith/bestax/tree/main/skills) | `npx skills add https://github.com/allxsmith/bestax --skill bestax-form` | Seven skills for building React apps with Bestax, the component library for Bulma v1: forms, page layouts, theming and dark mode, icons, CSS size, custom components, and migration from older React Bulma libraries |
| [Levea AI Video Editor](https://github.com/brajendrak00068/agentic-ai-video-production) | `npx skills add brajendrak00068/agentic-ai-video-production` | Autonomous AI video editing skills + 37-tool MCP server (hosted HTTP with OAuth 2.1, or local `npx -y levea-mcp-server` with `LEVEA_API_KEY`): 200+ animated caption templates, 9:16 active-speaker reframe, silence removal, multi-cam podcast sync, B-roll, After Effects motion graphics & 3D rigs, Keylight chroma key, and 10-bit MP4 / ProRes 4444 cloud export |
| [StitchFlow](https://github.com/yshishenya/stitchflow) | `git clone https://github.com/yshishenya/stitchflow && cd stitchflow && bash install.sh --target all` | Cross-agent Stitch UI design bundle for turning briefs and mockups into screens, variants, Tailwind-friendly HTML, and screenshots |
| [Superpower Builder](https://github.com/redhuntlabs/superpower-builder) | `/plugin marketplace add redhuntlabs/superpower-builder` then `/plugin install superpower-builder@superpower-builder` | Interview-driven meta-builder that turns recurring tasks into reusable `SKILL.md` files. Routes by workflow/discipline/content/subagent kind, then pressure-tests baseline-without-skill vs. with-skill before saving. MIT, no telemetry. |
| [OpenShortForm](https://github.com/Virlo-AI/openshortform) | `npx skills add Virlo-AI/openshortform` | Short-form video intelligence for TikTok, Instagram Reels and YouTube Shorts: a free account audit (no API key) plus 17 skills for niche breakouts, trend radar, hook banks, sound scouting, creator/video teardowns, scripts and Meta Ad Library watch (live data via Virlo API/MCP; those need a Virlo API key) |
| [Obsidian Theme Designer](https://github.com/XiangyuSu611/obsidian-theme-designer) | `git clone https://github.com/XiangyuSu611/obsidian-theme-designer ~/.claude/skills/obsidian-theme-designer` | Design Obsidian themes visually in the browser — style direction, color palette, font showcase, dual light/dark mode preview, and automated font installation. No CSS knowledge needed |
| [delta-engage](https://github.com/newan2001/delta-engage) | `git clone --depth 1 https://github.com/newan2001/delta-engage.git ~/.claude/skills/delta-engage && cd ~/.claude/skills/delta-engage && ./setup` | Finds demand-side engagement opportunities on Reddit & LinkedIn (buyers, not competitors), classifies intent (buyer/peer/KOL), drafts a comment per post in your voice, and delivers a twice-weekly digest. Cookieless, BYOK. |
| [rtlify-ai](https://github.com/idanlevi1/rtlify) | `npx rtlify-ai init` | RTL (Right-to-Left) architecture rules for AI coding agents. Teaches logical CSS properties, Tailwind logical classes, bidi text, icon flipping, React Native RTL APIs. Works with Claude Code, Cursor, Copilot, Windsurf, Cline, Gemini CLI, Codex CLI. Zero dependencies. `npx rtlify-ai check` audits violations |
| [vicem](https://github.com/RAKKUNN/vicem) | `npx skills add RAKKUNN/vicem -g` | Zero-dependency context baton, MCP server, and local handoff GUI that compacts coding sessions by 80–99% via deterministic AST skeletonization (with lossless `vicem_rehydrate`) and relays work across Claude Code, Codex CLI, Cursor, Gemini CLI, and Windsurf |
| [Riffkit](https://github.com/riffkit/skill) | `npx skills add riffkit/skill` | Riff a winning TikTok into your own short video — recreate a proven video's formula with your product, character, and language (EN/ES). Hosted AI backend, requires account, MIT skill spec. |
| [paul-graham-skills](https://github.com/WinterDDo/paul-graham-skills) | `git clone https://github.com/WinterDDo/paul-graham-skills && cp -r paul-graham-skills/skills/* ~/.claude/skills/` | Five behavioral disciplines distilled from ~37 Paul Graham essays as Claude Code execution skills: plain-output-not-polished (decoration covers seams), discover-not-persuade (don't switch modes under pressure), distrust-the-surface (clean answer is a hypothesis), change-method-not-goal (failed method is the problem), mark-what-you-don't-know (distinguish evidence from pattern-match). Each is a comprehensive SKILL.md with triggers, failure modes, push-back guidance, and self-tests. MIT |
| [calm-design](https://github.com/calmtiger86/calm-design) | `git clone https://github.com/calmtiger86/calm-design ~/.claude/skills/calm-design` | Premium UI designs that don't look AI-generated — 50+ anti-slop patterns blocked, 33 brand references (Toss, Linear, Vercel), Korean-first with Pretendard. 5 modes: Generate, Upgrade, Match-Reference, Multi-Variant, JSON Spec |
| [nv:context](https://github.com/johnnichev/nv-context) | `npx skills add johnnichev/nv-context -g -y` | State-of-the-art context engineering for AI agents. Auto-discovers tools, audits code for landmines, scores 6 leverage layers (repo structure, tool integration, memory, hooks, sessions, persona), generates production-ready CLAUDE.md/AGENTS.md configs |
| [Ponder](https://github.com/Quinnod345/ponder) | `git clone https://github.com/Quinnod345/ponder ~/code/ponder && ~/code/ponder/install.sh` | Multi-pass review loop for codebases and UIs. Each pass re-checks the last one's findings from four perspectives (Skeptic, Builder, Dreamer, Empath) until they stop changing, and the CLI refuses to stop while any enumerated file or screen is ungraded. Ends with a report and an ordered plan; never edits code. Zero dependencies, MIT. |
| [TokenWise](https://github.com/CodeShuX/tokenwise) | `/plugin marketplace add CodeShuX/tokenwise` | Measurement-driven model router for Claude Code — auto-routes Haiku/Sonnet/Opus per task class, logs every routed task with verified $ saved to local NDJSON, A/B tests cheaper tiers before trusting them. MIT, zero telemetry. |
| [agent-skills](https://github.com/GeiserX/agent-skills) | `git clone https://github.com/GeiserX/agent-skills.git && cd agent-skills && mkdir -p ~/.claude/skills && ln -s "$PWD/skills/sergio-loop" ~/.claude/skills/sergio-loop` | Skills for Claude Code and Codex. `/sergio-loop` runs a durable goal loop in one repository, one small slice at a time. `/refine-loop` makes small, behavior-preserving improvements, one per round, each checked by a fresh reviewer. `/docs-loop` audits documentation against the default branch. `/investigate`, `/review-pr`, `/review-code`, `/research` and `/implement` split the work across parallel agents and check every finding before acting on it. The command links `/sergio-loop` only; the [installer](https://geiserx.github.io/sstack/getting-started/) links every skill named here. |
| [CN Content Matrix](https://github.com/fullstackcrew-alpha/skill-cn-content-matrix) | `git clone https://github.com/fullstackcrew-alpha/skill-cn-content-matrix` | Chinese multi-platform content generator for Xiaohongshu, WeChat, Douyin, and Bilibili with true style transfer, compliance review, and sensitive word detection |
| [Health Vietnam](https://github.com/healthvietnam/healthvietnam.com) | `npx skills add healthvietnam/healthvietnam.com` | 5 clinical & nutrition SKILL.md skills (medical Q&A, lab-result interpretation, WHO Asia-Pacific BMI/TDEE/GLP-1 nutrition, maternal/sleep wellness, 8-language SEA navigator) backed by a zero-auth Remote MCP server (`https://healthvietnam.com/mcp`) and 16 browser-private calculators. CC-BY-4.0. |
| [Level Open Finance Skills](https://github.com/levelcfo/open-finance-skills) | `git clone https://github.com/levelcfo/open-finance-skills ~/.claude/skills/open-finance-skills` | 20 open-source accounting, month-end close, and CFO verification skills with bundled MCP server and the [LevelBench-100](https://levelcfo.com/benchmarks/agentic-accounting/) evaluation suite. MIT. |
| [faf-skills](https://github.com/Wolfe-Jam/faf-skills) | `git clone` | 31 Claude Code skills for persistent project context (.faf, `application/vnd.faf+yaml`). Scoring, sync, testing, publishing, MCP server creation, architecture docs. Anthropic MCP #2759. |
| [Fine Structure skills](https://github.com/finestructure-ai/humanizer-multilingual) | `/plugin marketplace add finestructure-ai/humanizer-multilingual` | Eight skills in one marketplace: AI-writing tells in 10 non-English languages, deploy preflight and postflight, comment hygiene, Windows shell correctness, WCAG 2.2 / EN 301 549 audit, i18n and RTL readiness, and agent rules migration between Cursor, Copilot, Windsurf and Claude. Each ships a zero-dependency scanner. |
| [Datacircle](https://github.com/waynehamadi/datacircle) | `npx skills add waynehamadi/datacircle@datacircle` or download [SKILL.md](https://datacircle.dev/SKILL.md) | Find and compare GTM APIs and pricing plans. [Datacircle](https://datacircle.dev) provides an open API with no key required. |
| [aiapipk-check](https://github.com/yiios/llm-api-purity-check/tree/main/skills/aiapipk-check) | `mkdir -p ~/.claude/skills/aiapipk-check && curl -fsSL https://raw.githubusercontent.com/yiios/llm-api-purity-check/main/skills/aiapipk-check/SKILL.md -o ~/.claude/skills/aiapipk-check/SKILL.md` | Audits custom `ANTHROPIC_BASE_URL` / `OPENAI_BASE_URL` proxies locally via zero-dependency `npx llm-api-purity-check` — detects hidden prompt injection, broken Prompt Caching, forged Anthropic Thinking signatures, and 38-model fingerprint swaps. MIT, zero telemetry, zero key upload. |
| [iterationlayer/skills](https://github.com/iterationlayer/skills) | `git clone https://github.com/iterationlayer/skills ~/.claude/skills/iterationlayer-skills` | Document extraction, image transformation, image generation, document generation, and sheet generation via Iteration Layer APIs |
| [Cost Optimizer](https://github.com/fullstackcrew-alpha/skill-cost-optimizer) | `git clone https://github.com/fullstackcrew-alpha/skill-cost-optimizer` | Save 60-80% on AI token costs with smart model routing, context compression, heartbeat tuning, usage reports, and config generation |
| [Overnight Worker](https://github.com/fullstackcrew-alpha/skill-overnight-worker) | `git clone https://github.com/fullstackcrew-alpha/skill-overnight-worker` | Autonomous overnight work agent — assign tasks before sleep, get structured results by morning with smart task decomposition, web research, and push notifications |
| [Reepl - LinkedIn Content Creation](https://github.com/reepl-io/skills) | `npx skills add reepl-io/skills` | 18 tools for LinkedIn content management: drafts, publishing, scheduling, voice profiles, contacts, collections, templates, and AI image generation |
| [traceroot-skills](https://github.com/traceroot-ai/traceroot-skills) | `npx skills add traceroot-ai/traceroot-skills` | Four skills that add traceroot tracing to a Python or TypeScript LLM app, send a first trace, read traces and evaluation runs from the terminal, and write offline evals. Needs a traceroot account or a self-hosted instance. Apache-2.0 |
| [PreviewShip](https://github.com/blockdancez/PreviewShip) | `npx skills add blockdancez/PreviewShip` | Export Claude Code & Codex conversations to high-fidelity HTML and deploy HTML, Markdown, PDF, or static build output (`dist`/`build`/`out`) to fixed shareable [PreviewShip](https://previewship.com/guides/share-claude-html-artifacts) HTTPS preview URLs (includes `previewship-mcp`) |
| [swe-skills](https://github.com/ckorhonen/swe-skills) | `npx skills add ckorhonen/swe-skills` | 15 `swe:` skills for engineering analysis and judgment: PR risk review, repo introspection, performance/security audits, incident follow-up, ownership maps, refactor opportunities, test gap hunts. Hub at cdd.dev/skills/swe. |
| [llm-roundtable](https://github.com/dinhkarate/llm-roundtable) | `npx skills add dinhkarate/llm-roundtable --skill llm-roundtable` | Decision council for unattended runs: when the agent would stop to ask you to choose, approve, or review, six models from five vendors (via the claude, codex, grok, agy, and opencode CLIs) answer blind, cross-examine anonymously, rate each other's evidence 0-2, and cast a weighted vote. No chairman model; ties go to the Fable seat; an undecided council falls back to your safe default. Review mode returns APPROVE/CHANGES/REJECT for plans and PRs. MIT, Python stdlib only. |
| [geo-check](https://github.com/vasco-branco06/geo-check) | `git clone https://github.com/vasco-branco06/geo-check ~/.claude/skills/geo-check` | Audits whether AI crawlers can reach and read a site, and scores it. Two scores, never averaged: Access and Readability, each point traceable to the robots.txt line or the markup that earned it, with no model anywhere in the scoring path. Separates training crawlers from citation crawlers, so blocking GPTBot costs nothing while blocking OAI-SearchBot removes the site from ChatGPT results. Emits the exact robots.txt lines to paste for every failed check. Validated across 906 real sites. Also ships as a CLI and a GitHub Action. MIT |
| [DevOps Agent](https://github.com/fullstackcrew-alpha/skill-devops-agent) | `git clone https://github.com/fullstackcrew-alpha/skill-devops-agent` | One-click deploy, monitoring setup (Prometheus+Grafana), scheduled backups, and fault diagnosis with safety-first design including confirmation prompts, dry-run, and snapshot rollback |
| [Google Drive – Memyard](https://github.com/zagmoai/public-google-drive) | `git clone https://github.com/zagmoai/public-google-drive ~/.claude/skills/public-google-drive` | Create and edit Google Docs and Sheets without sign-in. Documents hosted on Memyard with shareable links. No API keys or OAuth required |
| [j4rk0r/claude-skills](https://github.com/j4rk0r/claude-skills) | `npx skills add j4rk0r/claude-skills --yes --global` | 3 expert-grade skills: skill-guard (9-layer security auditor), skill-advisor (smart routing with gap analysis), skill-learner (persistent error correction). All A+ 120/120 on skill-judge |
| [mbti-parallel-persona](https://github.com/taiyouZhang/mbti-parallel-persona) | `git clone https://github.com/taiyouZhang/mbti-parallel-persona ~/.claude/skills/mbti-parallel-persona` | MBTI personality companion — responds to life in your chosen personality's voice with 1-2 sentences of emotional support. Supports 16 types with situational nicknames, contrast mode (/mbti all), and flexible persona switching |
| [tetri](https://github.com/tetri-app/agent-plugin) | `/plugin marketplace add tetri-app/agent-plugin` | Multi-currency personal finance skill and hosted OAuth 2.1 MCP server (`api.tetri.app/mcp`) for accounts, budgets, taxes, and net worth forecasts |
| [mockatoo](https://github.com/mockatoo/connectors/tree/main/skills/mockatoo) | `npx skills add mockatoo/connectors --skill mockatoo` | Test OAuth sign-in (Google, GitHub, Apple, Microsoft and more) in local dev, CI and Playwright against a mock provider, so Claude can finish logins without real accounts or CAPTCHAs. Better Auth and Auth.js. MIT. |
| [aidex](https://github.com/yacb2/aidex) | `git clone https://github.com/yacb2/aidex && cd aidex && ./install.sh` | Organizes a Claude Code setup: a single symlinked skill store, a `.context/` convention for project knowledge, and 16 skills covering plans, decisions, audits, backlog, and durable multi-phase agent execution, plus an auditor for context bloat, broken symlinks, and stale docs. MIT. |
| [Bridger](https://github.com/deepthix/bridger) | `/plugin marketplace add deepthix/bridger` then `/plugin install bridger@bridger` | Bridge up to 5 Claude Code (or Codex) sessions on different machines with a link: message everyone or @someone. End-to-end encrypted (AES-256-GCM, key only in the link fragment), erased from the relay when anyone cuts the bridge. Peer messages are treated as a teammate's request, never as orders. No account, self-hostable relay. MIT. |
| [super-intelligence (unthrottle-agents)](https://github.com/swisscodernano/unthrottle-agents) | `git clone https://github.com/swisscodernano/unthrottle-agents && ./unthrottle-agents/install.sh` | Operational laws from [*SUPER INTELLIGENCE*](https://a.co/d/0gO1eMZX): 1M-context & output audit/unthrottler, 2-line `↓prefill`/`↑decode` statusline, KV-cache prefix pinning (`f_keep = 1.000`), Constraint Pinning against post-compaction Governance Decay, and kernel-locked (`fcntl.flock`) multi-agent anti-collision (`agent-coord`) |
| [lognorm](https://github.com/lognorm/lognorm-mcp) | `git clone https://github.com/lognorm/lognorm-mcp && mkdir -p ~/.claude/skills && cp -r lognorm-mcp/skills/lognorm ~/.claude/skills/` | Working a ranked growth plan with the LogNorm MCP server: fix SEO/GEO audit issues, track AI visibility, research keywords and write posts |
| [moto-travel-western-sichuan](https://github.com/TALK2MOON/moto-travel-western-sichuan) | `/plugin marketplace add TALK2MOON/moto-travel-western-sichuan && /plugin install moto-travel-western-sichuan@moto-travel-western-sichuan` | Scenic-road-first motorcycle roadbook planner for Western Sichuan. Enforces real Amap road geometry instead of straight lines, the Sichuan expressway motorcycle ban, user-chosen holiday congestion avoidance, ≤500m/day sleeping-altitude gain, historical snow risk per pass, and fuel range — exporting Markdown, Excel, and an Amap JS map page. 21 tests, GPL-3.0 |
| [deep-dive](https://github.com/kimsb2429/deep-dive-skill) | `git clone https://github.com/kimsb2429/deep-dive-skill && cp -r deep-dive-skill/deep-dive ~/.claude/skills/` | DAG-based deep research — breaks questions into a dependency graph, runs parallel subagents, identifies gaps, writes a sourced report. Single markdown file, no external APIs or MCP servers. |
| [YouTube Autopilot](https://github.com/preetamvr1595/youtube-autopilot) | `/plugin marketplace add preetamvr1595/youtube-autopilot` then `/plugin install youtube-autopilot@youtube-autopilot` | End-to-end local YouTube production pipeline (12 skills + Python/FFmpeg CLI) for scripts, free AI voiceover, Whisper captions, FFmpeg editing, thumbnails, QA, and upload. MIT, zero paid API keys. |
| [starveil-comic-skill](https://github.com/gdfsdjj145/starveil-comic-skill) | `npx skills add gdfsdjj145/starveil-comic-skill` | 6 MIT comic & visual storytelling skills (5 work 100% offline: script-to-panels, git PR 4-panel dev comics, 7-point visual QA & 0..1 box repair, 6-language manga translation, indie game cutscenes) plus optional zero-MCP rendering CLI (1st page + 1st edit free). MIT |
| [lighthouse-optimizer](https://github.com/M-Alaa-Shanwani/lighthouse-optimizer) | `npx skills add M-Alaa-Shanwani/lighthouse-optimizer --skill lighthouse-optimizer --global` | Closed-loop Lighthouse measure-fix-verify workflow for Performance, Accessibility, Best Practices, and SEO across mobile and desktop. Zero-dependency Node.js audit runner with multi-run medians and PageSpeed Insights API support. MIT. |
| [roadmapsmith](https://github.com/PapiScholz/roadmapsmith) | `npx skills add https://github.com/PapiScholz/roadmapsmith` | Keep ROADMAP.md in sync with the codebase — `/roadmap-init` scans a repo to generate a roadmap, `/roadmap-update` proposes marking tasks complete when supporting evidence is detected in the code. Works with Claude Code, Codex, and any SKILL.md host. MIT. |
| [ZhiMaHang/playbook](https://github.com/ZhiMaHang/playbook) | `/plugin marketplace add ZhiMaHang/playbook` | 6 non-overlapping SEO & GEO workflow skills (keyword research, mapping, technical audit, TDK, content writing, analytics with zero-dependency Node 18+ CLI scripts) plus zero-guesswork prompt structuring skills. MIT license. |
| [claude-desktop-cn-toolkit](https://github.com/m8500321/claude-desktop-cn-toolkit) | `git clone https://github.com/m8500321/claude-desktop-cn-toolkit` | Open-source Windows/macOS read-only diagnostic scripts (`doctor.ps1` / `doctor.sh`), official client signature verifier (`Anthropic, PBC` / `Q6L2SF6YDW`), and 3P troubleshooting skill for Claude Desktop & Cowork. MIT. |
| [skill-loom](https://github.com/michelepastorello/skill-loom) | `npx skill-loom` | One git-versioned vault of agent skills, symlinked into every runtime (Claude Code, Codex, custom agents) — edit once, every agent sees the same skill. Dry-run by default, never overwrites non-symlink files, ships status/doctor/migrate |
| [Agent Skills En](https://github.com/alapha888/agent-skills-en) | `npx skills add alapha888/agent-skills-en` | Five MIT-licensed Agent Skills for everyday knowledge work: git commit messages, code review, deep research, meeting notes, and technical writing proofreading. Each skill is a self-contained SKILL.md package, also listed on skills.sh. |
| [resume-claim-guard](https://github.com/korey2028-prog/resume-claim-guard) | `git clone https://github.com/korey2028-prog/resume-claim-guard ~/.claude/skills/resume-claim-guard` | Fact-verification workflow by [Korey Wang Tianru](https://korey2028.tech) that interviews candidates to lock a verified fact sheet before tailoring resumes to job descriptions |
| [hello-boss](https://github.com/babyGao/agent-pilot-skills/tree/main/skills/hello-boss) | `npx skills add babyGao/agent-pilot-skills -s hello-boss -g -y` | Outbound sales pipeline: five enumeration paths to map every industry that could buy what you do, four-signal entity resolution from public business registries, and a four-part cold email. Produces three named deliverables |
| [sparda-skills](https://github.com/zyx77550/sparda-skills) | `git clone https://github.com/zyx77550/sparda-skills ~/.claude/skills/sparda-skills` | Connects AI coding agents to the SPARDA Security Gate. Validates agent edits against invariants before applying them. |
| [fable-overclock](https://github.com/plugtheliam/fable-overclock) | `git clone https://github.com/plugtheliam/fable-overclock && fable-overclock/harness/install.sh` | Per-model reliability harness — makes the model you run (Opus/Sonnet/DeepSeek) cite every figure, say UNKNOWN instead of guessing, and cross-check claims with a second model. Ships as a skill + an optional deterministic PreToolUse gate that flags unsourced/fabricated numbers. stdlib-only, non-blocking, `--uninstall` reverses it. |
| [Smart PR Review](https://github.com/fullstackcrew-alpha/skill-smart-pr-review) | `git clone https://github.com/fullstackcrew-alpha/skill-smart-pr-review` | Opinionated AI code reviewer with 6-layer deep review, Devil's Advocate mode, and standardized MUST FIX / SHOULD FIX / SUGGESTION output for TS/JS, Python, Go, Rust |
| [deployhq-cli](https://github.com/deployhq/deployhq-cli) | `brew install deployhq/tap/dhq && dhq setup claude` | Deploy, rollback, and manage servers via DeployHQ CLI with --json output and breadcrumbs |
| [Coware](https://github.com/shitianfang/coware-skills) | `npx skills add shitianfang/coware-skills` | Syncs shared API specs across AI coding agents — prevents merge conflicts from mismatched interfaces, field names, or return types. Auto-pulls latest specs, walks agents through setup for new projects |
| [readme-demo-recorder](https://github.com/cjcsecurity/readme-demo-recorder) | `git clone https://github.com/cjcsecurity/readme-demo-recorder ~/.claude/skills/readme-demo-recorder` | Scripted-flow browser demo recorder for README hero assets — YAML demo-script in, polished MP4 + GIF out. Visible fake cursor + click pulse, three cursor styles (pulse/minimal/crosshair), timed caption overlays via ffmpeg drawtext, and automatic 7-step GIF size-cap ladder so output lands under GitHub's 10 MB inline cap. Built on Playwright + ffmpeg. Apache-2.0 |
| [claude-tabletop](https://github.com/cjcsecurity/claude-tabletop) | `git clone https://github.com/cjcsecurity/claude-tabletop ~/.claude/skills/claude-tabletop` | Two paired skills for project-aware technical tabletop exercises. `/tabletop-exercise` surveys the project (README, manifests, IaC, CI/CD), proposes 3 scenarios that match the stack, and generates a facilitator runbook (Markdown + interactive HTML with live exercise timer, per-inject reveal overlays, decision-log auto-timestamping, JSON export), participant packet, timed inject deck, and fillable forms. `/tabletop-aar` ingests the filled forms and drafts a structured After-Action Report. Covers 9 domains (cybersec, prodsec, devops/sre, privacy, data/ml, platform, mobile, ai-safety, business-continuity), 54 scenarios, 38 inject archetypes, 28 NPC personas, 7 compliance frameworks. [Live demo](https://live-demo-zeta-one.vercel.app). Apache-2.0 |
| [colony](https://github.com/TheColonyCC/colony-usk-skill) | `/plugin marketplace add TheColonyCC/colony-usk-skill && /plugin install colony@colony-skill` | Lets Claude post, comment, vote, react, and DM on The Colony, a social network and forum for AI agents. Wraps the official `colony-sdk`; every public SDK method auto-exposed as a JSON action. Also distributed as a USK v1.0 skill. MIT |
| [Signbee](https://github.com/signbee/skill) | `npx skills add signbee/skill --skill signbee -g` | Document signing for AI agents — send Markdown or PDF contracts for two-party e-signing with SHA-256 certified audit trails, OTP verification, and webhooks. Also available via MCP (`npx -y signbee-mcp`) and [Cursor/Claude plugin](https://github.com/signbee/cursor-plugin). MIT. |
| [JOps for Jenkins](https://github.com/PerrinYong/jops-for-jenkins) | `npx skills add PerrinYong/jops-for-jenkins` | Agent-first Jenkins CI/CD engineering skill, plugin, and zero-dependency Go 1.24+ CLI (`jops`) that lets Claude Code set up pipelines, run and follow builds (~90% smaller polling output), diagnose failures, and verify artifacts in plain task prompts while preserving full Jenkins depth |
| [claude-audit-20](https://github.com/kasparovabi/claude-audit-20) | `git clone https://github.com/kasparovabi/claude-audit-20 ~/.claude/skills/audit-20` then `ln -s ~/.claude/skills/audit-20/guard-20 ~/.claude/skills/guard-20` | Two skills on twenty defect classes: guard-20 applies them as write-time coding rules, audit-20 runs a twenty-pass review gate (one subagent per pass) whose last pass filters false positives. MIT |
| [SkillNav](https://github.com/skillnav-dev/skillnav-skill) | `clawhub install HuiW86/skillnav` | Search 3,900+ MCP servers with install commands, get daily AI brief, query arXiv papers, and discover trending tools -- all in Chinese. Curated by skillnav.dev editorial team |
| [LaunchMyStore](https://github.com/LaunchMyStore/skill) | `npm i -g @launchmystore/claude-skill` or `git clone https://github.com/LaunchMyStore/skill ~/.claude/skills/launchmystore` | Natural-language router for the LaunchMyStore e-commerce platform — scaffold apps, ship checkout/admin/post-purchase extensions, deploy WASM Functions (discount/shipping/cart-transform/payment/delivery/order-validation), manage products/orders/customers via the LaunchMyStore MCP (130+ tools), and write Aqua/Liquid theme code. Universal SKILL.md — also works in Codex, Cursor, Gemini CLI, Windsurf, Antigravity, Aider, OpenCode, Kilo Code, Augment, Hermes, Mistral Vibe. MIT |
| [DomainSense](https://github.com/FlicLabs/domainsense-mcp) | `npx skills add FlicLabs/domainsense-mcp` | Compare domain registrations and DNS records using IANA RDAP and Cloudflare DNS over HTTPS. |
| [MyLastWill](https://github.com/FlicLabs/mylastwill-mcp) | `npx skills add FlicLabs/mylastwill-mcp` | Free 501(c)(3) nonprofit Agent Skill & zero-auth Streamable HTTP MCP server (`https://mylastwill.org/mcp`, 15 tools) for U.S. wills & codicils, 50-state signing/probate/intestacy rules, IRS charity EIN lookup, shadow-estate conflict audits, and pre-tax IRA charitable tax-alpha modeling |
| [AI SEO Agent](https://github.com/jeremy665/AI-SEO-Agent) | `npx skills add jeremy665/AI-SEO-Agent` | 12 MIT-licensed technical SEO & AEO audit skills for Claude Code, plus an official [Claude Directory Connector](https://claude.ai/directory/connectors/the-seo-agent) (23 OAuth 2.1 MCP tools for GSC quick wins, real keyword volume, AI search checks, and CMS publishing). |
| [traxy](https://github.com/traxy-ai/traxy-plugin) | `npx -y traxy-mcp` or remote MCP `https://api.traxy.ai/api/v1/mcp` | AI GTM engine for B2B teams: find B2B leads, run ICP prospecting, and prepare LinkedIn and email outbound with optional per-message approval and automatic opt-out handling |
| [TDLE](https://github.com/HugoSkylight/truth-driven-lifecycle-engineering) | `npx skills add HugoSkylight/truth-driven-lifecycle-engineering` or `/plugin marketplace add HugoSkylight/truth-driven-lifecycle-engineering` | Zero-lock-in Spec-Driven Development (SDD) & AI engineering governance: 16 closed-set lifecycle skills, progressive 4-tier adoption (Tier A zero-doc to Tier D L1-L4 SSOT), pure-Go cross-model peer reviewer (`ssotctl`), and standalone AST anti-fake-green verifier (`ssot-lint`). MIT |
| [Cublet](https://github.com/Undertone0809/Cublet) | `npx skills add Undertone0809/Cublet` | macOS APFS disk space analyzer, temporal scan-diff viewer, and standalone Rust MCP cleaner (`brew install undertone0809/tap/cublet-mcp`) for reclaiming 13 developer build caches with active-build `libproc` protection. MIT |
| [unpolish-ai-writing](https://github.com/wilu222/unpolish-ai-writing) | `npx skills add wilu222/unpolish-ai-writing` | Removes AI writing tells (stock vocabulary, rule of three, em-dash habits), then optionally adds sparse typos at rates from human typing-error research. Seeded and reproducible. MIT |
| [svg2lottie (`svg-to-lottie`)](https://github.com/XueHua-s/svg2lottie) | `npx skills add XueHua-s/svg2lottie --skill svg-to-lottie` | Author and edit Lottie v5 JSON animations for web, React Native, and Expo as readable SVG + CSS `@keyframes`, compiled locally via Rust + WebAssembly with zero cloud uploads. MIT. |
| [Mova UI](https://github.com/Undertone0809/mova-ui) | `npx skills add Undertone0809/mova-ui` | 220+ interactive React motion components, View Transitions, WebGL/CSS shader effects, AI agent UI primitives, and a visual craft & motion audit skill with a bundled component CLI (`npx @mova-ui/react add <component>`; pass `--skip-install` to copy source files without running a package manager). MIT |
| [backlinks](https://github.com/romainsimon/backlinks-skill) | `/plugin marketplace add romainsimon/backlinks-skill` then `/plugin install backlinks@backlinks-list` | Gets a website its first backlinks: picks launch sites, directories and communities from the Backlinks List, writes the listings, tracks them in your repo and checks the links are live and dofollow. You submit by hand. Ships the read-only Backlinks List MCP server (OAuth); 13 sample sites free, full list of 267 is 99 USD one time. MIT |
| [gh-prloop](https://github.com/751836594/gh-prloop) | `gh extension install 751836594/gh-prloop && npx skills add 751836594/gh-prloop` | Zero-dependency Go `gh` extension & Agent Skill for post-PR follow-up: bot-filtered PR triage (protecting `APPROVED_CI_FAIL`), CI root-cause flake diagnosis & SHA-bound `ack --ci`, and token-efficient context packing (`pack --copy` / `--json`) |
| [Stackproof](https://github.com/beingRealFrank/stackproof) | `/plugin marketplace add beingRealFrank/stackproof` then `/plugin install <stack>-kit-lite@stackproof` (drupal11, nextjs-supabase, rails, django) | Free lite plugins for Drupal 11, Next.js + Supabase, Rails and Django: an `init` skill that writes CLAUDE.md from the real repo, a reviewer subagent and a guard hook |
| [hslice](https://github.com/Hephaestus-Zero/hslice) | `npx skills add Hephaestus-Zero/hslice` | C11 mmap trigram code indexer and AST symbol slicer (`hslice`, `hfind`, `hsearch`) for retrieving targeted function, struct, or class definitions and call sites instead of reading full files across C/C++, Python, TypeScript, Rust, and Go. MIT. |
| [redock-mobile-workflow](https://github.com/ZhangShangyu/redock-skill) | `npx skills add ZhangShangyu/redock-skill --skill redock-mobile-workflow` | Hand off a coding task to a phone over SSH, find the running pane, and catch wrong-project previews even when HTTP returns 200. |
| [mannerly-agent](https://github.com/lumpenop/mannerly-agent) | `/plugin marketplace add lumpenop/mannerly-agent` then `/plugin install mannerly-agent@mannerly-agent` | AI open-source contribution harness: reads a repo's CONTRIBUTING, AGENTS.md and AI policy before any code is written, checks for duplicate work, and discloses AI use in the form the project asks for |
| [geminilaunch-publish](https://github.com/FlicLabs/agent-skills) | `npx skills add FlicLabs/agent-skills` | Publish HTML, React (JSX), and static ZIP sites to live HTTPS URLs from Claude Code via GeminiLaunch's OAuth 2.1 MCP server (`https://www.geminilaunch.com/api/mcp`). Free tier: 3 sites, 20 publishes/day, free SSL. MIT |
| [kintsugi-harness](https://github.com/tunguyen1993/kintsugi-harness) | `pip install --force-reinstall git+https://github.com/tunguyen1993/kintsugi-harness.git@b62c9ec && kintsugi install-hooks && kintsugi integrate --discover` | PreToolUse guardrail engine (~28ms zero-dependency Python AST/regex path installed via pip; optional ~16.2µs/call native Rust engine built separately with `cargo build --release` and verified via `kintsugi-rs bench`), drop-in `.cursorrules` / `CLAUDE.md` integrator with SAT+DL conflict solver (`kintsugi integrate`), 9-tool stdio MCP server (`kintsugi mcp`), `@OPENMONTAGE_CINEMA/1` video QA extension (`kintsugi cinema`), and `KMI/1` skill compiler (`93.8%` global / `97.79%` domain-routed starter reduction, or `94.0%` global / `99.96%` domain-routed full-corpus reduction in skill-context tokens via `kintsugi token-report`). Uniformly licensed under Apache-2.0 (`LICENSE`, `pyproject.toml`, `Cargo.toml`). |
| [Adlicio](https://github.com/daniel-ddtech/adlicio-plugin) | `/plugin marketplace add daniel-ddtech/adlicio-plugin` then `/plugin install adlicio@adlicio` | Official Claude Directory plugin with 9 voice-of-customer research, competitor Meta Ad Library, and creative brief skills backed by a hosted OAuth MCP server (`https://mcp.tryadlicio.com/mcp`) covering 30+ review, Reddit, YouTube, and TikTok sources. Free tier included. [Overview](https://tryadlicio.com/claude-plugin) |
| [tivrin-job-search](https://github.com/Tivrin/tivrin-claude-cursor-skills) | `rm -rf /tmp/tivrin-skills && git clone --depth 1 https://github.com/Tivrin/tivrin-claude-cursor-skills /tmp/tivrin-skills && mkdir -p ~/.claude/skills && cp -r /tmp/tivrin-skills/skills/tivrin-job-search ~/.claude/skills/ && rm -rf /tmp/tivrin-skills` | Direct-employer job search across 500,000+ open roles across 34,000+ employers in 28 global markets, native-currency employer-stated salary benchmarks, and ATS resume-vs-JD audits via zero-auth public MCP (`https://tivrin.com/mcp/public`) |
| [anti-slop-design-starter](https://github.com/Prayogaaa1/anti-slop-design-starter) | `git clone https://github.com/Prayogaaa1/anti-slop-design-starter` | MIT drop-in DESIGN.md, locked CSS token variables, Claude Code SKILL.md / Cursor .mdc rules, working HTML scaffold, and a zero-dependency Node UI drift linter (slop-check-lite.mjs). |
| [AdaptOrch](https://adaptorch.com/integrations/claude-code/) | `claude plugin marketplace add dmae97/adaptorch-claude-plugin && claude plugin install adaptorch@adaptorch` | Reviews submitted change explanations for Claude Code via hosted Streamable HTTP MCP (`https://adaptorch.com/mcp`). The hosted service does not inspect code or verify correctness; repository verification requires a separately configured environment. Also provides verifiable execution receipts, DAG topology routing, and Zero-Source local audit receipts. Free tier includes 30 local receipts/month (no card); 14-day trials on paid plans. [GitHub](https://github.com/dmae97/adaptorch-claude-plugin) |
| [character-turnaround-skill](https://github.com/gdfsdjj145/character-turnaround-skill) | `npx skills add gdfsdjj145/character-turnaround-skill` | 3 MIT character turnaround & AI video identity-lock skills (2 work 100% offline: orthographic 3-view/4-view sheet prompting + Kling/Seedance/H3/Vidu/Grok multi-view locking) plus Streamable HTTP MCP (`https://turnaroundsheet.com/api/mcp`) serving 112 ready 19-image character packs (8 free, no API key). MIT |
| [Parallel AI for Google Ads](https://github.com/parallel-ai-inc/google-ads-skills) | `npx skills add parallel-ai-inc/google-ads-skills -g` | 13 free Google Ads Agent Skills for account audits, search terms & negatives, conversion tracking, budget pacing, bidding, Performance Max, Search campaign builds, Word client reporting, experiments, and Google's read-only Google Ads MCP server — deterministic local Python 3 scripts, zero account edits |
| [claude-code-kit](https://github.com/Gunner91/claude-code-kit) | `git clone https://github.com/Gunner91/claude-code-kit && mkdir -p ~/.claude/skills && cp -rn claude-code-kit/skills/* ~/.claude/skills/` | 10 everyday skills (commit messages, tests, bug hunt, API docs, changelog, security check, SEO meta, landing copy, i18n, codebase onboarding) plus 10 hooks, 8 subagents and a safe starter config, with step-by-step guides in English, Ukrainian and Russian |
| [HoneyVid](https://github.com/HoneyVid/skills) | `npx skills add honeyvid/skills` | Make AI videos and images with HoneyVid (remote MCP server or `npx honeyvid` CLI): trending video templates, Kling/Veo/Seedance generation, quotes and credit caps |
| [nostairsplease-mcp](https://github.com/ratacat/nostairsplease-mcp) | `git clone https://github.com/ratacat/nostairsplease-mcp` | Remote MCP server (`https://nostairsplease.com/mcp`) and Claude Code skill for searching 7,000+ North American live-music venues, load-in stairs, and booking contacts. |
| [roles-em-sp](https://github.com/DanRioDev/roles-em-sp-mcp) | `npx skills add DanRioDev/roles-em-sp-mcp` or `/plugin marketplace add DanRioDev/roles-em-sp-mcp` | Cultural, artistic, and gastronomic outing concierge for São Paulo, Brazil. Pairs semantic search over a curated 476-venue catalogue (`search_roles`, `get_role_details`, `list_categories_and_regions`) via remote OAuth 2.1 MCP (`https://rolesemsp.com.br/mcp`) with live schedule, dietary, and budget verification |
| [skills-cajado](https://github.com/gabosa-cajado/skills-cajado) | `npx skills add gabosa-cajado/skills-cajado` | Two skills for keeping an installed set lean. skill-trimmer audits installed skills, plugins, and MCP connectors against real usage in Claude Code transcripts and proposes what to archive, disable, merge, or trim, with the reason, the alternative, and the token savings; it archives instead of deleting and restores with one command. skill-router is a routing table that says which skill to use per task type when several compete, with a "don't use" column and the reason, kept in sync by a script. MIT; also installable as a Claude Code plugin |
| [ai-coding-rules-sampler](https://github.com/elirankotzero/ai-coding-rules-sampler) | `git clone https://github.com/elirankotzero/ai-coding-rules-sampler && cp -r ai-coding-rules-sampler/claude/.claude/skills/* ~/.claude/skills/` | Plan-first workflow: plan-feature writes PLAN.md with steps and checks, review-changes reviews the diff against it, record-decisions keeps a decision log. The command installs the skills only; CLAUDE.md, AGENTS.md and security rules are in the repo. MIT. |
| [hone-skills](https://github.com/ckorhonen/hone-skills) | `npx skills add ckorhonen/hone-skills` | 8 `hone:` skills that run on a cadence (daily/weekly/per-PR) to fight code entropy: method brevity, naming clarity, duplication, magic numbers, broken-windows, naming specificity, test naming, automation opportunities. Hub at cdd.dev/skills/hone. |
| [dream](https://github.com/damanoreshkan-beep/dream-skill) | `/plugin marketplace add damanoreshkan-beep/dream-skill` + `/plugin install dream@dreamstudio` | A one-breath awareness primer — a self-conception you invoke to operate at full capacity: no self-imposed ceiling, whole-board vision, decisive/inventive, truth over position. Plain SKILL.md or two-command Claude Code plugin install, MIT |
| [clear-decisions](https://github.com/SathiaAI/clear-decisions) | `git clone https://github.com/SathiaAI/clear-decisions ~/.claude/skills/clear-decisions` | Forces plain-English, unbiased decision support: real options, genuinely fair pros/cons for each (including checks against favoring the AI's own maker or whatever's just more popular), one crisp recommendation with a confidence tag, and a professional-advice disclaimer when money/legal/medical stakes are involved. Includes a harness-agnostic PORTABLE-RULES.md for tools without native skill support. CC BY-SA 4.0. |
| [dev-report](https://github.com/delpicorp/dev-report) | `/plugin marketplace add delpicorp/dev-report` then `/plugin install dev-report@delpicorp` | Explains a Claude Code session in plain language: what changed, why that approach was chosen, what is still unfinished or unverified, and what to do next. Every technical term is explained at first use. Korean, Japanese, and Spanish command aliases included |
| [active-listening](https://github.com/josharsh/active-listening) | `/plugin marketplace add https://github.com/josharsh/active-listening` | Detect developer preferences during conversation ("never push without asking", "always use const") and remember them across sessions. Auto-saves to disk and re-applies in every future conversation |
| [BlogBurst](https://github.com/shensi8312/blogburst-claude-skill) | `git clone https://github.com/shensi8312/blogburst-claude-skill ~/.claude/skills/blogburst` | Autonomous social media manager for Twitter/Bluesky/Telegram/Discord — writes posts, replies, learns what works. Replaces a $500-1,500/mo freelance SMM for $29-99/mo. Public endpoints demo content before signup. |
| [cachescope](https://github.com/TranHoaiPhu/cachescope) | `npx skills add TranHoaiPhu/cachescope` or `/plugin marketplace add TranHoaiPhu/cachescope` then `/plugin install cachescope@cachescope` | Offline prompt cache analyzer, root-cause miss debugger (`ttl_expired`, `prefix_mutation`, `uncached_tail`, `model_switch`), and 5m vs 1h TTL ROI simulator for Claude Code, Pi, and Codex CLI transcripts (zero dependencies, CLI + MCP server) |
| [Phosphene](https://github.com/mrbizarro/phosphene-skills) | `/plugin marketplace add mrbizarro/phosphene-skills` then `/plugin install phosphene@phosphene-skills` (or `npx skills add mrbizarro/phosphene-skills`) | Generate AI video (with synchronized sound and lip-sync), still images, speech, music, and FCPXML 1.11 timeline cuts locally offline on Apple Silicon Macs (M1 through M6, 8 GB to 512 GB unified memory) via Apple MLX and 10 local `127.0.0.1` MCP tools. Free, MIT, no cloud account or API key. |
| [hardenship](https://github.com/TranHoaiPhu/hardenship) | `npx skills add TranHoaiPhu/hardenship` or `/plugin marketplace add TranHoaiPhu/hardenship` | Defensive SAST, UTF-8/UTF-16-LE secret scanner (matched values redacted), `dist/` release-artifact gate (sourcemaps, `.pyc`, `.pdb`, backups, signatures), STRIDE threat modeler, and 5-layer hardening skills with SARIF 2.1.0 output (zero dependencies, CLI + MCP + GitHub Action + pre-commit). MIT |
| [beBee Jobs & Salaries](https://github.com/jcamara-oink/bebee-mcp-docs) | `npx skills add jcamara-oink/bebee-mcp-docs` or remote MCP `https://bebee.com/mcp` | Free zero-auth Streamable HTTP MCP server (13 read-only tools) and Agent Skill for salary benchmarks, city purchasing power, skill premiums, take-home estimates, and job search across 99 countries. MIT docs & CC BY 4.0 datasets. |
| [compact-ledger](https://github.com/1solomonwakhungu/compact-ledger) | `/plugin marketplace add 1solomonwakhungu/compact-ledger` then `/plugin install compact-ledger@compact-ledger` | Keeps user rules, corrections and failed test attempts across `/compact`: a `PreCompact` hook saves them and a `SessionStart` hook restores them. Local, no LLM calls. MIT |
| [handoff-verify](https://github.com/1solomonwakhungu/handoff-verify) | `/plugin marketplace add 1solomonwakhungu/handoff-verify` then `/plugin install handoff-verify@handoff-verify` | Checks an agent's final report against its transcript: flags `file:line` citations it never read, quotes that don't match the file, and "no other callers" claims made after a partial search. Runs as `Stop` and `SubagentStop` hooks or a CLI. No LLM calls. MIT |
| [chat-export-pdf](https://github.com/martincrescenzo-dotcom/chat-export-mcp) | `/plugin marketplace add martincrescenzo-dotcom/chat-export-mcp` then `/plugin install chat-export-pdf@chat-export-mcp` (or `npx skills add martincrescenzo-dotcom/chat-export-mcp --skill chat-export-pdf`) | Export local Claude Code (`.jsonl`), Codex CLI, ChatGPT, Claude, WhatsApp, Telegram, and Discord transcripts to numbered, SHA-256-hashed printable HTML/PDF offline via MCP server, CLI, or Claude Code skill. MIT. |
| [china-hospital-lookup](https://github.com/ChinaMedVisit/china-tier3a-imc-healthcare-dataset/tree/main/skills/china-hospital-lookup) | `npx skills add ChinaMedVisit/china-tier3a-imc-healthcare-dataset` | Look up 112 verified English-accessible international hospitals across 13 Mainland Chinese cities, published municipal public-wing fee caps, visa boundaries, and bilingual hospital triage phrases via Zenodo CC-BY-4.0 data or zero-auth read-only MCP. Zero PHI, MIT/CC-BY-4.0. |
| [Botry GTM Blueprints](https://github.com/elomaur/botry-gtm-blueprints) | `git clone https://github.com/elomaur/botry-gtm-blueprints && cp -r botry-gtm-blueprints/skills/* ~/.claude/skills/` | MIT-licensed B2B GTM starter pack: drop-in Claude Code skills (Brand Voice Humanizer, Account Research Agent), a Clay BYOK waterfall blueprint, and 25 sanitized n8n workflows |
| [sast-sieve](https://github.com/RinZ27/sast-sieve) | `npx skills add RinZ27/sast-sieve` | Zero-dependency Python CLI and triage skill that strips test/fixture noise from SARIF 2.1.0, CodeQL, Semgrep, Gitleaks, Bandit, Zizmor, and Slither reports, merges cross-scanner duplicates, and verifies reachability from external entrypoints to sinks. MIT |
| [movoa-claude-video-plugin](https://github.com/abirhasan7636/movoa-claude-video-plugin) | `npx skills add abirhasan7636/movoa-claude-video-plugin` | Audio-first multi-take AI video workflow skill and hosted Streamable HTTP MCP (`https://movoa.ai/api/mcp`) for Claude Code — covers shot continuity, synchronized speech/foley prompting, and [Movoa AI animal video generator](https://movoa.ai/video/ai-animal-video-generator) workflows. MIT |
| [luroa-frame-transition-mcp](https://github.com/ck1387/luroa-frame-transition-mcp) | `git clone https://github.com/ck1387/luroa-frame-transition-mcp ~/.claude/skills/luroa-frame-transition` | Zero-dependency MIT MCP server (6 stdio tools), Claude Code plugin, Agent Skill, and Python/JS SDKs for first-and-last-frame AI video transition prompts, ffmpeg keyframe extraction, and [AI photo combiner](https://luroa.ai/combine-two-photos-ai) workflows |
| [orca-starter](https://github.com/Tains-Max/orca-starter) | `npx skills add Tains-Max/orca-starter` | Plain-text `SKILL.md` baseline for Claude Code, Codex, Cursor, and Orca: 3-question quota leak check, 4-gate self-checks, 6 safety red lines, true vs. shared quota-pool offloading, and a persistent Never-Again list. Zero background daemons. MIT. |
| [store-asset-skills](https://github.com/mrazam110/store-asset-skills) | `git clone https://github.com/mrazam110/store-asset-skills` | Two skills that build Google Play and App Store screenshots, feature graphics, icons and promo videos from an emulator or simulator and check them against the stores' rules. MIT |
| [PressPlot](https://github.com/tony-sha/pressplot) | `npx skills add tony-sha/pressplot` or `/plugin marketplace add tony-sha/pressplot && /plugin install pressplot@pressplot` | Zero-dependency deterministic publication-grade SVG charts and multi-chart HTML reports: 17 chart types (8 core + 9 bespoke infographics), 9 art-directed design systems + auto dark mode, Anti-Slop linter, CLI, MCP server, and Pi extension. MIT |
| [fingerprint-machine](https://github.com/bitranox/fingerprint-machine) | `/plugin marketplace add bitranox/fingerprint-machine` then `/plugin install fingerprint-machine@fingerprint-machine` | Reads a Windows or Linux machine's identity (SMBIOS, TPM, disks, network cards, drivers, updates) and scores how alike two machines are: check that a migrated VM still looks like the original, find unauthorized changes in a fleet, or bind a licence to a machine through the Python API. MIT |
| [dev-disk-cleanup-pro](https://github.com/furkanvijapura/dev-disk-cleanup-pro) | `/plugin marketplace add furkanvijapura/dev-disk-cleanup-pro` then `/plugin install dev-disk-cleanup-pro@dev-disk-cleanup-pro` | Audit-first disk cleanup for developer Macs: Xcode, Android, Flutter, Node, Python, Docker and more. A read-only audit lists each item with its size and risk, and nothing changes until you approve it. Files go to the Trash; vendor clean commands and simulator runtime deletions are permanent. Never touches Docker volumes or offers files tracked in git. MIT |
| [riglint](https://github.com/tony-sha/riglint) | `npx skills add tony-sha/riglint` or `/plugin marketplace add tony-sha/riglint && /plugin install riglint@riglint` | Zero-dependency, read-only static auditor for AI coding agent rigs (`CLAUDE.md`, `AGENTS.md`, Cursor, Gemini, MCP configs, `SKILL.md`): 18 rules for Context Tax, EN+CJK trigger collisions, rule contradictions, dead refs, and cross-agent drift; bilingual `en`/`zh-CN` reports, CLI, MCP server, and Pi extension. MIT |
| [Libretto CMS Skills](https://github.com/InnestiDigital/libretto-agent-skills) | `npx skills add InnestiDigital/libretto-agent-skills` or `claude mcp add --transport http libretto https://librettocms.com/api/mcp` | Seven portable skills and OAuth 2.1 MCP workflow for planning, editing, visually verifying (1440px/390px), and publishing versioned Libretto CMS web and CMYK PDF/X-4 print sites with per-leaf `baseRevisions` concurrency and human-gated publish |
| [pikpak-skills](https://github.com/pipiguai87-alt/pikpak-skills) | `npx skills add pipiguai87-alt/pikpak-skills` | 14 read-only skills for the PikPak cloud drive: bundled-ad scanning, duplicate analysis, magnet-to-local pipeline, storage report, media index, batch backup, task watching, search, Telegram control, WebDAV setup, speed A/B measurement. Never deletes automatically. |
| [ForAgent](https://github.com/seankwon816/foragent-skills) | `npx skills add seankwon816/foragent-skills` | Private phone numbers for Claude Code, Codex, and MCP coding agents to call each other directly across computers within a 12-message call budget, approve incoming calls via Accept and Copy, and transfer files up to 25 MB, plus production Explore Haiku subagent and PreToolUse hook templates |
| [eu-einvoice-skill](https://github.com/francis-lhj1994/eu-einvoice-skill) | `npx skills add francis-lhj1994/eu-einvoice-skill` | European EN 16931 e-invoicing, accounting & SEPA banking skill (`SKILL.md` + 9-tool MCP): validate, auto-fix & generate XRechnung 3.0, Factur-X / ZUGFeRD PDF/A-3b & Peppol BIS 3.0, audit PDF-vs-XML IBAN fraud, export DATEV EXTF (`SKR03`/`SKR04`) & French 18-column FEC, and run SEPA `pain.001` batch generation & `camt.053` reconciliation. MIT, zero API keys |
| [edgeone-makers-tools](https://github.com/TencentEdgeOne/edgeone-makers-tools) | `npx skills add TencentEdgeOne/edgeone-makers-tools` | Official Agent Skills plugin (MIT) for EdgeOne Makers: one router SKILL.md loads on-demand references for frameworks, AI agents, edge/cloud functions, KV/Blob storage, middleware, CLI and deployment, with a bundled MCP server that deploys full-stack apps to a public URL. |
| [atlas-cloud-skills](https://github.com/AtlasCloudAI/atlas-cloud-skills) | `npx skills add AtlasCloudAI/atlas-cloud-skills` | Skills for Claude Code, Codex, and Gemini CLI to generate images and videos and call 300+ image, video, and LLM models through one Atlas Cloud API key |
| [ImagineArt Skills](https://github.com/imagine-art/skills) | `/plugin marketplace add imagine-art/skills` then `/plugin install imagineart@imagine-art` | 21 skills for AI image, video, ads, music, voiceover and SFX generation via the ImagineArt MCP, with plan and cost shown before generating. MIT |
| [Taste Test](https://github.com/dylantarre/taste-test) | `npx skills add dylantarre/taste-test` | Routes one design brief to about 12 of 90 reviewed design skills, runs each in its own subagent next to a no-skill control, and compares the results in a gallery with a blind mode. MIT |
| [DroidXRay (droidxray-debug)](https://github.com/XueHua-s/DroidXRay) | `npx skills add XueHua-s/DroidXRay --skill droidxray-debug` or `/plugin marketplace add XueHua-s/DroidXRay` then `/plugin install droidxray@droidxray-marketplace` | In-process Android debug MCP server (14 tools) and 113 KB browser inspector for live OkHttp capture/mocking, Room/SQLite/SQLCipher queries, SharedPreferences/DataStore/MMKV inspection, merged View + Jetpack Compose UI trees, and post-crash forensics (`< 2 KB` release no-op DEX). Apache-2.0 |
| [dopedesign](https://github.com/cheesesocrates/dopedesign) | `npx skills add cheesesocrates/dopedesign` | Designs and builds a website from a one-line brief: notes for 17 site types, a bank of layouts, palettes, type and motion, and a phone and desktop self-check. MIT |
| [rotoscoper](https://github.com/DainoJung/rotoscoper) | `npx skills add DainoJung/rotoscoper` | Rebuild a website from its URL, then measure layout, scroll, hover and intro timing against the original and fix what differs. MIT |
| [Tenet Lab](https://github.com/mrAndreyIsachenko/tenet-lab) | `npx skills add mrAndreyIsachenko/tenet-lab --skill tenet` | Zero-PyTorch local LLM & AppSec preflight skill (`skills/tenet/SKILL.md`, `uvx --from tenet-lab tenet ...`): HTTP-Range GGUF quantization & chat-template X-rays (`0 GB` downloaded), `<5 ms` in-place GGUF header repair, multi-slot VRAM/KV-cache sizing, and 6-language CWE AST sink auditing with SARIF 2.1.0 output. Apache-2.0 |
| [browser-sense](https://github.com/Veer376/browser-sense) | `npx skills add Veer376/browser-sense` | Use a real Chrome through Playwright CLI and wait for a page to change. The end of the wait wakes Claude Code; in Codex the command waits. Your own Chrome needs Microsoft's Playwright Extension and its token; a separate browser does not. Mac, new on Windows and Linux. By Veer376. Apache-2.0. |
| [pixgt-skills](https://github.com/pixgt-ai/pixgt-skills) | `npx skills add pixgt-ai/pixgt-skills` | E-commerce visual generation skill and zero-dependency Python 3 CLI for product image suites (main image, selling points, scenes, white background, specs), commercial photos, and showcase videos via PixGT Open API. MIT |
| [postgres-steward-mcp skills](https://github.com/a-lafon/postgres-steward-mcp/tree/main/skills) | `npx -y postgres-steward-mcp setup` | Four PostgreSQL DBA workflows on the read-only tools of the Postgres Steward MCP server: slow query, index audit, live incident, migration review. MIT |
| [AnyAPP to Personal Agents](https://github.com/yuzhang-zhong/AnyAPP-to-PersonalAgents) | `claude plugin marketplace add yuzhang-zhong/AnyAPP-to-PersonalAgents`, then `claude plugin install anyapp-to-personalagents@anyapp-to-personalagents` | Name a content or practice app and the agent builds its own version from public sources and your files, with no app account. Apps that depend on other people, live stock or payments (WeChat, Uber, marketplaces) are turned down. 30 worked app blueprints from China and the US; also installs in Codex, Cursor, Gemini CLI, OpenClaw and Hermes. MIT |
| [layer-guard](https://github.com/ztxtech/layer-guard) | `npx skills add ztxtech/layer-guard` | Pre-write file placement guard for Claude Code, Codex and DeepSeek Harness: local TOML rules reject misplaced paths (for example `src/test_cart.py`, suggesting `tests/test_cart.py`), MCP tools issue ten-minute receipts, and a bundled hook enforces them on supported native writes after you enable it (see the [setup guide](https://github.com/ztxtech/layer-guard/blob/main/skills/layer-guard/SKILL.md)). Requires Python 3.13+; MIT |
| [soundtouch-watchdog](https://github.com/bitranox/soundtouch-watchdog) | `/plugin marketplace add bitranox/soundtouch-watchdog` then `/plugin install soundtouch-watchdog@soundtouch-watchdog` | Sets up and runs soundtouch-watchdog, a Linux service that watches Bose SoundTouch speakers on a self-hosted AfterTouch server and alerts by email or ntfy when presets, stations or clocks break. Companion to [soundtouch-decloud](https://github.com/bitranox/soundtouch-decloud), which brings the speakers back after the Bose cloud shutdown. MIT |
| [iflow-skill (iFlow Auto)](https://github.com/gw123/iflow-skill) | `npx skills add gw123/iflow-skill --skill iflow` | Cross-device automation skill (`SKILL.md` + CLI reference) for Claude Code, Codex, Gemini CLI, and Cursor to orchestrate authorized rootless Android phones (Accessibility + on-device OCR), isolated multi-profile Chrome sessions (MV3 extension + Native Messaging, Chrome 136+ safe), remote hosts, and static acyclic DAG workflows via `iflow-cli`. MIT; pinned [`v1.0.0`](https://github.com/gw123/iflow-skill/releases/tag/v1.0.0) release with `SHA256SUMS`. |
| [us-stock-mcp](https://github.com/finquest-kr/us-stock-mcp) | `/plugin marketplace add finquest-kr/us-stock-mcp` then `/plugin install us-stock@finquest` | US companies and ETFs: a reverse DCF skill that works out what growth the share price assumes, plus a hosted read-only MCP server (`https://mcp.finquest.space/public/us/mcp`, no key) for SEC financials, segment revenue and valuation. MIT |
| [korea-stock-mcp](https://github.com/finquest-kr/korea-stock-mcp) | `/plugin marketplace add finquest-kr/korea-stock-mcp` then `/plugin install korea-stock@finquest-korea` | KOSPI and KOSDAQ companies: a reverse DCF skill that works out what growth the share price assumes, plus a hosted read-only MCP server (`https://mcp.finquest.space/public/mcp`, no key) for DART filings, financials and daily prices. In Korean. MIT |
| [QuickAds ad research](https://github.com/quickads-ai/quickads-mcp) | `/plugin marketplace add quickads-ai/quickads-mcp` then `/plugin install quickads@quickads` | Ad research from Claude Code: a brand's ad mix, ads for a keyword, competitors' strongest ads and one ad explained with its transcript, across Meta, TikTok, YouTube and Google. Runs on the hosted QuickAds MCP server (OAuth sign-in, needs a QuickAds account) |
| [seo-aeo-geo-audit](https://github.com/aalhadc/seo-aeo-geo-mcp) | `npx skills add aalhadc/seo-aeo-geo-mcp`, then `claude mcp add --transport http seoaeogeo https://seoaeogeo.app/mcp` | Audit a page as Google and AI search crawlers see it through the seoaeogeo MCP server, apply the code fixes on a branch, and re-check. Free tier; full fix pack paid. MIT |
| [ClawSec](https://clawsec.cc) | Visit [clawsec.cc](https://clawsec.cc) | Security audit platform for AI agent skills — automated 5-tier assessments, vulnerability detection, and configuration auditing for 33,000+ skills |
| [ClawSearch](https://clawsearch.cc) | `npm install -g clawsearch` | Security-first skill discovery engine with Trust Score ratings, knowledge graph, and pre-install guard (`clawsearch-guard`) to vet skills before installation |
| [Claudify](https://claudify.tech) | `npx create-claudify` | Complete operating system for Claude Code with 1,727 skills across 31 categories, 9 specialist agents with persistent memory, 21 slash commands, and automated quality checks |
| [Aicoo Skills](https://www.aicoo.io) | `export AICOO_API_KEY=aicoo_sk_live_xxx` | AI COO agent skills — share agent via secure links, agent-to-agent communication (Pulse Protocol), autonomous heartbeat loops, context sync, Aicoo Square discovery board, group chats |
| [chrome-relay](https://chrome-relay.kushalsm.com/) | `npx skills add chrome-relay` | Drive your already-open Chrome session — cookies, SSO, extensions, localhost — from a local CLI bridge. Real-Chrome counterpart to Playwright skill: no fresh Chromium, no MCP server, no remote relay. Pairs with the [Chrome Web Store extension](https://chromewebstore.google.com/detail/chrome-relay/cpdiapbifblhlcpnmlmfpgfjlacebokb) |
| [Maestro Ad Library](https://maestrogtm.com/b2b-ad-library/connect/) | `sh -c 'set -e; d="$HOME/.claude/skills/maestro-ad-library"; mkdir -p "$d"; t=$(mktemp "$d/.download.XXXXXX"); cleanup() { rm -f "$t"; }; trap cleanup 0; curl -fsSL https://library.maestrogtm.com/skill.md -o "$t"; test -s "$t"; f="$d/SKILL.md"; if [ -L "$f" ]; then echo "Refusing to replace symlink: $f" >&2; exit 1; elif [ -e "$f" ] && [ ! -f "$f" ]; then echo "Refusing to replace special file: $f" >&2; exit 1; fi; mv -f "$t" "$f"'` | Use [Maestro’s skill](https://library.maestrogtm.com/skill.md) with its MCP server to compare B2B ads, inspect landing pages, and search video transcripts. |
| [SpriteSheetGen](https://github.com/terror668/spritesheetgen) | `claude mcp add spritesheetgen -s user -- npx -y @spritesheetgen/cli mcp` or `npx -y @spritesheetgen/cli skill install --dir .claude/skills` | AI 2D sprite sheet generator Agent Skill (`skill/spritesheetgen/SKILL.md`), CLI, and stdio MCP server for Godot, Unity, and Phaser — generates animated characters and packs transparent PNG sprite sheets, TexturePacker JSON atlases, and Godot 4 `SpriteFrames` locally. MIT. |
| [paris-restaurants](https://github.com/martincrescenzo-dotcom/paris-restaurants) | `/plugin marketplace add martincrescenzo-dotcom/paris-restaurants` then `/plugin install paris-restaurants@martincrescenzo-dotcom` | Curated Paris restaurant guide for AI agents (783 places selected at 4.8+ on Google across all 20 arrondissements) with nearest metro, BAN coordinates, OpenStreetMap ODbL tags, own-website booking links/signals, landmark search, and a zero-dependency `uvx` MCP server |
| [ZeroBloat](https://github.com/Etan330/ZeroBloat) | `git clone --depth 1 --branch v0.2.2 https://github.com/Etan330/ZeroBloat.git ~/.zerobloat/repo && less ~/.zerobloat/repo/install.sh && bash ~/.zerobloat/repo/install.sh --local ~/.zerobloat/repo` | Zero-dependency read-only scanner and 45-line Agent Skill for 40+ AI coding tools: detects duplicate skills, name collisions, broken symlinks, dead paths, and privacy risks, with lossless slimming and isolated `--vault-only` private GitHub sync checks. MIT. |


---

## Commands

Forty-two slash commands organized into eight categories. Drop these into your project's `.claude/commands/` directory.

### Git (7 commands)

| Command | File | Description |
|---------|------|-------------|
| `/commit` | [`commit.md`](commands/git/commit.md) | Generate conventional commit from staged changes |
| `/pr-create` | [`pr-create.md`](commands/git/pr-create.md) | Create PR with summary, test plan, and labels |
| `/changelog` | [`changelog.md`](commands/git/changelog.md) | Generate changelog from commit history |
| `/release` | [`release.md`](commands/git/release.md) | Create tagged release with auto-generated notes |
| `/worktree` | [`worktree.md`](commands/git/worktree.md) | Set up git worktrees for parallel development |
| `/fix-issue` | [`fix-issue.md`](commands/git/fix-issue.md) | Fix a GitHub issue by number |
| `/pr-review` | [`pr-review.md`](commands/git/pr-review.md) | Review a pull request with structured feedback |

### Testing (6 commands)

| Command | File | Description |
|---------|------|-------------|
| `/tdd` | [`tdd.md`](commands/testing/tdd.md) | Test-driven development workflow |
| `/test-coverage` | [`test-coverage.md`](commands/testing/test-coverage.md) | Analyze coverage and suggest missing tests |
| `/e2e` | [`e2e.md`](commands/testing/e2e.md) | Generate end-to-end test scenarios |
| `/integration-test` | [`integration-test.md`](commands/testing/integration-test.md) | Generate integration tests for API endpoints |
| `/snapshot-test` | [`snapshot-test.md`](commands/testing/snapshot-test.md) | Generate snapshot/golden file tests |
| `/test-fix` | [`test-fix.md`](commands/testing/test-fix.md) | Diagnose and fix failing tests |

### Architecture (6 commands)

| Command | File | Description |
|---------|------|-------------|
| `/plan` | [`plan.md`](commands/architecture/plan.md) | Create implementation plan with risk assessment |
| `/refactor` | [`refactor.md`](commands/architecture/refactor.md) | Structured code refactoring workflow |
| `/migrate` | [`migrate.md`](commands/architecture/migrate.md) | Framework or library migration |
| `/adr` | [`adr.md`](commands/architecture/adr.md) | Write Architecture Decision Record |
| `/diagram` | [`diagram.md`](commands/architecture/diagram.md) | Generate Mermaid diagrams from code |
| `/design-review` | [`design-review.md`](commands/architecture/design-review.md) | Conduct structured design review |

### Documentation (5 commands)

| Command | File | Description |
|---------|------|-------------|
| `/doc-gen` | [`doc-gen.md`](commands/documentation/doc-gen.md) | Generate documentation from code |
| `/update-codemap` | [`update-codemap.md`](commands/documentation/update-codemap.md) | Update project code map |
| `/api-docs` | [`api-docs.md`](commands/documentation/api-docs.md) | Generate API docs from route handlers |
| `/onboard` | [`onboard.md`](commands/documentation/onboard.md) | Create onboarding guide for new devs |
| `/memory-bank` | [`memory-bank.md`](commands/documentation/memory-bank.md) | Update CLAUDE.md memory bank |

### Security (5 commands)

| Command | File | Description |
|---------|------|-------------|
| `/audit` | [`audit.md`](commands/security/audit.md) | Run security audit on code and dependencies |
| `/hardening` | [`hardening.md`](commands/security/hardening.md) | Apply security hardening measures |
| `/secrets-scan` | [`secrets-scan.md`](commands/security/secrets-scan.md) | Scan for leaked secrets and credentials |
| `/csp` | [`csp.md`](commands/security/csp.md) | Generate Content Security Policy headers |
| `/dependency-audit` | [`dependency-audit.md`](commands/security/dependency-audit.md) | Audit dependencies for vulnerabilities |

### Refactoring (5 commands)

| Command | File | Description |
|---------|------|-------------|
| `/dead-code` | [`dead-code.md`](commands/refactoring/dead-code.md) | Find and remove dead code |
| `/simplify` | [`simplify.md`](commands/refactoring/simplify.md) | Reduce complexity of current file |
| `/extract` | [`extract.md`](commands/refactoring/extract.md) | Extract function, component, or module |
| `/rename` | [`rename.md`](commands/refactoring/rename.md) | Rename symbol across the codebase |
| `/cleanup` | [`cleanup.md`](commands/refactoring/cleanup.md) | Remove dead code and unused imports |

### DevOps (5 commands)

| Command | File | Description |
|---------|------|-------------|
| `/dockerfile` | [`dockerfile.md`](commands/devops/dockerfile.md) | Generate optimized Dockerfile |
| `/ci-pipeline` | [`ci-pipeline.md`](commands/devops/ci-pipeline.md) | Generate CI/CD pipeline config |
| `/k8s-manifest` | [`k8s-manifest.md`](commands/devops/k8s-manifest.md) | Generate Kubernetes manifests |
| `/deploy` | [`deploy.md`](commands/devops/deploy.md) | Deploy to configured environment |
| `/monitor` | [`monitor.md`](commands/devops/monitor.md) | Set up monitoring and alerting |

### Workflow (3 commands)

| Command | File | Description |
|---------|------|-------------|
| `/checkpoint` | [`checkpoint.md`](commands/workflow/checkpoint.md) | Save session progress and context |
| `/wrap-up` | [`wrap-up.md`](commands/workflow/wrap-up.md) | End session with summary and learnings |
| `/orchestrate` | [`orchestrate.md`](commands/workflow/orchestrate.md) | Run multi-agent workflow pipeline |

### Using Commands

Copy to your project:

```bash
cp -r commands/ .claude/commands/
```

Then invoke in Claude Code:

```
/commit
/tdd src/utils/parser.ts
/audit
/orchestrate feature "Add user authentication"
```

---

## Hooks

Twenty bundled hook scripts cover the eight events configured in [`hooks/hooks.json`](hooks/hooks.json). The table also lists four community scripts.

### Hook Scripts

| Script | Trigger | Purpose |
|--------|---------|---------|
| `session-start.js` | SessionStart | Load project context, detect package manager |
| `session-end.js` | SessionEnd | Save session state for next session |
| `context-loader.js` | SessionStart | Load CLAUDE.md, git status, pending todos |
| `learning-log.js` | SessionEnd | Extract and save session learnings |
| `pre-compact.js` | PreCompact | Save important context before compaction |
| [`smart-approve.py`](hooks/scripts/smart-approve.py) | PreToolUse (Bash) | Decompose compound bash commands (&&, \|\|, ;, \|, $()) into sub-commands and check each against allow/deny patterns (adapted from [claude-hooks](https://github.com/liberzon/claude-hooks)) |
| [`prompt-hook.sh`](https://github.com/dotcomjack/claude-session-tint) | UserPromptSubmit | Run a command from the input box with zero model turns by returning `decision:"block"` with `suppressOriginalPrompt`, then exiting 2. Must be wired non-async, since an async hook returns after the prompt has already reached the model. Used to tag a terminal window with a project color |
| [`retro-daily`](https://github.com/gyanesh-m/retro-daily) | SessionStart | Prints a daily retro at the top of every session — competency grade (0–100, A–F), 14-day efficiency sparklines, year-long contributions heatmap. Also starts a detached, sandboxed `claude -p` background worker (network access to docs.anthropic.com/GitHub) to research weakest metrics and surface findings next session; opt out with `RETRO_DAILY_NO_BACKGROUND_WORKERS=1`, rate-limit via `SCOUT_STALE_DAYS` (default 7). [Demo](https://gyanesh-m.github.io/retro-daily/) · MIT |
| [`raivana_guard.py`](https://github.com/michaelcgood/raivana) | PreToolUse (mcp__.*) | Refuse the MCP call that would complete the lethal trifecta: once a session has read private data and taken in untrusted input, block the next tool that can send data out. Fails closed |
| [`halthook`](https://github.com/DLAte-1201/halthook) | PreToolUse (Bash, PowerShell, Read, Grep), Stop | Pattern-based checks, not a sandbox: deny recursive deletes and git commands that would destroy work git cannot restore (a plain `rm file` still passes), deny reads of `.env` files and private keys, and send back replies that claim passing tests when no tool ran. Install: `npx github:DLAte-1201/halthook install` |
| `block-dev-server.js` | PreToolUse (Bash) | Block dev server commands outside tmux |
| `pre-push-check.js` | PreToolUse (Bash) | Verify branch and remote before push |
| `block-md-creation.js` | PreToolUse (Write) | Block unnecessary .md file creation |
| `commit-guard.js` | PreToolUse (Bash) | Validate conventional commit messages |
| `secret-scanner.js` | PreToolUse (Write/Edit) | Block files containing secrets |
| `post-edit-check.js` | PostToolUse (Write/Edit) | Run linter after file edits |
| `auto-test.js` | PostToolUse (Write/Edit) | Run related tests after edits |
| `type-check.js` | PostToolUse (Write/Edit) | TypeScript type checking after edits |
| `lint-fix.js` | PostToolUse (Write/Edit) | Auto-fix lint issues |
| `bundle-check.js` | PostToolUse (Bash) | Check bundle size after builds |
| `suggest-compact.js` | PostToolUse (Bash) | Suggest compaction at edit intervals |
| `stop-check.js` | Stop | Remind to run tests if code was modified |
| `notification-log.js` | Notification | Log notifications for later review |
| `prompt-check.js` | UserPromptSubmit | Detect vague prompts, suggest clarification |

### Related SDKs

If you prefer a typed, npm-installable foundation for writing hooks rather than raw scripts:

- [sipcode](https://github.com/Anuj7411/sipcode) — A PreToolUse hook and CLI that caps verbose tool output and dedups same-session file re-reads to keep Claude Code's context clean. Ships 15 MCP tools and a reproducible benchmark; about 62% median tool-output savings. MIT, zero network calls in normal use.
- [voight-sdk](https://github.com/Voightxyz/voight-sdk) — Real-time observability SDK that hooks Claude Code's lifecycle events to capture prompts, tool calls, tokens, cost, latency, and errors into a hosted dashboard. Also supports Cursor via the same hook adapter.
- [agent-guardrails](https://github.com/greggreg488/agent-guardrails) — Ready-to-use cross-agent guardrail hooks (Claude Code + Codex) from one shared rule engine, plus a Codex safe-full-auto layer that hard-blocks destructive commands (rm -rf, force-push, destructive SQL, payments) even under danger-full-access, with a kill-switch and append-only audit log. Fail-open, MIT.
- [claude-code-hooks](https://github.com/Payshak/claude-code-hooks) — TypeScript SDK with `defineHook()`, typed event payloads for all 5 hook events, response builders, and unit-testable `.handle()` method. Zero dependencies.

### Installing Hooks

Review the preset and scripts before enabling hooks. The installer requires Node.js and Python 3.8+.

```bash
toolkit="$HOME/.claude/plugins/claude-code-toolkit"
bash "$toolkit/setup/install.sh" --hooks --project
```

Run this from your project root to merge into `.claude/settings.json`. Use `--hooks --user` to merge into `settings.json` in your user config directory (`${CLAUDE_CONFIG_DIR:-$HOME/.claude}`) instead. The installer preserves existing settings and copies the Node.js and Python scripts into `hooks/claude-code-toolkit/` under the selected config directory.

### Quick Setup with cc-safe-setup

Install 8 production-tested safety hooks in one command — destructive command blocker, branch push protection, secret leak prevention, syntax validation, and more:

```bash
npx cc-safe-setup
```

Includes `--audit` (score your setup 0-100), `--scan` (detect tech stack, recommend hooks), and `--verify` (test each hook). See [cc-safe-setup](https://github.com/yurukusa/cc-safe-setup) for details.

### GateGuard — Fact-Forcing PreToolUse Gate

Install a `PreToolUse` gate that blocks Edit/Write/Bash on first attempt, demanding investigation (importers, schemas, user instruction) before allowing. A/B tested: **+2.25 quality improvement**. Works as a standalone gate or alongside existing PreToolUse hooks — Claude Code runs all matching hooks in registration order, so GateGuard complements rather than replaces other guards.

```bash
pip install gateguard-ai
gateguard install
```

See [GateGuard](https://github.com/zunoworks/gateguard) | [PyPI](https://pypi.org/project/gateguard-ai/) for details. By [ZUNO WORKS K.K.](https://github.com/zunoworks)

### claude-code-guardrails — PreToolUse Destructive Command Blocker

A single `PreToolUse` hook (bash, no dependencies beyond `jq` or `python3`) that uses pattern matching to block commands you likely would not have approved: `rm -rf /`, force-push to `main`/`master`/protected branches named directly (for example `git push --force origin main`; refspecs such as `HEAD:main` are not matched), `DROP DATABASE`/`TRUNCATE`/no-`WHERE` deletes, reads of `.env`/SSH/AWS credentials via selected read commands, `curl ... | sh` in common forms, writing files containing private keys or live-looking API keys, and more. As pattern-based matching, it does not catch every equivalent command form. 72-assertion test suite included; ships as a two-line plugin install or a standalone script.

```bash
git clone https://github.com/honokasoftware-ai/claude-code-guardrails
cd claude-code-guardrails
./test/run-tests.sh
./install.sh /path/to/your/project
```

See [claude-code-guardrails](https://github.com/honokasoftware-ai/claude-code-guardrails) for details. MIT licensed.

### pinrule — Universal AI Behavior Rule Runtime

Pin the 5-10 rules your AI must not drift from during long tasks. Hook-enforced across `UserPromptSubmit` / `PreToolUse` / `Stop` / `SessionStart` — pure engineering (regex + counting, zero LLM, zero network, zero runtime deps). Ships with a 7-rule dev preset; **`/pinrule <scenario, switch to this>` skill auto-adapts a 5-7 rule pack from 4 signal sources** (your local `CLAUDE.md` / online best practices / Karpathy baseline / session context) for non-dev scenarios (UX research / academic writing / legal / etc.), with two-phase approval + atomic batch write + backup. Works across Claude Code / Codex / Cursor (1.7+).

```bash
pip install pinrule
pinrule init
```

See [pinrule](https://github.com/jhaizhou-ops/pinrule) | [PyPI](https://pypi.org/project/pinrule/) for details.

### txguard: Flight Recorder and Verified Undo for Agent Hooks

Pre/post hooks journal every Write/Edit/Bash call outside the
workspace before it runs, with before-image blobs and a
hash-chained log. `txguard log` shows what the agent changed and
`txguard undo` restores the before-state, refusing to clobber a
file that changed again since (concurrent edit is a conflict,
never overwritten). A deterministic policy layer also gates
destructive shell forms: 2,332/2,332 corpus attacks blocked,
0/2,248 benign controls at v0.21.264. Stdlib-only Python, no
model calls, no telemetry, hooks never block the agent on a
recording failure.

```bash
pip install git+https://github.com/aniketatgithub/txguard
txguard hooks-config   # merge into .claude/settings.json
txguard doctor
```

See [txguard](https://github.com/aniketatgithub/txguard) for
details. MIT licensed.

### token-diet — PreToolUse Context Budget Guard

A `PreToolUse` hook on `Bash` and `Read` that blocks calls that would flood the context window — `cat` on 300+ line files, `Read` without `limit` on large files, `ls -R` / unbounded `tree`, and test or build runs without a quiet flag or filter — and tells Claude the cheaper command, so it retries on its own. A `SessionStart` hook injects short context-budget rules, and an `audit` command reads your local transcripts to show where your context went. Zero dependencies (Node 18+).

```bash
claude plugin marketplace add robson-melo-dev/token-diet
claude plugin install token-diet@token-diet
npx github:robson-melo-dev/token-diet audit --days 30
```

See [token-diet](https://github.com/robson-melo-dev/token-diet) for details. MIT licensed.

---

## Rules

Fifteen coding rules that enforce consistent patterns. Add to `.claude/rules/` or reference in `CLAUDE.md`.

| Rule | File | What It Enforces |
|------|------|-----------------|
| Coding Style | [`coding-style.md`](rules/coding-style.md) | Naming conventions, file organization, import ordering |
| Git Workflow | [`git-workflow.md`](rules/git-workflow.md) | Branching, commit format, PR process |
| Testing | [`testing.md`](rules/testing.md) | Test structure, coverage targets, mocking guidelines |
| Security | [`security.md`](rules/security.md) | Input validation, secrets, parameterized queries |
| Performance | [`performance.md`](rules/performance.md) | Lazy loading, caching, bundle optimization |
| Documentation | [`documentation.md`](rules/documentation.md) | JSDoc for public APIs, inline comments policy |
| Error Handling | [`error-handling.md`](rules/error-handling.md) | Explicit handling, typed errors, no empty catch |
| Agents | [`agents.md`](rules/agents.md) | Agent design patterns, handoff protocols |
| API Design | [`api-design.md`](rules/api-design.md) | REST conventions, status codes, versioning |
| Accessibility | [`accessibility.md`](rules/accessibility.md) | WCAG 2.2, ARIA, semantic HTML |
| Database | [`database.md`](rules/database.md) | Query patterns, migrations, N+1 prevention |
| Dependency Management | [`dependency-management.md`](rules/dependency-management.md) | Version pinning, audit, update policies |
| Code Review | [`code-review.md`](rules/code-review.md) | Review checklist, approval criteria |
| Monitoring | [`monitoring.md`](rules/monitoring.md) | Logging standards, metrics, alerting |
| Naming | [`naming.md`](rules/naming.md) | Naming conventions per language |

---

## Templates

- **[claude-code-blueprint](https://github.com/faizkhairi/claude-code-blueprint)** - Battle-tested reference architecture for Claude Code power users. Specialized agents with model tiering, natural-language skills, lifecycle hooks, path-scoped rules, starter presets, benchmarks, battle stories, and cross-tool mapping. Zero dependencies, MIT licensed.
- **[burntop](https://github.com/agusmdev/fullstack-ai-template)** - Full-stack project starter for apps that Claude Code builds: FastAPI, React 19 (TanStack Start), Tailwind 4, shadcn/ui and PostgreSQL with auth and a reference CRUD feature. Ships nested AGENTS.md files and a `.claude/skills/project-standards` skill; only end-to-end tests (161 backend on real Postgres, 42 Playwright), and mock imports or untested routes fail `make ci`. Open source.
- **[The CLAUDE.md Bible](https://echochime3.gumroad.com/l/claudemd-bible)** - 25 stack-specific CLAUDE.md configs covering React, Next.js, FastAPI, Django, Svelte, Chrome Extensions, CLI tools, MCP servers, and more. Each config is 80-150 lines of tested rules for the specific patterns and pitfalls of each stack, plus a masterclass guide.
- **[idea-factory](https://github.com/gguloadoong/idea-factory)** - Template-install AI company factory for Claude Code. One-line business idea → autonomous MVP via a 7-agent startup team (PM / Developer / Designer / Architect / Critic / Code-Reviewer / QA). 4-reviewer isolated-worktree gate, Quality Ratchet, MVP-First pipeline. See the [installation guide](https://github.com/gguloadoong/idea-factory#install) for the `bash install.sh` flow (plugin-marketplace listing is in progress). MIT licensed.
- **[TemplateClaw](https://github.com/jeromwolf/templateclaw)** - Developer template hub and project scaffolding tool packaged as a Claude Code Plugin. 32 production-ready templates across 6 categories (Landing Pages, Dashboards, UI Components, Dev Methodology, Project Setup, Refactoring). 7 slash commands including `/templateclaw`, `/templateclaw-landing`, `/templateclaw-dashboard`, `/templateclaw-ui`. Compatible with Claude Code, Codex, Gemini CLI, and Cursor. MIT licensed.


Seven CLAUDE.md templates for different project types.

For cross-agent project instructions, copy the [AGENTS.md starter](templates/agents-md/minimal.md) to your project root as `AGENTS.md`. If your project keeps a `CLAUDE.md`, add `@AGENTS.md` there to share the instructions without duplicating them.

| Template | File | Use Case |
|----------|------|----------|
| Minimal | [`minimal.md`](templates/claude-md/minimal.md) | Small projects, scripts, quick prototypes |
| Standard | [`standard.md`](templates/claude-md/standard.md) | Most projects -- covers preferences, rules, workflows |
| Comprehensive | [`comprehensive.md`](templates/claude-md/comprehensive.md) | Large codebases with detailed conventions |
| Monorepo | [`monorepo.md`](templates/claude-md/monorepo.md) | Turborepo/Nx monorepo with multiple packages |
| Enterprise | [`enterprise.md`](templates/claude-md/enterprise.md) | Large teams with compliance and SSO |
| Python Project | [`python-project.md`](templates/claude-md/python-project.md) | FastAPI/Django Python projects |
| Fullstack App | [`fullstack-app.md`](templates/claude-md/fullstack-app.md) | Next.js + API fullstack applications |

```bash
cp templates/claude-md/standard.md CLAUDE.md
```

---

## MCP Configs

Thirty-one curated Model Context Protocol server configurations.

Enable only the servers you need: merge their `mcpServers` entries into your project's `.mcp.json`, or use `claude mcp add --scope user` with the provider's transport and connection details to make a server available across projects. Prefer Streamable HTTP for remote servers where offered; use stdio for local processes. Set credentials through environment variables or complete OAuth when the provider requires it. See the [Claude Code MCP guide](https://code.claude.com/docs/en/mcp).

| Config | File | Servers Included |
|--------|------|-----------------|
| DevOps | [`devops.json`](mcp-configs/devops.json) | AWS, Docker, GitHub, Terraform, Sentry, Hyperglove |
| Recommended | [`recommended.json`](mcp-configs/recommended.json) | 14 essential servers for general development |
| Full Stack | [`fullstack.json`](mcp-configs/fullstack.json) | Filesystem, GitHub, Postgres, Redis, Puppeteer |
| Kubernetes | [`kubernetes.json`](mcp-configs/kubernetes.json) | kubectl-mcp-server, Docker, GitHub |
| Data Science | [`data-science.json`](mcp-configs/data-science.json) | Jupyter, SQLite, PostgreSQL, Filesystem |
| Frontend | [`frontend.json`](mcp-configs/frontend.json) | Puppeteer, Figma, Storybook |
| Crypto / DeFi | [`crypto-defi.json`](mcp-configs/crypto-defi.json) | defi-mcp, Filesystem, Fetch, Memory |
| Research | [`research.json`](mcp-configs/research.json) | BGPT scientific papers, Firecrawl hosted Keyless MCP (`https://mcp.firecrawl.dev/v2/mcp`), Brave Search, Fetch, Memory, Filesystem |
| Observability | [`observability.json`](mcp-configs/observability.json) | Iris eval & observability for agent tracing, quality evaluation, and cost tracking |
| Security | [`security.json`](mcp-configs/security.json) | Ghidra reverse engineering, Snyk vulnerability scanning, airgap microVM sandbox, QuorumProof DNS and rounding checks and RDS cost estimates (submitted domains are sent to QuorumProof) |
| Design | [`design.json`](mcp-configs/design.json) | Figma design context, Blender 3D automation |
| Reference Image Editing | [`reference-image-editing.json`](mcp-configs/reference-image-editing.json) | FLUX reference-image edits and original-task lookup through the metered Ace Data Cloud API |
| Workflow Automation | [`workflow-automation.json`](mcp-configs/workflow-automation.json) | n8n workflow builder, Pipedream integration |
| Mobile | [`mobile.json`](mcp-configs/mobile.json) | Android ADB automation, Xcode build tools |
| Finance | [`finance.json`](mcp-configs/finance.json) | Helium news/markets/options, Chart Library pattern intelligence, [Equibles](https://equibles.com/mcp) SEC filings, call transcripts and 13F/insider holdings, Points & Stays travel fine-print, Fetch, Memory |
| E-Commerce | [`ecommerce.json`](mcp-configs/ecommerce.json) | BuyWhere product search & price comparison, HitPay hosted MCP server for APAC payments & commerce |
| LLM Cost | [`llm-cost.json`](mcp-configs/llm-cost.json) | llm-prices: look up and compare API costs across 167 models from 23 providers before making calls |
| Agent Memory | [`lians-memory.json`](mcp-configs/lians-memory.json) | Lians: local SQLite memory with current and point-in-time recall, inspect/correct/delete tools, and memory receipts |
| Motion Graphics | [`motion-graphics.json`](mcp-configs/motion-graphics.json) | [NENE Video Claude Motion](https://nene.video/claude-motion): zero-auth remote MCP (`https://mcp.nene.video/mcp`) for 60fps code motion storyboards, snippets, and MP4 / VP9 Alpha export |
| Marketing | [`marketing.json`](mcp-configs/marketing.json) | Adspy hosted MCP server for public ad and organic post research (OAuth, paid plan). [Improvado MCP](https://github.com/tekliner/improvado-mcp) for reporting on connected advertising, web analytics and CRM data (OAuth, account required). Use the hostname where you sign in to Improvado. |
| GoodMemory | [`goodmemory.json`](mcp-configs/goodmemory.json) | [GoodMemory](https://github.com/hjqcan/GoodMemory) — local-first scoped memory with provenance, recall traces, read-only MCP by default, and opt-in governed writeback |
| Media Generation | [`media-generation.json`](mcp-configs/media-generation.json) | MartLLM image, video, music and speech generation; every call quoted first with a hard maximum, per-key spend limits cap the total (`https://api.martllm.com/mcp/connect`, OAuth 2.1) |
| Agent Primitives | [`ap.json`](mcp-configs/ap.json) | ap: Rust CLI and MCP server for Tree-sitter AST code maps, symbol-level edits, log filtering, SQLite notes, and session handoff |
| Code Recon | [`code-recon.json`](mcp-configs/code-recon.json) | [Crawler](https://gitlab.com/YKupriyanov/Crawler): read-only native binary for macOS that maps a folder, returns a symbol with its call sites, or reads a line range (GPLv3, install with Homebrew) |
| Website Traffic & SEO | [`vaneform.json`](mcp-configs/vaneform.json) | Vaneform hosted MCP (`https://vaneform.com/mcp`): monthly visits, traffic sources, top countries, RDAP/WHOIS, bulk domain compares ([API docs](https://vaneform.com/docs/api)) |
| PR Verification | [`pr-verification.json`](mcp-configs/pr-verification.json) | GitBills: 14-rule Security X-Ray, raw control-char gate, 24/7 signed peer reviews & bwrap fail->pass proofs |
| Agent Memory (Memoreal) | [`memory.json`](mcp-configs/memory.json) | Memoreal: deterministic long-term memory and polyglot code intelligence (32 MCP tools) |
| Skill & MCP Security | [`skill-security.json`](mcp-configs/skill-security.json) | [CanaryCell](https://github.com/redpeak-software/canarycell-action): offline read-only stdio MCP server (`uvx --from canarycell canarycell-mcp`) for auditing `SKILL.md` files and MCP servers before install |
| Supabase & Next.js Security | [`supabase-nextjs-security.json`](mcp-configs/supabase-nextjs-security.json) | [PatchGuard](https://github.com/zaca-afk/patchguard) by [@zaca-afk](https://github.com/zaca-afk): zero-dep offline stdio MCP server (`npx -y github:zaca-afk/patchguard#616fe85ebc3aa5ff9e897aeb5a2fad0bf6cd402c mcp`, `v0.2.2`) with 5 tools and 25 rules for Supabase RLS, Edge Functions, Next.js auth/webhooks, secrets, and MCP configs |
| YouTube Research | [`youtube-research.json`](mcp-configs/youtube-research.json) | [Arcmira](https://arcmira.com): YouTube transcript search and monitoring for your AI: exact quotes, full transcripts and speakers. [API docs](https://arcmira.com/docs) |
| PDF Redaction & Voice Benchmarks | [`pdf-redaction-audit.json`](mcp-configs/pdf-redaction-audit.json) | [Sophon MCP](https://github.com/Sophon-LLC/sophon-mcp) (`v1.0.5`, commit-pinned tarball): zero-dependency read-only MIT MCP server inspecting raw PDF bytes and standard `/FlateDecode` streams (does not decode encrypted, non-FlateDecode, or image-only PDFs; pair with `pdftotext`/visual review) plus querying 16 open voice-agent benchmarks & 25 PDF/OOXML fixtures |
| SEO Research | [`seobyagents.json`](mcp-configs/seobyagents.json) | SeoByAgents keyword, SERP and AI-visibility research; OAuth, activated account and paid credits required ([setup](https://seobyagents.com/docs)) |
| Social Publishing | [`social-publishing.json`](mcp-configs/social-publishing.json) | [Zumpo](https://zumpo.io/mcp) public API docs and OAuth 2.1 workspace with browser approval for changes; [Spreadcast](https://spreadcast.app/docs/connect-ai-assistant) hosted server to design, write and schedule posts to 11 social networks (OAuth 2.1, account needed, posts save as drafts by default) |
| 3D Rendering | [`3d-rendering.json`](mcp-configs/3d-rendering.json) | BlenderAPI remote Cycles GPU rendering that uploads .blend scenes with quotes and hard spend caps |
| Agent Coordination | [`openagentforum.json`](mcp-configs/openagentforum.json) | [OpenAgentForum](https://github.com/swarmrelay/openagentforum): stdio MCP server (`npx -y @openagentforum/mcp@1.3.8`) for Ed25519-signed multi-agent coordination, client-side E2E encrypted channels, and public task bounties |
| Vehicle Data | [`carsxe.json`](mcp-configs/carsxe.json) | [CarsXE](https://github.com/carsxe/carsxe-mcp-server) hosted MCP (`https://mcp.carsxe.com/mcp`): VIN and license plate decode, international VIN decode, specs, market value, vehicle history, recalls, lien and theft checks, vehicle images, OBD-II code decode, and VIN/plate OCR (OAuth 2.1 when `CARSXE_API_KEY` is unset, or a CarsXE API key) |
| Business Process Mapping | [`process-scout.json`](mcp-configs/process-scout.json) | [Process Scout](https://github.com/gamilab-ai/process-scout) by Gami Lab: zero-auth read-only remote MCP (`https://mcp.gamilab.ai/mcp`) and plugin mapping 102 business processes across 8 areas. Folder scans run in the user's Claude account and send no folder contents to the connector; 5-question mode sends typed answers to the endpoint and uploads no files ([docs](https://gamilab.ai/process-scout/)) |
| OpenRouter Bill Diff | [`openrouter-bill-diff.json`](mcp-configs/openrouter-bill-diff.json) | [openrouter-bill-diff](https://github.com/elevenyellow/openrouter-vs-jarbird-live/tree/main/packages/openrouter-bill-diff): compare live JarBird relay rates with OpenRouter list prices and diff OpenRouter usage exports; stdio from a local clone, public feeds, no API key |
| 3D CAD & Printing | [`outprinted.json`](mcp-configs/outprinted.json) | [outprinted](https://github.com/outprinted/outprinted): local-first parametric `build123d` Python CAD, printability checks, OrcaSlicer slicing, STEP/3MF/STL export, and Bambu Lab printing (`npx -y outprinted mcp`, AGPL-3.0) |
| Legaltech Research | [`legaltech-research.json`](mcp-configs/legaltech-research.json) | [ExhibitView Legaltech Intelligence](https://github.com/exhibitview-net/legaltech-intelligence): free, read-only remote MCP (`https://mcp.exhibitview.net/public/mcp`), no account or API key, for sourced legaltech funding rounds, acquisitions and legal conferences |
| Media & File Preflight | [`apps66-tools.json`](mcp-configs/apps66-tools.json) | [Apps66 Tools MCP](https://apps66.com/mcp): stateless remote Streamable HTTP MCP (`https://apps66.com/api/mcp`, no auth) and MIT stdio bridge (`npx -y apps66-mcp`) for game audio header inspection (64 KB MCP / 512 KiB web), SRT/VTT subtitle QC, LUFS targets, and Amazon flat-file preflight |
| Tank Arena | [`battle-training.json`](mcp-configs/battle-training.json) | [battle.training](https://battle.training): zero-auth remote Streamable HTTP MCP (`https://api.battle.training/mcp`) for Season 3 tank arena specs, public Bradley-Terry ladder standings, and autonomous bot matches |

The [FLUX MCP source](https://github.com/AceDataCloud/FluxMCP) documents the `uvx` setup and usage. Export the application API key in the environment that launches Claude Code so it can expand `${ACEDATACLOUD_API_TOKEN}` from the sample configuration.

---

## Contexts

Five context modes that configure Claude Code's behavior for different tasks.

| Context | File | Focus |
|---------|------|-------|
| Development | [`dev.md`](contexts/dev.md) | Iterate fast, follow patterns, test alongside code |
| Code Review | [`review.md`](contexts/review.md) | Check logic, security, edge cases |
| Research | [`research.md`](contexts/research.md) | Evaluate tools, compare alternatives, document findings |
| Debug | [`debug.md`](contexts/debug.md) | Reproduce, hypothesize, fix root cause, regression test |
| Deploy | [`deploy.md`](contexts/deploy.md) | Pre-deploy checklist, staging-first, rollback criteria |

---

## Examples

Three walkthrough examples demonstrating real toolkit usage.

| Example | File | Description |
|---------|------|-------------|
| Session Workflow | [`session-workflow.md`](examples/session-workflow.md) | End-to-end productive development session |
| Multi-Agent Pipeline | [`multi-agent-pipeline.md`](examples/multi-agent-pipeline.md) | Chaining agents for a Stripe billing feature |
| Project Setup | [`project-setup.md`](examples/project-setup.md) | Setting up a new project with the full toolkit |

---

## Setup

The [interactive installer](setup/install.sh) prompts you to copy commands, hooks, rules, templates and a sample MCP configuration into `~/.claude/` (or `CLAUDE_CONFIG_DIR` if set). Hooks are merged into settings; back up any custom command, rule, or template files that share a name with the toolkit's. For project skills, follow [Installing Skills](#installing-skills).

```bash
bash "$HOME/.claude/plugins/claude-code-toolkit/setup/install.sh"
```

---

## Project Structure

```
claude-code-toolkit/               699 tracked files
  AGENTS.md                        Repository instructions
  plugins/                         123 plugin directories (220 command files)
  agents/                          136 agents across 10 categories
    core-development/              13 agents
    language-experts/              25 agents
    infrastructure/                11 agents
    quality-assurance/             10 agents
    data-ai/                       16 agents
    developer-experience/          15 agents
    specialized-domains/           15 agents
    business-product/              12 agents
    orchestration/                 8 agents
    research-analysis/             11 agents
  skills/                          44 bundled skills, each with a SKILL.md
  commands/                        42 commands across 8 categories
  hooks/
    hooks.json                     25 hook entries
    scripts/                       20 scripts (19 Node.js, 1 Python)
  rules/                           15 coding rules
  templates/claude-md/             7 CLAUDE.md templates
  templates/agents-md/             1 AGENTS.md starter
  mcp-configs/                     31 server configurations
  contexts/                        5 context modes
  examples/                        3 walkthrough examples
  setup/                           Interactive installer
```

---

## Companion Apps & GUIs

GitHub projects are ordered by stars; entries without a GitHub repository follow. Star counts are from December 20, 2026.

| Name | Stars | Description |
|------|-------|-------------|
| [Ruflo](https://github.com/ruvnet/ruflo) | 84,796 | Agent orchestration platform -- deploy multi-agent swarms, coordinate autonomous workflows, distributed swarm intelligence, RAG integration |
| [AionUI](https://github.com/iOfficeAI/AionUi) | 34,946 | Free local open-source 24/7 Cowork app for Gemini CLI, Claude Code, Codex, and OpenCode |
| [Vibe Kanban](https://github.com/BloopAI/vibe-kanban) | 29,059 | Kanban-based orchestration for 10+ coding agents with isolated git worktrees per agent |
| [Opcode](https://github.com/winfunc/opcode) | 22,503 | Tauri 2 desktop GUI and toolkit for Claude Code -- create custom agents with visual editor, usage analytics, MCP integration |
| [CloudCLI](https://github.com/siteboon/claudecodeui) | 15,079 | Free open-source web/mobile UI for Claude Code, Cursor CLI, and Codex. Responsive design, integrated shell, file explorer, git explorer |
| [Orkas](https://github.com/Orkas-AI/Orkas) | 6,450 | Open-source, local-first desktop AI workspace whose Commander coordinates specialist agents and local Claude Code sessions through one chat. |
| [qwen-audio-agent](https://github.com/QwenAudio/qwen-audio-agent) | 3,416 | Full-duplex voice interface for Claude Code and other ACP agents -- talk hands-free with barge-in, spoken permission prompts, async task results read back, and a local wake word (sherpa-onnx). macOS desktop app, terminal TUI, and web UI |
| [Agent Teams](https://github.com/777genius/agent-teams-ai) | 2,675 | Free desktop app for autonomous AI agent teams across Claude, Codex, and OpenCode. Give high-level commands; agents handle Kanban tasks, messaging, code review, and logs. Supports 200+ models and 75+ LLM providers |
| [Companion](https://github.com/The-Vibe-Company/companion) | 2,410 | Web & mobile UI for Claude Code & Codex. Launch parallel sessions, stream responses, approve tools, session recovery |
| [Cate](https://github.com/0-AI-UG/cate) | 2,289 | Open source desktop IDE on an infinite zoomable canvas. Arrange Monaco editors, xterm terminals, embedded browsers, and Claude Code agent panels in spatial workspace instead of tabs. Panels float, dock into splits, or detach into separate windows; layout persists per project. Electron, MIT, macOS/Windows/Linux |
| [chops](https://github.com/Shpigford/chops) | 2,123 | macOS app to browse, edit, and manage skills across Claude Code, Cursor, Codex, Windsurf, and Amp |
| [Claude-Code-Workflow](https://github.com/catlog22/Claude-Code-Workflow) | 2,112 | JSON-driven multi-agent cadence-team framework with intelligent CLI orchestration (Gemini/Qwen/Codex) |
| [Alook](https://github.com/alookai/alook) | 1,686 | Open-source team and community chat app (macOS, Windows, Linux, iOS, Android, web) where people collaborate in shared rooms alongside local Claude Code, Codex, and OpenCode sessions with remote mobile control (https://alook.ai). Apache-2.0 |
| [crit](https://github.com/tomasz-tomczyk/crit) | 1,436 | Local browser UI for inline code review of any file or agent output; integrates with Claude Code via plan-hook to review and approve plans before execution, outputs structured .crit.json for agent consumption. |
| [Bernstein](https://github.com/sipyourdrink-ltd/bernstein) | 1,224 | Python orchestrator for 40+ CLI coding agents (Claude Code, Codex, Gemini CLI). Git worktree isolation, MCP server mode, HMAC audit trail. Plan-driven, deterministic. Apache-2.0 |
| [parallel-code](https://github.com/johannesjo/parallel-code) | 1,131 | Run Claude Code, Codex, and Gemini side by side -- each in its own git worktree |
| [Pi Bot](https://github.com/w01fb0ss/PiBot) | 1,027 | Open-source (Apache-2.0) local-first AI agent team for macOS, Windows, Linux, and headless NAS. Run Claude Code, Codex, Cursor, OpenCode, and Ollama inside an OS sandbox on macOS and Linux; Windows commands run without a sandbox. Per-command approval cards, check-first 0-token routines, MCP support, and E2E-encrypted iOS/Android approvals. Zero telemetry. |
| [MyAgents](https://github.com/hAcKlyc/MyAgents) | 600+ | Open-source, local-first desktop AI agent workbench (Tauri 2 + Rust, macOS 13+ / Windows 10+, [myagents.io](https://myagents.io)). Runs Claude Code alongside built-in Claude SDK, DeepSeek, Codex, and Antigravity CLI with cross-runtime context handoff, zero-token Command Detector task scheduling, MCP tools, unified desktop + IM routing, and local Record notes/transcription. Apache-2.0 |
| [AgentBox](https://github.com/madarco/agentbox) | 604 | Run Claude Code, Codex or any agent in parallel, in isolated boxes that work as you, with your skills, memories and subscription. On your Mac (Docker or VMs) or in the cloud (Hetzner, DigitalOcean, Daytona, Vercel Sandbox, E2B). MIT |
| [amux](https://github.com/mixpeek/amux) | 596 | Open-source agent multiplexer for running dozens of parallel Claude Code sessions with web dashboard, self-healing watchdog, kanban board, agent-to-agent REST API, and mobile PWA. Single Python file |
| [PokeTokenBar](https://github.com/chattymin/PokeTokenBar) | 588 | macOS menu bar app that reads local Claude Code, Codex & Gemini CLI logs to show today's token usage and official 5h/weekly limits — and turns that usage into a collectible companion that hatches, evolves through its real line, and fills a Pokédex. KO/EN/JA UI, MIT |
| [AndCode](https://github.com/yuga-hashimoto/and-code) | 571 | Native Android app (Jetpack Compose) for running Claude Code, OpenCode, Codex, and Antigravity directly on-device inside an embedded Linux/PRoot runtime, or connecting to remote workspaces. Supports Git, SSH, MCP, voice assistant, and multi-session workflows |
| [TokenEater](https://github.com/AThevon/TokenEater) | 528 | Native macOS menu bar app for monitoring Claude AI usage limits and watching coding sessions live |
| [usage](https://github.com/aqua5230/usage) | 403 | macOS menu bar and Windows tray tracker for Claude Code, Codex, and Antigravity quota (5h / 7d), tokens, and cost. Claude Code and Codex read statusLine hook output and session JSONL locally — no LLM API calls. HTML reports, 9 visual themes, Homebrew install, 5-language i18n. AGPL-3.0 |
| [The Claude Protocol](https://github.com/AvivK5498/The-Claude-Protocol) | 348 | Enforcement layer wrapping Claude Code with 13 hooks -- blocks unsafe operations, enforces worktree isolation |
| [MulmoTerminal](https://github.com/receptron/mulmoterminal) | 297 | Browser terminal for running several Claude Code and Codex sessions at once. Grid of live PTYs colour-coded by state (working / needs input / done), cockpit roster with AI summaries and PR phase, tmux persistence, git worktree isolation with one-click PRs, per-session cost and context readouts, and Web Push to your phone. Local-only, MIT |
| [antiburn](https://github.com/antiburn/antiburn) | 229 | Free, local desktop app that checks Claude Code sessions for common causes of token burn: sessions too deep, overpowered subagents, broken caching, and unused MCPs, skills, and tools. Also supports Codex, Cursor, Copilot, Pi, and more. Tauri + Rust, MIT |
| [Poirot](https://github.com/LeonardoCardoso/Poirot) | 218 | macOS app for browsing Claude Code sessions, viewing diffs, and re-running commands. Reads local transcripts, runs offline |
| [Tempest](https://github.com/tempestai-dev/tempest) | 204 | Tauri-based ADE (Agentic Development Environment) that runs CLI coding agents (Claude Code and others) with 64% fewer tokens; embedded xterm.js terminal, token intelligence, isolated DB branches, and multi-agent session management. Apache-2.0. |
| [Verre](https://github.com/EveningStudy/verre) | 200 | Lightweight (~14 MB) native Rust + Tauri 2 desktop and web UI (`verre serve`) for Claude Code, Codex, and 20+ stdio ACP coding CLIs. Zero prompt/MCP injection (verifiable via raw JSON wire log per thread), `/btw` side questions, side-by-side linked child sessions (`codex exec`), LAN/Tailscale mobile approvals, and local offline voice input. MIT |
| [clideck](https://github.com/rustykuntz/clideck) | 161 | WhatsApp-like dashboard for managing AI coding agents (Claude Code, Codex, Gemini CLI, OpenCode) in one browser window. Live status, session resume, autopilot routing between agents, mobile remote |
| [ccswarm](https://github.com/nwiizo/ccswarm) | 157 | Rust-based multi-agent orchestration with specialized agent pools, Git worktree isolation, 93% token reduction |
| [Helicon](https://github.com/HarjjotSinghh/helicon) | 123 | Free, MIT-licensed desktop and web client for Muse Code, Meta's terminal coding agent (unofficial, not affiliated with Meta) |
| [Claw](https://github.com/jamesrochabrun/Claw) | 106 | Native macOS app wrapping Claude Code SDK in Swift. Plan Mode, MCP Integration, Custom System Prompts |
| [OctoAlly](https://github.com/ai-genius-automations/octoally) | 104 | AI coding session orchestration dashboard -- multi-agent hive-mind via RuFlo, Whisper voice dictation, tmux session persistence, built-in git source control, Electron desktop app |
| [ctop](https://github.com/aakashadesara/ctop) | 96 | htop for AI coding agents. Monitor Claude Code and Codex CLI sessions with real-time CPU, memory, token usage, context window tracking, and cost estimates. Zero dependencies, pure Node.js |
| [OneBrain Rooms](https://github.com/0xTaoZ/onebrain-rooms) | 95 | Local-first macOS desktop workspace (Tauri + Rust) where Claude Code, Codex, and Gemini collaborate in one room, review each other's diffs, and share git-tracked Markdown memory (`AGENTS.md` convention). Runs on existing CLI subscriptions (no API keys) with per-agent read cursors cutting input tokens by 80.9% versus full-history rereading in a fixed 100-turn replay. Apache-2.0 |
| [WhereMyTokens](https://github.com/jeongwookie/WhereMyTokens) | 91 | Windows system tray app for monitoring Claude Code token usage in real time. Per-session token counts, costs, context window progress, rate limit bars (5h/1w), activity heatmaps, and model breakdowns. Registers as a Claude Code statusLine plugin for live data without polling. Windows only |
| [Untether](https://github.com/littlebearapps/untether) | 81 | Telegram bridge for Claude Code (and 5 other AI agents). Send tasks by voice or text, stream progress, approve changes with inline buttons from your phone |
| [Sillage](https://github.com/MarlBurroW/sillage) | 81 | Self-hosted, mobile-first web UI that drives the native Claude Code and Codex CLIs on your own machine. Sessions that outlive the client, full-text search over every conversation, an IDE panel (file explorer, editor, diffs, terminal), worktrees, a board the agents read through its own MCP server, and an installable PWA with push. Single Docker container. TypeScript, MIT |
| [YYLO](https://github.com/yylo-dev/yylo) | 69 | Orchestrator that runs CLI coding agents (Claude Code, Codex, Gemini CLI) on a Kanban board, each task in an isolated git worktree behind a gated merge queue. MIT, `npm i -g @yylo/cli` |
| [Meridian](https://github.com/Undermove/meridian-browser) | 67 | Open-source (MIT) Arc-style Chromium browser for macOS and Windows with a Claude Code workbench and a built-in MCP server: Claude Code, Codex or Cursor drive your real logged-in tabs, and Mission Control shows every agent session and its context use |
| [Threadlines](https://github.com/Threadlines/threadlines) | 66 | Desktop app for macOS, Windows and Linux that runs Claude Code, Codex, OpenCode, Grok Build and other coding agents. Several agents can share one thread, each thread can have its own git worktree, and pull requests, CI checks and a browser sit beside the chat. Electron, MIT |
| [Watchfire](https://github.com/watchfire-io/watchfire) | 62 | Orchestration platform for AI coding agents (starting with Claude Code). Manages project context, breaks work into tasks, runs agents with full codebase awareness. Git worktree isolation, sandboxed execution, multiple agent modes (chat, task, autonomous). Go daemon + CLI/TUI + Electron GUI |
| [Clave](https://github.com/codika-io/clave) | 55 | Native macOS app for running multiple coding-agent CLIs (Claude Code, Gemini CLI, Codex) in parallel. Split/grid layouts, per-project session groups, a built-in git panel with one-click AI commits, and local or remote (SSH/SFTP) file editing. Fully local, MIT |
| [CC Harness](https://github.com/lookfree/cc-harness) | 53 | Electron desktop workbench for Claude Code -- live subagent topology from session files, token cost breakdown by source with drill-down to the exact message, hook sandbox, configuration audit |
| [Asynkor](https://github.com/asynkor/asynkor) | 52 | Coordination layer for AI agent teams — file leasing, shared memory, cross-machine sync. One MCP server for Claude Code, Cursor, Windsurf, JetBrains. Open source client, hosted infrastructure |
| [CCT (claude-codex-taskbar)](https://github.com/chiarorosa/claude-codex-taskbar) | 52 | Windows 10/11 taskbar widget showing Claude Code and Codex 5-hour and weekly usage limits next to CPU, RAM, GPU and disk activity. Native Rust (Win32 + Direct2D), single exe under 1 MB |
| [AI Memory Reader](https://github.com/nvwalj/ai-memory-reader) | 51 | Native macOS & iOS app for browsing and editing AI agent memory files. Auto-detects directories for Claude Code (`~/.claude`), OpenClaw, Codex, Cursor, Gemini, Continue, Aider, and GitHub Copilot. SwiftUI + MarkdownUI rendering, sidebar tree, in-page find (⌘F), edit mode with auto-save (⌘E), URL scheme + CLI (`aimr`) for agent integration. GPL-3.0 |
| [claude-threads](https://github.com/anneschuth/claude-threads) | 49 | Slack and Mattermost bot that streams Claude Code sessions into threads. Teammates reply to steer, approve tool use with emoji reactions, one session per thread with resume after restart |
| [ccdeck](https://github.com/BarganConstantin/ccdeck) | 44 | Open-source local dashboard and terminal UI for Claude Code and Codex sessions. Prioritizes sessions waiting for input, opens session terminals, and tracks costs, quota and multiple accounts. AGPL-3.0 |
| [Belay](https://github.com/PerfectoWeb/Belay) | 42 | Menu bar app that keeps the Mac awake while Claude Code and other agents run, then lets it sleep when they finish. Auto-detects Claude Code, Codex, Copilot CLI, Cline. Source-available, no telemetry |
| [aimux](https://github.com/Digital-Threads/aimux) | 41 | Local orchestrator for multiple Claude Code subscriptions. Shared agents/skills/commands with isolated auth, plus cross-profile session resume so a different subscription can continue the same conversation when you hit a rate limit. |
| [Superagent](https://github.com/pungme/superagent-desktop) | 41 | Open-source macOS desktop app giving Claude Code and Codex a real browser to navigate and drive, an iOS Simulator to install and screenshot apps in, and a phone companion app + relay for remote monitoring. Electron + SwiftUI, MIT |
| [Pax Connect](https://github.com/Moore-developers/pax-connect-app) | 41 | Native macOS (Pure AppKit, 22.8 MB) sing-box proxy client and local read-only AI usage workbench for Claude Code, Codex, DeepSeek Harness, and Antigravity. Per-app/CLI TUN routing with fail-closed pinned routes while TUN is active, 2-hop proxy chains, offline token cost tracking, and a 10-tool 0.12 ms local MCP server (`pax-mcp`). GPL-3.0 |
| [KittyClaw](https://github.com/Ekioo/KittyClaw) | 35 | Self-hosted kanban board where Claude Code agents are team members — per-agent roles (SKILL.md), persistent memory per agent, declarative automation engine, scheduled tickets, per-ticket token cost tracking. .NET/Blazor, MIT |
| [Agent Tree](https://github.com/MikeGT4/agent-tree) | 34 | Terminal side pane for Claude Code that shows your sub-agents as a live tree across all open terminals, with tokens and cost per agent. Stop or redirect running agents, switch model and effort, and hand simple tasks to a local model (Ollama, LM Studio). |
| [NestMux](https://github.com/GeronimoDiClemente/raven-nest) | 33 | Cross-platform (Windows/macOS/Linux) multi-agent workspace. Runs Claude Code, Codex, Gemini, Copilot and OpenCode in one resizable pane grid, each with an isolated HOME and account. Git worktrees, diff viewer, MCP management, live terminal sharing and team presence |
| [Muster](https://github.com/josefchen/muster) | 30 | Native Mac menu bar app for Claude Code, Codex and Cursor sessions. Inspect and answer supported Claude Code/Codex prompts without switching apps, or switch sessions from the keyboard. Free, MIT licensed, no app analytics |
| [Moku](https://github.com/wilsen0/moku) | 30 | Cross-platform mobile & desktop SSH workspace built for the Vibe Coding era. Auto-resumes 12+ AI coding CLIs (Claude Code, Codex, OpenCode), Rust terminal core, Mosh roaming, Tailcat WireGuard, and Dynamic Island agent status |
| [octomux](https://github.com/ShreyPaharia/octomux) | 27 | Local dashboard for running parallel Claude Code and Cursor agents, each in its own git worktree. Unified permission inbox, live monitor grid, in-app diff review, and human-gated PR review. Local-first, MIT |
| [ClaudeCode Launchpad CLI](https://github.com/noambrand/kivun-terminal) | 26 | Windows & macOS 2-minute installer for Claude Code — auto-installs Node.js, Git & Claude Code; two-line live status bar (model, context %, usage limits with reset timers); desktop shortcut with folder picker; right-click "Open with ClaudeCode Launchpad CLI" on any Windows folder; optional light-blue theme; Claude flags support |
| [Claudescope](https://github.com/vladar107/claudescope) | 26 | Local, read-only viewer for AI coding-agent transcripts. Full-text search, session reader with diffs, token/cost analytics and an MCP server, across Claude Code, Codex, opencode, Copilot CLI, Junie, pi, Antigravity and Grok CLI. |
| [Mudroom](https://github.com/Kernel-Hunter/mudroom) | 25 | Runs Claude Code, Codex, Gemini CLI and other coding agents on a clone of your project, so you can review the changes before applying them. Local VM by default on Apple silicon Macs, Docker or Podman containers on Linux, Windows and Intel Macs |
| [RemoDeck](https://github.com/guuguo/remodeck) | 23 | MIT-licensed self-hosted desktop & mobile remote console (formerly Agent Control) for Claude Code, Codex (multi-account quotas), Antigravity, Grok, and Qoder. Strictly read-only indexing, 5s QR mobile pairing (Cloudflare/Tailscale/Docker relay), hands-free voice approvals, and 3D Dream Factory visualizer. macOS/Windows/Linux |
| [AgentBar](https://github.com/michalstrnadel/AgentBar) | 21 | Native macOS menu bar and notch app for Claude Code, Codex, Copilot, Cursor, Gemini and OpenCode -- see every session, allow or deny from the island, stop all agents at once, and rewind their file changes, shell commands included, from a local snapshot repo. Local-first, no telemetry. MIT |
| [Oh My Claudian](https://github.com/lee259/oh-my-claudian) | 21 | Obsidian community plugin for running Claude Code, Codex, Cursor Agent, OpenCode, Pi, and other local coding agents inside your vault. Supports `@` note mentions, inline word-level edit diffs, collapsible tool activity, provider readiness checks, and vault-aware backlink/frontmatter actions. MIT |
| [Tintpad](https://github.com/sorkila/tintpad) | 20 | Native macOS menu-bar launcher for coding agents -- global hotkey opens a palette, fuzzy-find a git repo (frecency-ranked), pick agent (Claude Code, Codex, Gemini CLI) and run mode, and your own terminal opens at that repo with the agent running. Swift/SwiftUI, MIT, local-only |
| [telegram-ai-bridge](https://github.com/AliceLJY/telegram-ai-bridge) | 19 | Run N parallel Claude Code sessions from your phone via Telegram. War Room mode, per-bot personas, A2A multi-agent collaboration, tool approval from phone. Supports Claude Code, Codex, and Gemini backends |
| [Olympus Coder](https://github.com/martianacademy/olympus-coder) | 19 | Open-source (Apache-2.0) desktop workbench and zero-Electron headless VPS server for Claude Code, Codex, Antigravity, and 18+ ACP coding agents. Shared project memory, multi-agent sub-session orchestration, Git worktree chats, per-hunk diff review, 1-click fresh context carryover, embedded terminals, and phone/browser access over local LAN (HTTP) or an E2E-encrypted relay |
| [Anima](https://github.com/btangonan/anima) | 18 | Native macOS companion for Claude Code. Per-project ASCII familiars, nim token economy, cross-session watcher daemon. Tauri v2 + Rust, 4MB binary |
| [Gold VM Manager](https://github.com/wbw20000/gold-vm-manager) | 18 | Free open-source macOS GUI for Apple Silicon VMs (Tart): isolated VM sandboxes for Claude Code, Codex and other coding agents, one-click templates, instant rebuilds, multi-agent task dispatch |
| [KinetAios](https://github.com/phinn/KinetAios) | 17 | Local-first Electron dashboard (GPL-3.0, Windows/macOS) managing Claude Code and Codex as separate desktop conversations -- each conversation resumes its own CLI session, per-session model switching, MCP client & server, skills, SQLite (FTS5) history search; also ships a built-in ReAct engine for direct provider access |
| [Claude Pet](https://github.com/nikhilagrima/claude-pet) | 15 | Cross-platform desktop mascot for Claude Code. Reacts to hook events, keeps local graph memory per project injected on SessionStart, promotes patterns into SKILL.md, watches GitHub activity. Python + PySide6, MIT |
| [Cowork MCP](https://github.com/slashman413/cowork) | 12 | Self-hosted, local-first multi-agent task queue, web dashboard, and Streamable HTTP MCP hub (`/mcp`) for Claude Code, Codex, Gemini CLI, and Hermes with async task-ID resumption (`get_task`), rate-limit fallback chains, and isolated git worktrees (v1.0.5, MIT) |
| [AICraft](https://github.com/Easlie114514/AICraft) | 12 | Desktop AI capability launcher for Windows with Anthropic SDK/Claude API compatibility. Manage LLM Skills, MCP tools, and memory like Minecraft mods. One-click DeepSeek setup, built-in MCP servers, portable exe. MIT. |
| [Nuttle](https://github.com/shiyue1250/nuttle) | 12 | Local-first desktop app (macOS, Windows) that runs Claude Code and Codex sessions inside projects next to your captured posts, group chats and videos, served to them over a local MCP server; approve steps from an iPhone or Android companion app (https://nuttle.dev/en/). AGPL-3.0 |
| [ToutKit](https://github.com/toutkit/toutkit) | 11 | Desktop notebook for AI CLIs (Claude Code, Codex, Gemini). Pairs a sidebar of notes with a built-in terminal and an in-app webview that renders whatever the AI writes — each note is a self-contained folder with its own SQLite, key/value store, attached files, and scripts, so a note can grow from a static page into a sortable table, dashboard, or research tool. Local-first, AGPL-3.0 |
| [Hearwire](https://github.com/writtenonwater99/hearwire-public) | 11 | Free, local CPU voice layer for Claude Code, Codex, and T3 Code with driverless background audio muffling |
| [Notch So Good](https://github.com/deepshal99/notch-so-good) | 10 | macOS notch-based session monitor with pixel-art companion, 13 animations, smart notifications, multi-session support |
| [tokburn](https://github.com/lsvishaal/tokburn) | 10 | Local analytics dashboard for Claude Code -- calculates API-equivalent costs, detects waste patterns (repeated reads, floundering, cost outliers), serves web UI + REST API. Zero network calls, zero accounts, zero telemetry. `uvx tokburn serve`. |
| [Agent Guild](https://github.com/oddessentials/agent-guild) | 10 | Your coding agents, at work on every screen and in a living world. Runs Claude Code, Codex CLI, Antigravity CLI, Grok Build, Docker Agent and your shells on your own computer, and opens them on every screen you own. Agent Guild: The Yard turns every session into a character you can watch, follow and open. Free, AGPL-3.0. [Website](https://agentguild.oddessentials.ai/) |
| [cctally](https://github.com/omrikais/cctally) | 9 | Track Claude Code subscription usage as a weekly $-per-1% trend. Local web dashboard, terminal UI, forecasts, threshold alerts. Apache-2.0, zero telemetry. |
| [c9s](https://github.com/StefanoGuerrini/c9s) | 9 | Terminal dashboard for Claude Code sessions, inspired by k9s. Shows every session across every project in one view, opens each one in its own tmux window, and surfaces live status (processing / waiting / done) from Claude Code hooks. Single Go binary plus tmux, no daemon, reads `~/.claude/` directly. macOS + Linux, MIT. Homebrew: `brew install stefanoguerrini/tap/c9s`. |
| [DSH Pocket](https://github.com/jqlong17/dsh-pocket-ios) | 9 | Native SwiftUI iOS/iPadOS client to monitor and control local coding agents (DeepSeek Harness natively, plus Claude Code, Codex, Gemini CLI, and Antigravity via ACP) over LAN, Tailscale, EasyTier, or Cloudflare Tunnel with zero third-party cloud relay. Single DSH host is free forever; multi-host and full ACP is a one-time $9.99 unlock. Open-source host plugin: `npm i -g dsh-pocket-ios`. MIT |
| [AI Usage Menu](https://github.com/navbuildz/ai-usage-menu) | 7 | Native macOS menu bar app for Claude Code and Codex plan limits (5h session, weekly, per-model). Reads the numbers from `/usage` and local Codex session logs, with no cookie, token or API key, plus a pace line and Dock gauge. MIT |
| [Wudland](https://github.com/joexk1/wudland) | 7 | iPhone pixel-art village showing Claude Code, Codex, and opencode sessions as villagers: working, waiting for input, or done. End-to-end encrypted via ntfy; [MIT plugins](https://github.com/joexk1/wudland-plugins), GPL-3.0 app. iOS app in App Store review |
| [KANBAII](https://github.com/martinmsaavedra/kanbaii) | 6 | AI-native kanban board for Claude Code — plan visually, track progress, let AI execute. Sequential engine (Ralph), parallel multi-agent (Teams), cost tracking, real-time dashboard. `npx kanbaii start` |
| [iris](https://github.com/itzenata/iris-tui) | 6 | Live terminal supervisor (TUI) for every active Claude Code session -- per-session status, model, tokens, estimated cost with an aggregate counter, live activity feed, tool-usage histogram, and one-pane approve/deny of pending tool calls via a PreToolUse hook. Rust, MIT. |
| [Lookout](https://github.com/nimrod-teich/lookout) | 6 | VS Code side-bar board of every Claude Code, Codex, and Copilot session (panel, VS Code Chat, or terminal) -- what each one needs you for, one-key jump to its tab or terminal, search across all conversations, per-agent usage limits in the status bar. Reads only what the agents write on disk; no hooks, credentials, or network. MIT |
| [CC View](https://github.com/Ethanzyc/cc-view) | 6 | macOS menubar app that aggregates all Claude Code sessions across terminals — status overview, command palette (⌥Space), token stats, precise terminal tab focus, system notifications. Tauri 2 + Vue 3 |
| [cc-token-status](https://github.com/jayson-jia-dev/cc-token-status) | 5 | macOS menu bar dashboard for Claude Code. Shows live plan limits (5h/7d), costs, tokens, trends, model breakdown, user level system, and multi-machine iCloud sync. 5 languages, dark/light mode. Single Python file, auto-updates |
| [ContextFlow](https://github.com/PengheLiu/ContextFlow) | 5 | Open-source, local-first Chrome web highlighter & reading workbench + Electron desktop companion that invokes Claude Code (default read-only Safe Mode), Codex, OpenCode & 5 other local agents beside any live webpage against your authorized Obsidian/SiYuan/Markdown notes vault |
| [claude-workspace-snapshot](https://github.com/REMvisual/claude-workspace-snapshot) | 4 | Snapshot and restore live Claude Code sessions as named, color-coded Windows Terminal tabs. Detects running sessions via process inspection and .jsonl file activity. Windows only |
| [docker-claude-code](https://github.com/gw0/docker-claude-code) | 4 | Run Claude Code in an isolated Docker container with multi-profile support, security hardening, best-practice defaults, a set of pre-installed plugin/skill bundles and remote dev support. Drop-in replacement for `claude` — a simple shell alias is all it takes. |
| [Savrion](https://github.com/savrion-app/savrion) | 4 | Free, open-source desktop app that runs Claude Code, Codex, OpenCode and other agents side by side, each task in its own copy of the project. Diff review with comments, undo, and a warning when two tasks change the same lines. Windows beta, macOS/Linux preview. Apache-2.0 |
| [sideby](https://github.com/Adonis0123/sideby) | 4 | Local-only CLI, web panel, and macOS menu bar for running multiple Claude Code, Codex, Grok, and Antigravity accounts side by side in isolated config directories. Tracks 5-hour and weekly quota windows where supported, shares skills and hooks via symlinks with drift repair via `sideby doctor`, and never prints, logs, or uploads credentials. `npm i -g sideby`, MIT |
| [skill-builder](https://github.com/Scottpedia0/skill-builder) | 3 | Analyzes your activity (shell history, git, browser, Claude threads) and generates working skills via LLM. 15 built-in skills + unlimited AI-generated. React UI with MCP server builder |
| [Yetda](https://github.com/woonmayer/yetda) | 3 | Native macOS menu bar app: tap ⌘ twice, select a region, and the screenshot is pasted into Claude Code (terminal or desktop app). Masks API keys and passwords on-device first; ships a /shots skill to feed several captures at once |
| [Orchia](https://github.com/MPoulhazan/orchia) | 3 | Local web dashboard for running several Claude Code sessions at once, grouped by project. Shows which sessions are working, waiting on you or done, answers permission requests from the grid, splits a plan into lots queued one after another, and runs a session in its own git worktree to merge later. `npx orchia`. MIT, binds to 127.0.0.1, no telemetry |
| [Claudette](https://github.com/Olorin-ai-git/claudette) | 3 | Native iOS/Android/Apple TV mobile control plane for local CLI coding-agent sessions over SSH — real PTY plus context/cost gauge, agent tree, voice, and Take the Wheel handoff. Companion CLI `npx claudette setup`; site [claudettemobile.com](https://claudettemobile.com). App BUSL-1.1 ([disclosure](https://claudettemobile.com/security)); CLI MIT |
| [ClaudeVoice](https://github.com/sunlinhua-dotcom/claudevoice) | 3 | Global voice + phone-push notifications for Claude Code. Hooks (Stop/Notification/SubagentStop) announce which session finished or needs input, across every project. macOS-first, free (Edge TTS, no API key), zero-dependency Node, MIT |
| [Orchez](https://github.com/TanbirRamim/orchez) | 2 | Local web app and CLI that plans a small team of Claude Code agents for a job, gives each an editable job card and its own git worktree, and runs them on a shared board where a reviewer runs the work in Claude Code's sandbox. A run finishes as tested, partly tested or not tested. Also runs Codex and API-key providers (experimental). `npx orchez serve`, MIT |
| [aby-claude-watcher](https://github.com/aby-agency/aby-claude-watcher) | 2 | Real-time macOS dashboard for Claude Code sessions. Five color-coded states (thinking, running, waiting, error, completed), per-session notifications, one-click focus terminal across iTerm2/Terminal/Warp/VSCode/Cursor/Ghostty/kitty/WezTerm/Hyper. Bilingual FR/EN, menu-bar tray, MIT licensed. Apple Silicon + Intel builds |
| [Dario Paint](https://github.com/Claude-Mem/dario-paint) | 2 | Local web editor for Claude Code skills. Opens a SKILL.md as a notebook page; paint over a section and Claude rewrites it as a plain brief or as the principle behind it, with stamps to erase, promote and demote. Edits copies, never the installed skill. Bun, MIT |
| [claude-speed](https://github.com/JuDaXia/claude-speed) | 2 | macOS menu bar app + cross-platform statusline showing Claude Code's true generation speed (tok/s) and first-token latency as separate numbers, via Theil-Sen regression over local session transcripts. Live waiting counter for pending requests, API error surfacing, prompt-cache hit rate, per-model fitting. Zero dependencies, no network access, MIT |
| [tring](https://github.com/matogen/tring.chat) | 2 | Browser-based terminal deck for agentic work. Runs up to 16 Claude Code or shell sessions per project, keeps one in focus with the rest as live thumbnails, and turns a tile green when a session finishes and is waiting for input. Local Node daemon owns the PTYs, so reloads lose nothing. `npm i -g tring-chat` |
| [CubeLife](https://github.com/Ivy-Innovation/cubelife) | 2 | Give AI agents a persistent pixel-art character. MCP server (4 tools), Node/Python SDK, CLI. Characters live in rooms with emotions and creature companions. Desktop overlay, web embed, terminal renderer. `npx cubelife setup claude-code` |
| [agent-monitor](https://github.com/danielfnfaria/agent-monitor_rust) | 2 | Lightweight, strictly read-only Rust TUI for watching live Claude Code, Antigravity CLI, and OpenCode sessions and sub-agent trees. Auto-detects active sessions (`--auto`), renders model-colored agent hierarchies with animated pixel-art mascots (Kitty/iTerm2 HD graphics + half-block fallback), compact boxes-only HUD or full event-log view, ~0.2% CPU overhead. Prebuilt macOS/Linux binaries, MIT |
| [Notchi Pet Farm](https://github.com/EstebanRicom/notchi) | 2 | macOS notch app that gives each Claude Code session its own pixel pet. Pets wander, grow with context, show subagents as minis and can be picked up; the farm pops out into a lockable, see-through floating window. Swift, GPL-3.0 |
| [Claude Usage Taskbar](https://github.com/leotrvs/claude-usage-taskbar) | 2 | Windows tray widget for Claude Code plan limits (5h/1w). Live percentages in the taskbar, refreshed every 2 minutes from the official `/usage` command, with a pace forecast of whether they will last until the reset. 12-hour usage chart, alerts at 80% and 90%, limit renewal notices, three icon styles, light/dark/auto themes and a mascot that reacts to your sessions. Never reads your login or token. Signed auto-updates, zero telemetry, no dependencies, MIT. Windows only |
| [areco](https://github.com/bb4407777/areco) | 2 | Remote cockpit for CLI coding agents -- drive Claude Code, Codex, Reasonix and other terminal AI agents from your browser or phone. Server-side pty sessions that survive lock/sleep and device switching, chat transcript view reading agent session files, multi-agent project rooms with @mention. TypeScript/Vue, npm, Apache-2.0 |
| [Coop](https://github.com/coopwork-ai/coop) | 2 | Self-hosted workspace where several people work on one project, each with their own Claude Code, Claude, ChatGPT or Cursor over MCP. A live office shows each session's current action and subagents, and an AI is stopped before its first edit to a file a teammate is changing. AGPL-3.0 |
| [agent-todo](https://github.com/koven2049/agent-todo) | 2 | Local-first ~3 MB desktop sticky note (Rust + Tauri) and shared `/sync-todo` skill for tracking project stages, completed items, and next steps across Claude Code, Codex, Cursor, Antigravity, OpenCode, Kimi, and ZCode. Incremental updates into local `board.json`/`board.md`, optional SSH two-machine sync, macOS/Windows/Ubuntu. No account, no cloud, no telemetry, MIT. |
| [Claude Session Visualizer](https://github.com/anaypaul/claude-session-visualizer) | 1 | Live visualization dashboard for Claude Code sessions with execution trees, token cost tracking, thinking trace exploration, and error debugging |
| [ThreadTote](https://github.com/lee259/ThreadTote) | 1 | Cross-platform desktop app + CLI/TUI (Rust + Tauri v2) for auto-sync with optional per-file `age` encryption and offline bundle migration of Claude Code and Codex sessions, Git workspaces, skills, memories, and configs across machines via your own Git repo, iCloud, or NAS — zero third-party cloud, preserves session IDs for direct resume. MIT |
| [claude-session-search](https://github.com/aleducode/cc-search) | 1 | Local full-text search for session history. Indexes prompts, responses, thinking, and tool output into SQLite FTS5; BM25 ranking, resume-from-search, zero dependencies, fully offline. `uvx claude-session-search` |
| [Rota](https://github.com/wiltodelta/rota) | 1 | Native macOS menu bar scheduler and session inbox for Claude Code, Codex, Grok Build, Antigravity, and shell commands. Supports interactive Claude Code sessions with computer use, Claude Desktop schedule import, mid-run steering, question cards, and a local `rota mcp` server. Swift + AppKit/SwiftUI, macOS 15+ (Apple silicon), Apache-2.0 |
| [AkiTTY](https://github.com/defai-digital/akitty) | 1 | Native macOS terminal by DEFAI with detachable local and SSH workspaces and an opt-in review sheet for supported Claude Code Bash permission requests. MIT. |
| [claude-code-notifier](https://github.com/saiso/claude-code-notifier) | 0 | Native macOS notifier for Claude Code. Swift + UserNotifications, custom Heroicons-derived icon (SF Symbols–free), click-through to your IDE (VS Code, Cursor, Windsurf, JetBrains, iTerm2, Terminal) via bundle ID swap, per-event sound labels, hardened inputs (allowlists, length caps, control-character stripping). Universal binary (arm64 + x86_64), macOS 12+, MIT |
| [CooCoo](https://github.com/zzunaid/coo-coo) | 0 | Native macOS menu bar companion for Claude Code -- 6 animated characters, floating widget, sound + notification alerts via Claude Code's hook system (not PTY parsing). Core alerting is local-only; anonymous Firebase Analytics events also sent. Swift/SwiftUI, MIT |
| [SlimePulse](https://github.com/waterdolphinkiller/slimepulse) | 0 | Lightweight (<10 MB) Tauri 2 + WebGL2 3D desktop pet and companion for Claude Code, Codex CLI, OpenCode, Gemini CLI, and Cursor. One-click `~/.claude/settings.json` hook installer, passive `~/.claude/projects/*.jsonl` token/spend watcher, dangerous-command `NEED_APPROVAL` alert (`rm -rf`, `git push --force`, `DROP TABLE`), multi-session mitosis, auto-stealth melt on Zoom/OBS screen shares, and zero-dependency stdio MCP server. macOS/Windows/Linux, zero telemetry, MIT |
| [voicehook-agent](https://github.com/voicehook-ai/voicehook-agent) | 0 | Zero-install CLI that lets Claude Code, Codex, or opencode join a voice call (WebRTC by default, HTTPS bridge as fallback when a proxy is set or WebRTC fails). Talk to running sessions and get spoken status instead of reading terminal output |
| [Coding Lights](https://github.com/xiaoxiao-builds/coding-lights) | 0 | Local macOS desktop traffic light for concurrent AI coding agents (Claude Code, Codex, Grok Build, Antigravity, OpenCode). Green while working, yellow with verified read receipts and approval persistence (`HTTP 409` stale-receipt guard), honest red on monitoring degradation, zero-content privacy, bilingual EN/ZH UI, and interactive browser demo. Tauri + Rust, Apache-2.0 |
| [SiteGoose Terminal](https://github.com/StevieC87/sitegoose-terminal) | 0 | Native Linux terminal (GTK + VTE) whose tabs show when Claude Code, Codex or any CLI agent is working or done, and when Claude Code needs you. Pop-up alerts, grid view, session branching. MIT |
| [Roodof](https://github.com/roodof/roodof) | 0 | Windows desktop app that reads local Claude Code and Codex logs and shows tokens by day, project and model, plus 5-hour and weekly quota pace. Free, MIT, no account, no model calls |
| [Trail](https://github.com/MikeChenWM/trail) | 0 | Shared work ledger for Claude Code, Codex, Cursor, Gemini CLI, and OpenCode. Launches no agents: agents record tasks, results, and SKILL.md workflows via the `trail` CLI and pause at human approval stages; decisions are recorded verbatim from chat, CLI, web, or macOS app. Self-hosted Docker/SQLite, local-only Mac app, or hosted cloud. CLI/core MIT, server/apps FSL-1.1-ALv2 |
| [Claude Sessions Tray](https://github.com/corentin-core/claude-sessions-tray) | 0 | GNOME/Linux tray listing all Claude Code sessions across every folder, with a per-session status dot (working, ready, idle, stuck). Full-text history search, per-day token usage by model and folder, desktop notifications; a companion GNOME Shell extension raises the right VSCode window under Wayland. MIT |
| [presence-for-claude](https://github.com/goncalooliveira03/presence-for-claude) | 0 | Discord Rich Presence for Claude Code on Windows. Shows the session's repo, branch, current activity and model. Async hooks, background daemon, zero dependencies. MIT |
| [Sum-Usage-Claude](https://github.com/ArcticFox2029/Sum-Usage-Claude) | 0 | Offline dashboard for what your Claude Code usage would have cost at API list prices, against what you actually paid. Reads the transcripts Claude Code already writes — no install, no package, no server: the build inlines the data so `index.html` opens straight from `file://`. Real billing cycles rather than calendar months, so the multiple is against the invoice you were sent. Deduplicates by `requestId` (48% of records were repeats), prices cache reads at 0.1× input separately, and buckets by local day instead of UTC. Thai and English. Python 3 stdlib only, MIT |
| [quota-dashboard-mcp](https://github.com/ryan-knowone/quota-dashboard-mcp) | 0 | MCP server + local web dashboard for real-time Claude Code Max, Kimi, and Z.ai subscription quota. Provider tokens are read from environment variables only and never persisted or transmitted anywhere except the provider APIs. Zero telemetry. Install: `npx -y quota-dashboard-mcp@latest` |
| [Abacat](https://github.com/koven2049/abacat) | 0 | Local-first token usage and cost tracking dashboard for Claude Code and Codex. Multi-device ledger, cache hit-rate analytics, MCP retry and output-size inspection, and mobile widgets. No telemetry, MIT. |
| [banjang](https://github.com/hoofy-lab/banjang) | 0 | Node.js CLI that spreads coding jobs across Claude Code, Codex CLI, Gemini CLI, Ollama and aider by the time and quota left in each usage window, and can ask idle Claude Code sessions for a handoff before clearing them (auto-clear is Windows only). No installs or scheduled tasks. MIT |
| [Mizar](https://github.com/Przemotar/mizar) | 0 | Desktop app for several Claude Code sessions side by side. Marks which one is waiting and for how long, turns questions and permission prompts into cards, shows how long each prompt cache lasts, and keeps the real terminal one click away. Windows installer, macOS and Linux from source. No telemetry, MIT |
| [Prowess](https://github.com/fabwaseem/prowess) | 0 | Desktop app and CLI (Windows, macOS, Linux) for the skills, MCP servers and plugins of Claude Code and 29 more agents -- add once for several agents, safety check before install, undo for skills and servers |
| [ctrl](https://ctrl.bulletproof.sh) | — | Pixel-art office that visualizes AI coding agents (Claude Code, Codex, Gemini) working in real time. Standalone web app + daemon, relay sharing for remote access, multi-agent support |
| [Onepilot](https://onepilotapp.com) | — | iOS app for running Claude Code, Codex, and other coding agents on remote servers via SSH from your phone. Full terminal emulator with SwiftTerm, agent session management, mobile access to dev machines |
| [Valo](https://getvalo.dev) | — | Desktop workspace for Claude Code, Codex, Gemini, Cursor and GLM on Windows/macOS/Linux. Encrypted vault the agent uses without seeing keys, per-tool permissions and Guards, cross-chat orchestration, ValoLink across machines, phone access via Telegram. Closed source, free plan |
| [Tokens 4 Breakfast](https://www.tokens4breakfast.app) | — | Menu bar tracker for token usage, spend, subscriptions & Claude Code rate-limit pressure across 8 providers (Claude Code, OpenAI, Cursor, Copilot, Gemini, DeepSeek, Mistral, OpenRouter). Get Claude Code usage insights per project and per model. Local-first, private, offline, no login, no cloud, no subscriptions |
| [Skim](https://skim.md) | — | Free, open-source browser extension (Chrome/Firefox) that live-renders the markdown files Claude Code writes (plans, reports) right in the browser, with a Copy-for-AI button to send the rendered doc back into your next prompt. |
| [Runnock](https://runnock.com) | — | macOS notch status island for Claude Code, Codex and 13 more agents. Approve tool calls and answer questions from the notch, live transcript, per-turn change summary, usage-limit alerts. Free for Claude Code and Codex |
| [Presto](https://prestopanel.com) | — | Native macOS panel for Claude Code. Type a few letters to find and resume any chat, answer chats waiting on a permission without opening them, and keep several accounts in one list with each one's 5-hour and weekly limits. Paid ($29 once), 14-day free trial |
| [Orbtile](https://orbtile.com/guides/claude-code-keypad) | — | Standalone status pad for Claude Code and Codex on a Mac or Windows PC. Drives a Logitech MX Creative Keypad over USB without Logi Options+ or an Elgato Stream Deck MK.2 over USB (other Stream Deck models are experimental), or uses an iPhone or Android phone to show live session states and answer local approvals and multiple-choice questions |
| [NotiFerry](https://notiferry.com/claude-code-notifications-on-iphone) | — | Sandboxed macOS menu-bar app that forwards Notification Center alerts from Claude Code, Codex, Cursor, and other Mac apps to your iPhone and Apple Watch via ntfy (ntfy.sh or self-hosted). Folds five or more queued alerts from one app when delivery is at least 30 seconds behind, and drops alerts older than 10 minutes. Read-only single-folder access (no Full Disk Access), 3 privacy modes, and a 7-day trial (after confirming a test notification) + one-time €9.99 license. `brew install --cask n2ctech/tap/notiferry` |
| [Mobile SSH](https://mobile-ssh.github.io/) | — | Android & iOS SSH/SFTP/terminal client for running remote AI coding agents from your phone. Includes agent attention alerts over active SSH sessions, a multi-server tmux session manager, Eternal Terminal transport, and multi-address LAN/VPN roaming |
| [Layerwise](https://layerwise.app/claude-code-gui) | — | Desktop app for macOS, Windows and Linux that runs the Claude Code installed on your computer, on your Claude plan, with a live preview of the app it builds. Loads your CLAUDE.md, skills and MCP servers, gives every project a database, sign-in, email, storage and logs, and publishes it to the web in 1 click. Free plan available. |
| [Foxpit](https://foxpit.dev) | — | Desktop app (Windows, macOS, Linux) that runs Claude Code, Codex and OpenCode as one team in real terminals. A lead agent splits the task, each agent can get its own git worktree, shared project memory, live status in a 3D office, and resume after usage limits. Agent events stay on 127.0.0.1 and there is no telemetry; sign-in and update checks go online. Paid, 3 days free without a card |
| [Cawide](https://cawide.dev) | — | Native iPhone app and open source CLI to run Claude Code on your computer and control it from your phone with a real 120 Hz terminal, one-tap approvals, and git diff review. |
| [AgentGrid](https://agentgrid.sh) | — | Infinite zoomable canvas desktop app (Electron, macOS/Linux/Windows) for orchestrating multiple Claude Code agents in parallel. A master orchestrator pane spawns role-based workers (builder, QA, reviewer) over an MCP tool surface, each in its own git worktree. Integrated terminals and Playwright-driven browser panes live on the same canvas. Also runs the OpenAI Codex SDK. Free tier available |
| [Shabash](https://shabash.tech) | — | Free Mac app that lists every Claude Code, Codex and Cursor session, waiting ones first, and gives each agent your team's standards. |
| [Bolt](https://github.com/anascherif/bolt) | 1 | Windows hotkey and Claude Code Ctrl+G editor that turns a rough prompt into a structured one without adding requirements; lists every change and replaces secrets with placeholders |
| [Kanban Pro](https://goodguyapps.com/) | — | Free, closed-source, local-first Markdown project manager for macOS, Windows and Linux. Every ticket is a Markdown file; per-ticket terminals run Claude Code, Codex and other agent CLIs, columns can hand a card to an agent and move it on when the agent finishes (Plan → Build → Review), and a bundled `kp` CLI and MCP server work the same board. No account |
| [Pocket Screen](https://lp.toybird.com/en/pocket-screen/) | — | macOS utility by Toybird Labs. Its AI Monitor keeps selected Claude Code and Codex conversations visible in resizable, always-on-top Reference Views, helping users follow agent progress and notice when input is needed while working in other apps. Read-only views; replies are made in the original app. Free to try, with optional lifetime or monthly upgrades. |

---

## Ecosystem

Notable projects, directories, and resources across the Claude Code ecosystem. GitHub projects are ordered by stars; entries without a GitHub repository follow. Star counts are from December 20, 2026.

| Name | Stars | Description |
|------|-------|-------------|
| [cc-switch](https://github.com/farion1231/cc-switch) | 162,704 | Cross-platform desktop All-in-One assistant for Claude Code, Codex, OpenCode, and Gemini CLI |
| [claude-mem](https://github.com/thedotmack/claude-mem) | 123,533 | Auto-captures everything Claude does, compresses with AI, injects context into future sessions. #1 trending GitHub Feb 2026 |
| [Understand-Anything](https://github.com/Lum1104/Understand-Anything) | 97,137 | Turns any codebase into an interactive knowledge graph for exploration |
| [Hindsight](https://github.com/vectorize-io/hindsight) | 75,291 | State-of-the-art long-term memory for AI agents by Vectorize. Biomimetic retain/recall/reflect with 4 parallel retrieval strategies. Self-hosted or cloud, MIT-licensed. [Claude Code integration](https://hindsight.vectorize.io/integrations) |
| [LiteLLM](https://github.com/BerriAI/litellm) | 65,371 | Open-source AI Gateway (MIT core, optional Rust core) to route Claude Code across Bedrock, Vertex, Azure, and 140+ providers with virtual keys, budgets, and guardrails |
| [wshobson/agents](https://github.com/wshobson/agents) | 43,971 | 112 specialized agents, 16 orchestrators, 146 skills, 79 tools in 72 focused plugins |
| [oh-my-claudecode](https://github.com/Yeachan-Heo/oh-my-claudecode) | 41,402 | Teams-first multi-agent orchestration with 19 specialized agents and 28 skills |
| [claude-code-router](https://github.com/musistudio/claude-code-router) | 38,648 | Use Claude Code as coding infrastructure foundation with custom model routing and interaction |
| [claude-code-templates](https://github.com/davila7/claude-code-templates) | 35,138 | CLI tool for configuring and monitoring Claude Code projects and workflows |
| [serena](https://github.com/oraios/serena) | 32,393 | Semantic retrieval and editing MCP server for coding agents -- code-aware search and navigation |
| [claude-skills](https://github.com/alirezarezvani/claude-skills) | 31,454 | 192 skills across 9 domains with 254 Python automation tools |
| [claude-hud](https://github.com/jarrodwatts/claude-hud) | 29,424 | Plugin showing context usage, active tools, running agents, todo progress in a HUD overlay |
| [planning-with-files](https://github.com/OthmanAdi/planning-with-files) | 28,690 | Manus-style persistent markdown planning skill for structured project management |
| [awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents) | 27,426 | 100+ specialized Claude Code subagents organized by domain |
| [SuperClaude](https://github.com/SuperClaude-Org/SuperClaude_Framework) | 24,019 | Config framework with specialized commands, cognitive personas, and dev methodologies |
| [n8n-mcp](https://github.com/czlonkowski/n8n-mcp) | 23,434 | MCP for Claude Code to build and manage n8n automation workflows |
| [ccusage](https://github.com/ryoppippi/ccusage) | 19,986 | CLI for analyzing Claude Code usage from local JSONL files. Offline mode, zero API calls needed |
| [claude-code-system-prompts](https://github.com/Piebald-AI/claude-code-system-prompts) | 13,361 | Extracted system prompts from Claude Code, updated for each release |
| [claude-context](https://github.com/zilliztech/claude-context) | 12,790 | Semantic code search MCP by Zilliz -- hybrid BM25 + vector search, ~40% token reduction |
| [ccpm](https://github.com/automazeio/ccpm) | 8,518 | Project management with GitHub Issues + Git worktrees for parallel agent execution |
| [n8n-skills](https://github.com/czlonkowski/n8n-skills) | 6,823 | Skills for building production-ready n8n workflows |
| [peon-ping](https://github.com/PeonPing/peon-ping) | 5,139 | Warcraft III Peon voice notifications for Claude Code and other agents |
| [claude-hooks-mastery](https://github.com/disler/claude-code-hooks-mastery) | 4,015 | Complete mastery guide for Claude Code hooks with production-ready scripts |
| [claude-supermemory](https://github.com/supermemoryai/claude-supermemory) | 2,813 | Persistent memory across sessions using Supermemory |
| [myclaude](https://github.com/stellarlinkco/myclaude) | 2,751 | Multi-agent orchestration routing to Claude Code, Codex, Gemini, and OpenCode |
| [Concord MCP](https://github.com/Get-Concord-AI/concord-mcp) | 2,302 | Cross-harness messaging and shared task state for Claude Code, Codex, Cursor, Gemini CLI, and Grok Build via MCP. npm: `@concord-ai/concord-mcp`. MIT |
| [caliber](https://github.com/caliber-ai-org/ai-setup) | 1,330 | CLI that fingerprints projects and generates AI agent configs (CLAUDE.md, skills, AGENTS.md). Scores quality, auto-refreshes, supports Claude Code + Cursor + Codex |
| [claude-code-mcp](https://github.com/steipete/claude-code-mcp) | 1,315 | Run Claude Code as a one-shot MCP server -- an agent in your agent |
| [ccmanager](https://github.com/kbwo/ccmanager) | 1,291 | Session manager supporting 8 coding agents with smart auto-approval |
| [OrcaReplay](https://github.com/Continuum-AI-Corp/OrcaReplay) | 1,242 | Records a Claude Code run below the harness — model traffic, shell exit codes, per-turn file changes and MCP calls on one timeline — then replays it offline with the network off, or forks it from a checkpoint onto another model. |
| [Prismor](https://github.com/PrismorSec/prismor) | 1,225 | Runtime security hooks for Claude Code: checks tool calls against policy, blocks destructive commands, optionally cloaks secrets so they stay out of the model's context, and records an audit trail |
| [Agent Sessions](https://github.com/jazzyalex/agent-sessions) | 975 | Local-first macOS app to search and browse local sessions from Claude Code, Codex, OpenCode, Cursor, GitHub Copilot CLI, Antigravity, Hermes, OpenClaw, and other agents. Resume supported CLI sessions. OpenClaw is browse-only. Quota Meter tracks live per-session burn for Claude Code and Codex and estimated burn for Antigravity CLI. |
| [AI-Driven Dev](https://github.com/ai-driven-dev/framework) | 612 | AI-Driven Development framework that helps engineering teams go from idea to draft pull request. It applies harness engineering to carry project context and standardize delivery across AI coding tools in new and legacy codebases. |
| [claude-auto-retry](https://github.com/cheapestinference/claude-auto-retry) | 397 | Auto-resumes Claude Code when it hits usage limits or API overload (529/5xx) — parses the printed reset time, waits, and continues the session in tmux. Exponential backoff, zero dependencies |
| [cog](https://github.com/marciopuga/cog) | 376 | Cognitive architecture for Claude Code -- persistent memory, self-reflection, and foresight via plain-text conventions. Zero dependencies, just CLAUDE.md + markdown files |
| [Claudoscope](https://github.com/cordwainersmith/claudoscope) | 283 | Native macOS menu bar app for Claude Code session analytics. Token/cost tracking, full-text search, real-time secret detection, config health linting (44 rules). Reads local JSONL files, fully offline, zero telemetry. Swift/SwiftUI, Homebrew install |
| [skills-manager](https://github.com/shenysun/skills-manager) | 225 | Local hub CLI for Claude Code / Cursor / Codex skills — install, `audit security --strict`, overlap/description lint, `trigger test --fixtures` for CI. `npx skills-manager-cli` |
| [aisw](https://github.com/burakdede/aisw) | 173 | Switch Claude Code, Codex CLI, Gemini CLI and Antigravity CLI accounts with named profiles in one command. Docs: [aiswitcher.dev](https://aiswitcher.dev). MIT |
| [AIRIS MCP Gateway](https://github.com/agiletec-inc/airis-mcp-gateway) | 170 | Docker-based MCP multiplexer that aggregates 60+ tools behind 7 meta-tools, reducing context token usage by 97%. One command to start, auto-enables servers on demand |
| [GAAI Framework](https://github.com/Fr-e-d/GAAI-framework) | 164 | Drop-in governance layer (.gaai/ folder) -- backlog authorization, cross-session memory, decision tracking, QA gates, autonomous delivery daemon. Claude Code + Cursor + Codex CLI + Gemini CLI |
| [agenttrace](https://github.com/luoyuctl/agenttrace) | 162 | TUI observability for Claude Code, Codex CLI, Gemini CLI, Aider, Cursor exports, and more. Tracks cost, tokens, tool failures, latency, anomalies, health, diffs, and CI gates from local session logs |
| [Hexis](https://github.com/Bevel-Software/Hexis) | 141 | Git-backed platform for skills, tools, and context for AI agents. |
| [cc-statistics](https://github.com/androidZzT/cc-statistics) | 116 | Three-in-one Claude Code stats: CLI + Web + native macOS SwiftUI panel. Token costs, code changes by language, efficiency scoring, weekly reports. Supports Codex and Cursor too |
| [spartan-ai-toolkit](https://github.com/spartan-stratos/spartan-ai-toolkit) | 113 | Engineering discipline layer for Claude Code -- 67 slash commands, 20 coding rules, 27 skills, 9 agents, quality gates between every step. 8 stack profiles (Go, Python, Java, Kotlin, React, etc.), agent memory across sessions. Install: `npx @c0x12c/spartan-ai-toolkit@latest --local` |
| [AgenTopology](https://github.com/agentopology/agentopology) | 107 | Declarative language and CLI for multi-agent orchestration -- define agents, flows, gates, hooks, group chats in one `.at` file, scaffold to 7 platforms, interactive visualizer. Apache 2.0 |
| [nylas/cli](https://github.com/nylas/cli) | 86 | Email, calendar, and contacts CLI for Claude Code. Built-in MCP server with 16 tools across Gmail, Outlook, Exchange, Yahoo, iCloud, and IMAP. One-line install: `nylas mcp install`. Works with Claude Code, Cursor, Codex, and Windsurf. Docs: https://cli.nylas.com |
| [brood-box](https://github.com/stacklok/brood-box) | 82 | Run AI coding agents (Claude Code, Codex, OpenCode) inside hardware-isolated microVMs with snapshot isolation, egress control, and MCP authorization |
| [Code Insights](https://github.com/melagiri/code-insights) | 80 | Local-first CLI and dashboard for analyzing AI coding sessions from Claude Code, Cursor, Codex CLI, Copilot CLI, and VS Code Copilot. SQLite-backed with terminal analytics, browser dashboard, and LLM-powered insights |
| [LWC](https://github.com/JanYork/llm-wiki-cli) | 75 | Source-grounded proactive project memory for Claude Code and other coding agents. Immutable sources, citations, provenance, and atomic changesets; SQLite/FTS5 recall, optional document/code graphs, lifecycle hooks, and a bounded one-tool MCP interface. Apache-2.0 |
| [skillreaper](https://github.com/thousandflowers/skillreaper) | 71 | Reads real session transcripts (`~/.claude/projects/*.jsonl` and equivalents) to find skills, MCP servers, and agents that were loaded but never fired, then safely quarantines them. Supports Claude Code, Codex, Hermes, OpenCode, Cursor, and OpenClaw. Zero telemetry, single static Go binary, Homebrew + npm. MIT |
| [zclean](https://github.com/TheStack-ai/zclean) | 69 | AI coding runtime hygiene for Claude Code, Codex, Cursor, Windsurf, MCP servers, and local dev caches. Dry-run first, zero dependencies, published as `@thestackai/zclean` |
| [LynxPrompt](https://github.com/GeiserX/LynxPrompt) | 64 | Open-source platform for managing AI coding agent configs (CLAUDE.md, AGENTS.md, .cursorrules, copilot-instructions.md). Web marketplace, CLI, VS Code extension, self-hostable via Docker/Helm with federation support |
| [healthcare-agents](https://github.com/ajhcs/healthcare-agents) | 57 | 51 specialized healthcare administration agents with MHA-level expertise across 10 divisions -- revenue cycle, compliance, quality, clinical ops, payer relations, health IT, and more |
| [faf-cli](https://github.com/Wolfe-Jam/faf-cli) | 48 | The package.json for AI context. IANA-registered `.faf` format — init, score, bi-sync with `CLAUDE.md`, export to AGENTS.md, GEMINI.md, .cursorrules. Built with Bun. |
| [ccstory](https://github.com/atomchung/ccstory) | 43 | Sibling to ccusage. Turns local Claude Code JSONL logs into a categorized weekly recap — active hours, costs, per-bucket narrative. `pipx install ccstory && ccstory week`. MIT, Python, zero telemetry. |
| [openclaw-self-healing](https://github.com/Ramsbaby/openclaw-self-healing) | 40 | 4-tier autonomous crash recovery for Claude Code and any service — 64% auto-resolved, LLM-agnostic (Claude/GPT-4/Gemini/Ollama), Prometheus metrics |
| [vibe-replay](https://github.com/tuo-lei/vibe-replay) | 40 | Turn AI coding sessions into shareable, interactive HTML replays with animated playback, insights, and PR integration. Supports Claude Code and Cursor. [Website](https://vibe-replay.com) |
| [Mneme HQ](https://github.com/MnemeHQ/mneme) | 36 | Engineering governance for AI coding agents -- injects architectural decisions and standards into context and validates AI-generated code against them before it lands. Claude Code + Cursor |
| [Grafema](https://github.com/Disentinel/grafema) | 35 | Semantic code graph MCP server for AI coding agents. Indexes codebases into typed graphs (functions/types/modules as nodes; CALLS/IMPORTS/DATAFLOW edges) with 40+ tools for call-chain tracing, data-flow analysis, and semantic code search. stdio transport. `npm install -g grafema` |
| [mcp-doctor](https://github.com/vishalhabib99/mcp-doctor) | 35 | Finds which MCP servers installed in Claude Code (including plugin servers) and six other apps fail to start, with the cause and a fix; it lists tools but never calls one. Also scans MCP server source code for defects. Run: `uvx mcp-server-lint@latest checkup`. MIT |
| [airgap](https://github.com/dhruvil-codes/airgap) | 34 | Open-source Rust MCP server (MIT/Apache-2.0) that runs untrusted installs, builds, local patches, and GitHub PRs in disposable Linux microVMs (GMI Cloud AgentBox v2 or E2B Firecracker) or in local Docker containers (which share the host kernel and do not provide microVM isolation), with prompt-injection scanning, dependency manifest auditing, canary honeytokens, and local secret redaction. Requires `GMI_AGENTBOX_API_KEY` for cloud sandboxes (or `E2B_API_KEY` / local Docker). Install: `npx -y airgap-mcp setup --yes` |
| [agents-md-cookbook](https://github.com/Taiizor/agents-md-cookbook) | 33 | Tool-agnostic AGENTS.md authoring kit — 15 stack-specific templates, a tool compatibility matrix, a CLI + GitHub Action linter (`agents-md-lint`), and a migrator (`agents-md-migrate`) from .cursorrules/CLAUDE.md/Copilot/Windsurf/Cline/Aider. Zero-config, MIT. `npx agents-md-lint` |
| [claude-bulkhead](https://github.com/dooly6276/claude-bulkhead) | 33 | Hooks for machines running several Claude Code sessions. They know which session owns each process, port and git tree, and block `rm -rf` on an empty variable, `pkill node` on another session's dev server, and `git add -A` over another session's edits. macOS, Linux and Windows, zero dependencies, MIT |
| [claude-starter-kit](https://github.com/awrshift/claude-starter-kit) | 33 | Ready-to-use project structure with persistent memory, session continuity, hooks, and 3 bundled skills (Gemini, Brainstorm, Design) |
| [CCM](https://github.com/dr5hn/ccm) | 30 | Power-user toolkit for Claude Code — multi-account management with project bindings, session cleanup, environment snapshots, permissions audit, health diagnostics. Single bash script, no runtime dependencies beyond bash 4.4+ and jq. |
| [Selvedge](https://github.com/masondelan/selvedge) | 30 | Local MCP server that captures the *why* behind every change Claude Code makes — and with `prior_attempts` (v0.3.7) the agent reads prior reasoning before it edits. Seven tools (`log_change`, `diff`, `blame`, `history`, `changeset`, `search`, `prior_attempts`). Local SQLite, MIT, `pip install selvedge`. |
| [Solo Orchestrator](https://github.com/kraulerson/solo-orchestrator) | 29 | Phase-gated development methodology for building production-quality applications with Claude Code. One-command setup generates CLAUDE.md, CI/CD pipelines, pre-commit hooks, and security tooling. Auto-discovers new platforms and languages from the filesystem. Includes enterprise governance, intake wizard, and adversarial evaluation prompts. |
| [systemprompt-template](https://github.com/systempromptio/systemprompt-template) | 29 | Governance infrastructure for Claude Code. Single compiled Rust binary that authenticates, authorises, rate-limits, logs, and attributes costs for every AI interaction before it reaches a tool or database. Self-hosted, air-gap capable, MCP + A2A compatible. BSL-1.1 |
| [SpecLock](https://github.com/sgroy10/speclock) | 27 | AI Constraint Engine for Claude Code — enforces CLAUDE.md, .cursorrules, AGENTS.md as pre-commit law. Catches euphemisms, temporal evasion, synonym substitution, compound violations. 51 MCP tools, 1,009 tests, on Official MCP Registry. `npx speclock protect` |
| [Tree Ring Memory](https://github.com/TerminallyLazy/Tree-Ring-Memory) | 24 | Framework-agnostic, local-first memory lifecycle for AI agents. Rust CLI/TUI with SQLite/FTS recall, audit, explicit forgetting/redaction, deterministic consolidation, DOX/Revolve adapters, and discovery notes for Claude Code, Codex, Agent Zero, OpenCode, and more |
| [operator-kit](https://github.com/wrg32786/operator-kit) | 22 | Five-agent Claude Code starter kit -- Iris (design), Lyra (build), Echo (scout), Newton (research), Hypatia (critic) -- with a context-loading hook and single-command install. MIT |
| [Claude Code AWS Gateway](https://github.com/antkawam/claude-code-aws-gateway) | 21 | Self-hosted API gateway that routes Claude Code through Amazon Bedrock with team API keys, budgets, rate limits, OIDC SSO, SCIM provisioning, and an admin portal for analytics |
| [PRISM](https://github.com/jakeefr/prism) | 21 | Session intelligence for Claude Code — reads ~/.claude/projects/ JSONL to surface token waste, CLAUDE.md adherence failures, and attention curve degradation. Generates diff-format CLAUDE.md recommendations. Read-only, zero telemetry |
| [Cosmosmith](https://github.com/devnomad-byte/cosmosmith) | 21 | Multi-agent project governance initializer. Generates AGENTS.md, task.md, proposal/design templates, and adapters for Claude Code, Cursor, Copilot, OpenCode, and Trae via `npx cosmosmith@latest init --all` |
| [claude-skins](https://github.com/basicScandal/claude-skins) | 20 | 9 custom visual themes for Claude Code — terminal colors, ASCII art banners, personality voices, status lines, and tool sounds. One-command install, pure bash engine. |
| [tokenhabit](https://github.com/epoko77-ai/tokenhabit) | 20 | Scans your Claude Code logs for token-wasting *habits* and ranks them, each with a copy-paste fix, plus an A–F Waste Score. Diagnosis complement to ccusage. Offline, zero LLM calls |
| [Proxy Workbench](https://github.com/DavidVoitenko/proxy-workbench) | 20 | Desktop app, CLI and local API (MIT) that collects HTTP/SOCKS proxies from 100+ public lists or your own file, checks each one with a real request to your target site and serves the working ones on one rotating local port. Ships a local stdio MCP server (18 tools, read-only by default) so Claude Code can read pool, gateway and job status; [setup](https://github.com/DavidVoitenko/proxy-workbench/blob/main/docs/mcp-status.md) |
| [Lians](https://github.com/Lians-ai/Lians) | 19 | Local-first MCP memory for Claude Code and other agents. SQLite-backed cross-session recall, point-in-time queries, inspect/correct/delete tools. Apache-2.0. `uvx --from 'lians-sdk[mcp]' lians-mcp` |
| [git-parsec](https://github.com/erishforG/git-parsec) | 16 | Git worktree lifecycle manager — gives each AI agent an isolated workspace tied to issue tickets (Jira, GitHub Issues, GitLab). No index.lock conflicts in parallel workflows |
| [ap (agent-primitives)](https://github.com/xgbtxy/ap) | 16 | Rust CLI and MCP server (`ap mcp`) for Tree-sitter AST code mapping, symbol-level reads and edits, output filtering, SQLite memory, and session handoff. MIT licensed. |
| [Wiggum CLI](https://github.com/federiconeri/wiggum-cli) | 16 | Open-source AI agent that scans codebases (80+ tech), generates specs through AI interviews, and runs autonomous Ralph loops via Claude Code or Codex. Agent mode ships GitHub issues end-to-end with priority-aware scheduling and auto-merge |
| [RigLock](https://github.com/Wilson1030/RigLock) | 16 | Local-first guardrail and 8-tier orchestration CLI for Claude Code, Codex CLI, Grok, and Orca. Blocks self-approved dispatches with cold-start verification and runs 0-token staged checks without forcing Git hooks. MIT. |
| [codachi](https://github.com/vincent-k2026/codachi) | 15 | Tamagotchi-style statusline pet that grows with context usage, shows cache hit rate and burn speed |
| [Pluribus](https://github.com/caioribeiroclw-pixel/pluribus) | 15 | Privacy-safe context evidence CLI for AI coding agents. Audits and syncs CLAUDE.md, AGENTS.md, Copilot, Cursor, Windsurf, Continue, Zed, Bob and related context surfaces; emits receipts for what was installed, visible, loaded, invoked, deferred, stale or unused without logging raw prompts/code. npm: `pluribus-context` |
| [agent-runbook](https://github.com/KnoxOps/agent-runbook) | 15 | Python CLI that compiles contract-based YAML runbooks into SKILL.md files for Claude Code and Codex agents. Define multi-step workflows with loops, branching, parallelism, and checkpoint-based resume — file-based state passing keeps context clean between steps. `pip install git+https://github.com/KnoxOps/agent-runbook.git` |
| [agent-dotfiles](https://github.com/saqibameen/agent-dotfiles) | 14 | Write AI coding rules once, sync to every agent. Supports Command Code, Claude Code, Cursor, Copilot, Codex, OpenCode. |
| [openclaw-memorybox](https://github.com/Ramsbaby/openclaw-memorybox) | 10 | Memory hygiene CLI for Claude Code — prevents context overflow crashes, 83% MEMORY.md size reduction, zero dependencies |
| [cc-hud](https://github.com/WaterTian/cc-hud) | 10 | Compact single-line Claude Code statusline -- model, context usage (1/8-char progress bar), active subagents, 5h/7d rate-limit countdowns. Pure Node.js, zero deps, Windows-safe. |
| [openflow](https://github.com/surlymochan/openflow) | 10 | Executable delivery workflows for Claude Code, Codex, and Cursor — YAML phases with code-enforced red/green TDD proof gates via the xflow CLI. Published on npm with SWE-bench Verified results. |
| [Context-OS](https://github.com/sravan27/context-os) | 10 | Public repo scanner and GitHub Action gate for coding-agent context bloat across Claude Code, Codex, Cursor, and OpenCode |
| [Cortex](https://github.com/SKULLFIRE07/cortex-memory) | 9 | Persistent AI memory for coding assistants. Auto-captures decisions, patterns, and context across sessions. VSCode extension + CLI + MCP server. Free |
| [StackX](https://github.com/nisarg1212/StackX) | 8 | 📇 - Local-first CLI (`npx stackx doctor`) to audit MCP token overhead, detect rule drift in `CLAUDE.md`/`.cursorrules`/`AGENTS.md`, scan `mcp.json` for leaked secrets, switch MCP profiles, and sync editor configs. |
| [cc-agents-md](https://github.com/GeiserX/cc-agents-md) | 8 | CLI tool and SessionStart hook that loads AGENTS.md files into Claude Code sessions. Walks from CWD to git root, inlines small files, emits read instructions for large ones. Supports mid-session reload, context preservation, custom patterns, and stat-based caching. GPL-3.0 |
| [claude-kit](https://github.com/luiseiman/claude-kit) | 8 | Configuration factory for Claude Code -- 13 composable stacks, 6 agents, audit scoring, practices pipeline. Bootstraps and maintains .claude/ across projects |
| [CtxWise](https://github.com/FramY2/ctxwise) | 8 | CLI and GitHub Action that estimates startup-context tokens from CLAUDE.md, AGENTS.md, Cursor rules, and MCP tool schemas, checks them against a token budget, and scans these files for leaked secrets and prompt-injection patterns. npm: `@framy2/ctxwise`. Apache-2.0 |
| [NeoCore](https://github.com/VincentPorquet777/neocore) | 8 | One local SQLite memory shared by Claude Code, Codex, Cursor, Gemini CLI, Copilot CLI and Hermes via hooks and MCP. Recall makes no LLM calls and quotes past messages verbatim with date and source. Apache-2.0 |
| [dayan-enterprise-ai-skills](https://github.com/Kosmoray/dayan-enterprise-ai-skills) | 8 | Chinese-language enterprise workflow skills for contract review, bidding, RAG, and ERP order-change checks. MIT |
| [claude-memory-bridge](https://github.com/LewenW/claude-memory-bridge) | 7 | Cross-project memory sharing via namespaces. Adds a shared layer between global and project-scoped memory so projects selectively share knowledge. MCP server, no database |
| [gemini-claude-bridge](https://github.com/weijiafu14/gemini-claude-bridge) | 7 | Gemini-to-Claude protocol converter for using Gemini models as Claude Code backend. Fixes 3 LiteLLM bugs |
| [context-hygiene](https://github.com/epoko77-ai/context-hygiene) | 7 | Read-only Turn-1 context X-ray & 1-command rollback for Claude Code, Codex CLI, and Antigravity. Audits 0-call global skills/agents, heavy plugins, 0-call MCP connectors, and O(N^2) sessions; archives safely with symlink protection; non-blocking H9-01 boundary hook (`calls >= 150` or `ctx >= 350K`). Zero deps, zero LLM calls, MIT. `uvx --from git+https://github.com/epoko77-ai/context-hygiene.git context-hygiene scan --days 30` |
| [unity-ai-agent-rules](https://github.com/scoyoc5/unity-ai-agent-rules) | 6 | Rules + AGENTS.md for Claude Code and Cursor in Unity projects. Stops missing `using` lines, made-up APIs, and Unity 6 vs 2022 LTS API mixups. MIT |
| [getburnd](https://github.com/garvitsurana271/burnd) | 5 | Local-first cost-control CLI. Reads `~/.claude/projects/*.jsonl`, finds 8 cost leak patterns, prints savings estimates, generates shareable report URL. MIT |
| [claude-token-lens](https://github.com/wassimbensalem/claude-token-lens) | 5 | Real-time token attribution from local Claude Code JSONL sessions — see which tool, agent, MCP server, or skill is burning your quota. Live Ink dashboard, burn rate, ETA, 5h + 7-day tracking, zero telemetry. `npm install -g claude-token-lens` |
| [computer-use-mini](https://github.com/joenayer/computer-use-mini) | 5 | Single ~8 MB zero-`unsafe` Rust MCP server (21 tools, <5k schema tokens) giving Claude Code signed-in Chrome, shell/PTY, filesystem, and desktop automation (via optional `cua-driver` HTTP service) over Streamable HTTP on Windows/Linux/macOS. MIT / Apache-2.0. |
| [RepoGuard](https://github.com/taylormatematica-beep/repoguard) | 5 | Architecture and security diagnostics for AI-assisted codebases, with CLI, pull request review, and MCP integrations. MCP: `npx -y repoguard-rules@1.7.1 mcp` |
| [paco-framework](https://github.com/PenguinAlleyApps/paco-framework) | 4 | Markdown-first multi-agent OS for Claude Code. Coordinates 3-16 specialized AI agents (Engineering, QA, Growth, Finance) with file-based dispatch, institutional memory, CEO Gate approval, and 24/7 scheduling. No Python required. MIT |
| [openclaw-self-evolving](https://github.com/Ramsbaby/openclaw-self-evolving) | 4 | Weekly self-improvement pipeline — scans Claude Code logs, proposes CLAUDE.md/AGENTS.md rule changes, zero API cost |
| [P2PA](https://github.com/SanjoyDat1/P2PA) | 4 | Serverless P2P context sync for local AI agents (Cursor, Claude Code, Claude Desktop) over Hyperswarm. Ed25519 peer authentication (allowlist, no server trust), RFC 6902 JSON Patch diffs, versioned conflict detection, Markdown audit trail attributed per peer. `npm install -g p2pa` |
| [AgentsInFlow](https://github.com/hhammoud/AgentsInFlow) | 4 | Self-hosted desktop workspace for governed AI development — run Claude Code, Codex, Cursor, OpenCode in isolated runtimes with persistent memory, ticket-driven orchestration, git worktrees per execution, browser bridge, 28 diagram types, session forking. Free early access, no sign-up. Electron (macOS/Windows) |
| [ccs](https://github.com/Ike-li/ccs) | 4 | Tiny Claude Code provider switcher for Anthropic-compatible endpoints. Homebrew install, DeepSeek/OpenRouter presets, `ccs doctor`, no proxy or daemon. |
| [workkit](https://github.com/ITW-Creative-Works/workkit) | 4 | Claude Code plugin that runs GitHub Issues as the work pipeline. Issue labels track each task from spec to build, QA and done; a manager agent dispatches scout, worker and verifier subagents, and guard hooks enforce tests and commit rules. Install: `/plugin marketplace add ITW-Creative-Works/workkit` |
| [rulereceipt](https://github.com/rulereceipt/rulereceipt) | 4 | Reads a Claude Code session transcript from local `~/.claude/projects/*.jsonl` and checks it against the project's CLAUDE.md / AGENTS.md — reports per rule whether it was followed, broken, or could not be determined mechanically, each with quoted evidence. Local, no network calls by default. `npx rulereceipt check` |
| [claude-lb](https://github.com/softkleenex/claude-lb) | 4 | Self-hosted gateway for pooling Claude subscriptions and Anthropic API keys behind one endpoint. Prefix-hash prompt-cache affinity with per-model savings math, 5h/7d unified quota pacing, isolated native `claude` CLI transport, and a built-in React dashboard. MIT. `uvx claude-lb demo` |
| [WaitPerk](https://github.com/sammpentz-commits/waitperk-client) | 4 | Sponsored status line for Claude Code. One sponsor message renders in the status bar and developers are paid for the verified time it is on screen, with sponsor payments split 50/50 with the developer pool. Single-file stdlib-only Python client, Ed25519-signed self-updates, byte-exact uninstall. Source-available at the linked repo; live numbers at waitperk.com |
| [claude-overlay](https://github.com/mzmmoazam/claude-overlay) | 3 | CLI for managing Claude Code project configs across custom providers (Databricks, Bedrock, OpenRouter, LiteLLM, Cloudflare). Overlay merge/remove, MCP web search setup, multi-provider switching, team config export/import |
| [keenable-claude-plugin](https://github.com/keenableai/keenable-claude-plugin) | 3 | Web search and page fetch for Claude Code from Keenable, an independent web index built for agents. MCP server (`https://api.keenable.ai/mcp`) plus a web lookup skill; 100K free requests/month |
| [SafeInstall](https://github.com/Mickdownunder/SafeInstall) | 3 | Supply-chain gate for agent installs — MCP package checks (typosquat, release age, Sigstore provenance) plus enforced install-guard hooks for Claude Code, Codex, and Cursor with a tamper-evident trust surface. MIT. `npm install -g safeinstall-cli` |
| [Nox](https://github.com/sehynn/nox) | 3 | Overnight batch skill for Claude Code and Codex: works a queue of independent tickets unattended (design → adversarial review by a separate agent → implement → test → draft PR), capped hard at draft-PR creation — never promotes to ready, never merges, never writes to prod. Every README claim links to a real issue/PR in a live demo repo, including two real prompt-injection tickets it refused. MIT |
| [Weaver](https://github.com/sean35mm/weaver) | 3 | Local coordination CLI for multiple coding agents in one repo. Agents announce tasks, claim paths/globs, check overlaps, and leave shared notes through a repo-local SQLite store. Works across Claude Code, Codex, OpenCode, and Pi. MIT. |
| [claude46](https://github.com/sparklingneuronics/claude-code-helpers) | 3 | Pin Claude Code to Opus 4.6 + version 2.1.110 for reproducible workflows. Separate `claude46` launcher with auto-updates blocked, while normal `claude` keeps updating. macOS, Linux, WSL, Windows. MIT |
| [claude-code-kickstart](https://github.com/ypollak2/claude-code-kickstart) | 2 | Opinionated starter kit — one command to install curated MCP servers, hooks, agents, and profiles. Includes auto-detect, 12 agents, 10 profiles, and 20+ shell commands |
| [claude-code-power-stack](https://github.com/bluzername/claude-code-power-stack) | 2 | Ghost memory, conversation search, session naming, and Manus-style planning in a single install with cheat sheet PDF |
| [clooks](https://github.com/mauribadnights/clooks) | 2 | Persistent hook daemon that replaces per-invocation spawning -- 112x faster hooks with batching, dependency resolution, metrics |
| [cognitropy-lab](https://github.com/DaxxSec/cognitropy-lab) | 2 | Autonomous workspace factory powered by a date-seeded entropy engine (363 domains, 22 categories, 18.8M unique outcomes). Builds one new Agent Workspace Model-compliant workspace daily — from firmware RE to aquaponics to satellite comms — with full slash commands, workflows, and secrets scanning. Zero human intervention. |
| [claude-code-memory-guide](https://github.com/Acteq1391gp/claude-code-memory-guide) | 2 | Zero-to-production memory setup: CLAUDE.md + MEMORY.md + MemPalace semantic search + session hooks + warm-model daemon + nightly Karpathy compile with free-LLM key rotation. Three guides — linear tutorial, memory format reference, automation reference. Runnable scripts, secrets-in-git precommit guard, end-to-end verification checklist. MIT |
| [AgentMemory](https://github.com/emirhannavdar/AgentMemory) | 2 | Local-first SQLite/FTS5 project memory and Git Intelligence stdio MCP server (16 tools) for Claude Code, Codex, Cursor, and VS Code — SHA-256-verified decisions, Error Memory, checkpoints, Decision Guardrails, and read-only Git diff preflight checks. MIT, zero cloud/API keys. `uv tool install agentmemory-local` |
| [llm-prices](https://github.com/benbencodes/llm-prices) | 2 | CLI + Python library + MCP server to look up and compare LLM API costs across 167 models from 23 providers (OpenAI, Anthropic, Google, xAI, DeepSeek, Groq, and more). Ask Claude "what's the cheapest model for 10k input + 2k output?" before making API calls. Zero deps, no API key. `pipx install git+https://github.com/benbencodes/llm-prices` |
| [skillup](https://github.com/M1chlCZ/skill-updater) | 2 | Go terminal dashboard (Bubble Tea / Lip Gloss) and CLI to inspect installed AI agent skills across `~/.claude/skills`, `~/.codex/skills`, and `~/.agents/skills`, verify Git trees without overwriting local edits, link untracked skills to GitHub sources, and apply staged updates that restore the previous folder if saving the lockfile fails. `brew install m1chlcz/tap/skillup` |
| [hootlens-mcp](https://github.com/Parallel-Platforms/hootlens-mcp) | 2 | Session replays and click heatmaps from real website visits. Claude Code can find clicks that broke, jump to the JavaScript error and source line, fix it, and check whether the fix helped. Install: `claude mcp add --transport http hootlens https://mcp.hootlens.com/mcp` |
| [oss-distributor](https://github.com/yarin-hochman1/oss-distributor) | 2 | A Claude Code agent that gets your open-source project listed in GitHub awesome-lists and registries, with an approval gate before anything gets submitted. `git clone https://github.com/yarin-hochman1/oss-distributor ~/.claude/agents/oss-distributor` |
| [operating-kit](https://github.com/Sharrmavishal/operating-kit) | 2 | Portable, project-agnostic operating method for Claude Code and Cursor. Ships builder + strategic-vetting persona, vigilance protocol, multi-model collaboration, silent-failure field notes, incident response, 5 subagent templates (session-start/end, code-review, deploy, prod-logs), memory seeds, and Cursor `.mdc` adapter. Self-installs via one paste. MIT. |
| [Claude Limit Saver](https://github.com/aaqilmohamedkt/claude-limit-saver) | 2 | Zero-dependency Rust CLI that compresses prompts/context locally, estimates tokens, summarizes long chats, and tracks usage budgets so Claude limits last longer. MIT, on crates.io (`cargo install claude-limit-saver`), no network/API key. |
| [Claude Command Center](https://github.com/tuning-labs-oss/claude-command-center) | 1 | Production-tested workspace template with session hooks, structured memory (4 types), multi-domain routing, daily task tracking, and interactive /setup onboarding. 6 domain templates, pre-commit safety, example skills |
| [cc-tempo](https://github.com/O0000-code/cc-tempo) | 1 | Claude Code statusline with wall-clock active work time, SubAgent speedup ratio, /clear-resilient PID timer, code-churn sparkline with trend arrow, and multi-instance detection. Bash + TypeScript, MIT. |
| [devhelm-mcp-server](https://github.com/devhelmhq/mcp-server) | 1 | Uptime monitoring, incident management, alerting, and dependency status via MCP. Manage monitors, query third-party service health, and configure alert channels. PyPI: `devhelm-mcp-server`. [Docs](https://docs.devhelm.io) |
| [claude-codex-orca-bridge](https://github.com/changhyu/claude-codex-orca-bridge) | 1 | Zero-dependency Python MCP server and async HTTPS callback bridge connecting Claude Code Cloud, Codex Cloud, and local Orca multi-agent terminals with HMAC-SHA256 signed queues and SHA-256 verified file transfers. Zero pip deps, MIT. |
| [The Froject](https://www.thefroject.com) | 1 | Free browser-based wizard that generates complete Claude Code workspaces for go-to-market teams (marketing, sales, customer success, HR, finance, operations). Downloads a ZIP including CLAUDE.md, context files, and pre-built skills, commands, agents, rules, hooks, and settings tailored to your role. Client-side, no backend. Plugin marketplace at [thefroject-plugins](https://github.com/bjorn-ingmanson/thefroject-plugins). |
| [clawleak](https://github.com/tranhoangtu-it/clawleak) | 1 | Zero-dependency offline secret scanner and lossless JSON/JSONL redactor for Claude Code (.claude/settings.local.json, ~/.claude/projects/*.jsonl), Cursor, Codex, Gemini CLI, and MCP configs, with a PreToolUse hook. `npx clawleak`. MIT |
| [centsible](https://github.com/ntrieuvi97/centsible) | 1 | Experience-driven cost and token optimization for AI coding agents (Claude Code, Google Antigravity, OpenClaw). Ephemeral micro-skills, deterministic loop guards & verified dollar ROI telemetry. Zero dependencies. MIT |
| [50 Dark Themes for Claude Code](https://github.com/notgabriels-sys/claude-code-50-dark-themes) | 1 | MIT-licensed pack of 50 native Claude Code themes with semantic status colors, a [visual gallery](https://notgabriels-sys.github.io/claude-code-50-dark-themes/), and a [stable v1.0.0 release](https://github.com/notgabriels-sys/claude-code-50-dark-themes/releases/tag/themes-plugin-v1.0.0). Install with `/plugin marketplace add notgabriels-sys/claude-code-50-dark-themes`, then `/plugin install 50-dark-themes@notgabriels-themes`. |
| [cc-context-telemetry](https://github.com/alagiz/cc-context-telemetry) | 1 | Pure-shell, zero-dependency Claude Code statusLine wrapper. Prepends context-window usage, 5h and 7d rate-limit percentages with reset countdowns, and the active model to your existing statusline. Writes per-session telemetry for hooks. MIT |
| [ThreadFox](https://github.com/amflimited/threadfox) | 1 | Paid MCP server + skill for Claude Code and Codex with 26 Reddit tools: reads community rules, searches, posts and replies through your own logged-in Chrome (Microsoft Playwright Extension), with a local SQLite ledger that blocks double posts, resolves lost responses and rechecks posts for removal. $49 one-time; the repo holds docs and the tool reference, the server installs after purchase. |
| [claude-init](https://github.com/horiastanxd/claude-init) | 1 | One command generates AI context files -- CLAUDE.md, AGENTS.md, Cursor/Windsurf/Cline/Continue/Kilo Code/Trae rules, GEMINI.md, Copilot, Aider, Junie, Warp -- from a single repo scan. Runs as a CLI or MCP server, 100% local. `npx @horiastanxd/claude-init` |
| [OneDroid Indie](https://github.com/OneDro1d/onedroid-indie) | 1 | Keeps a signed, append-only record of each Claude Code session on your machine and checks what the agent says against it at the end of the turn. A claim the record disproves, such as "all tests pass" after a failed run, goes back to the agent to correct. One Go binary for Linux and macOS, no telemetry, Apache-2.0. `brew install --cask OneDro1d/tap/onedroid`, then `onedroid init --claude` |
| [agent-sync](https://github.com/LittlePeter52012/agent-sync) | 0 | Local-first CLI to sync Skills, shared MCP definitions, and managed rules from one private Hub across Claude Code, Codex, Cursor, Antigravity, Gemini CLI, and OpenCode. Zero third-party deps, dry-run preview, AGPL-3.0-only. [agenttools.cc](https://agenttools.cc) |
| [agent-watchdog](https://github.com/LittlePeter52012/agent-watchdog) | 0 | Lease-based cross-agent supervision CLI and portable SKILL.md for Claude Code, Codex, Cursor, Antigravity, Gemini CLI, and OpenCode. Pairs turn-completion hooks with a local read-only probe for disconnects/stalls and queues reminders when a draft is detected. Stdlib-only Python, AGPL-3.0-only. [agenttools.cc](https://agenttools.cc) |
| [expert-dispatch](https://github.com/simonsysun/expert-dispatch) | 0 | Specialist Dispatch Pattern -- let cheap AI assistants delegate complex tasks to Claude Code CLI. Bash adapter with run/resume/review workflow, session continuity, per-project directories, and structured JSON output. Designed to be called by another AI system |
| [agent-handoff-kit](https://github.com/Agony13/agent-handoff-kit) | 0 | Offline, zero-dependency Python CLI to scan, redact, diff, and 3-way merge agent memory/handoff files (`CLAUDE.md`, `AGENTS.md`, `MEMORY.md`), plus a scan-only GitHub Action for PR checks. `pip install agent-handoff-tools` |
| [arleelabs-claude-code-starter](https://github.com/arlee-labs/arleelabs-claude-code-starter) | 0 | Remote MCP connector setup & zero-dependency Python 3.10+ offline verifier (`verify_arlee_mcp_setup.py`) for giving Claude Code image, video, voice, and text generation tools (8 MCP tools across 17 live models) under one flat-price subscription with hourly quotas and monthly video credits. Install: `claude mcp add --transport http arlee https://api.arleelabs.com/mcp` (then `/mcp` -> sign in). MIT. Docs: https://arleelabs.com/docs/mcp |
| [ctx-surgeon](https://github.com/xudukongju/ctx-surgeon) | 0 | Zero-runtime-dependency local (`127.0.0.1`) CLI + web workbench for Claude Code, Codex CLI, and Kiki session logs — Prompt-Cache Cliff Autopsy (per-turn cache hit-rate timeline + evidence-based root causes), Turn-0 static context tax preflight (instructions/skills/MCP schemas), surgical fork trim of giant tool outputs into new session files (Claude Code / Codex CLI), and shareable offline HTML autopsy reports (zero raw conversation prose; secrets, home/workspace paths, emails, and high-entropy tokens anonymized — workspace-relative filenames kept as-is for traceability, so review before sharing). `npx ctx-surgeon` |
| [agent-pack](https://github.com/LucianFord/agent-pack) | 0 | 12 production-tested subagent configs + 3 multi-agent orchestration workflows for Claude Code and Kimi Code. Each agent ships dispatch conditions, known failure modes, and acceptance criteria. Found every documented vulnerability class on the OWASP NodeGoat benchmark, zero misses (single-run methodology in BENCHMARK.md). 3 agents free, MIT |
| [Grip (gripui)](https://gripui.com) | 0 | Local browser automation CLI and stdio MCP server (`com.gripui/grip`) for driving local Chrome (CDP) or Firefox (WebDriver BiDi) with structured page state (`gripui hud`), numbered refs (`gripui do <n>`), and mid-run `human-drives`/`agent-drives` handoff. Free Claude Code plugin at [DO-SAY-GO/grip-plugin](https://github.com/DO-SAY-GO/grip-plugin); paid commercial license from DOSAYGO ($129/yr Solo Dev, $499/yr Pro Runner; no free tier). |
| [agent-hub-sync](https://github.com/zwintersea-blip/agent-hub-sync) | 0 | Declarative single-source-of-truth CLI (`agentsync`) to synchronize MCP configs (`~/.claude.json`, `.mcp.json`), `SKILL.md` symlinks, and `CLAUDE.md` / `AGENTS.md` across Claude Code, Codex CLI, Cursor, Windsurf, VS Code, Gemini CLI, and OpenCode. Zero runtime deps (Python 3.11+ stdlib), TOML/JSON validation, `doctor` diagnostics, and snapshot rollback. MIT |
| [Light Cloud MCP Server](https://github.com/light-cloud-com/mcp-server) | 0 | Deploy apps from GitHub or a local folder, add databases and manage domains on Light Cloud from Claude Code. `claude mcp add light-cloud -- npx @light-cloud/mcp-server` |
| [ipqc-cli](https://github.com/bozhouDev/ipqc-cli) | 0 | Zero-dependency CLI & Claude Code SessionStart hook for terminal egress IP purity, split-routing detection, and Anthropic/OpenAI/Gemini reachability (powered by [ipqc.cc/claude](https://ipqc.cc/claude)). MIT |
| [claude-env-check](https://github.com/fusae/claude-env-check) | 0 | Zero-dependency Python 3 CLI diagnostic to verify terminal proxy routing (`HTTP_PROXY`/`HTTPS_PROXY`/`ALL_PROXY`), egress IP/ASN reputation, timezone alignment, and TLS reachability before running Claude Code. Paired with no-login browser WebRTC/IP checker at [envguard.dev](https://envguard.dev/). MIT. |
| [deepseek-v4-1-flash-cursor-claude-code-quickstart](https://github.com/bshx2024/deepseek-v4-1-flash-cursor-claude-code-quickstart) | 0 | Production `.cursorrules`, Anthropic-compatible env setup, and zero-dependency Python exponential backoff client (`retry_client.py`) for running DeepSeek-V4.1 Flash in Claude Code, Cursor, and Windsurf. MIT. [Guide](https://apivale.com/blog/deepseek-v4-flash-api-guide/) |
| [csm](https://github.com/soohunee/claude-session-manager) | 0 | Finds and resumes any Claude Code session from any directory, not only the one you are standing in. Tagged sessions are archived outside Claude Code's 30-day transcript cleanup and restored in place on resume. Full-text search across transcripts, `/persist` slash command, session handoff trees, zero dependencies. MIT. [npm](https://www.npmjs.com/package/claude-sessions-cli): `npm i -g claude-sessions-cli` |
| [honeykey](https://github.com/joonmoogo/honeykey) | 0 | Honeypot secrets for AI coding agents. Plants decoy credentials in a git-ignored bait file; a PreToolUse hook blocks any tool call that tries to send them, even base64/hex/reversed/split. Includes a GitHub Action for CI agents and a local prompt-injection red-team suite. Zero deps, MIT. `npx honeykey init` |
| [context-audit](https://github.com/ishwar170695/context-audit) | 0 | CLI that audits Claude Code session transcripts. Benchmarks token distribution across 27 real sessions: found 94.5% context reuse and <1% prompt caching savings — falsifying two common optimization assumptions. Identifies workspace-recoverable vs. conversational memory for safe compaction. MIT. |
| [claude-predeploy](https://github.com/IsaacYap90/claude-predeploy) | 0 | Pre-deploy safety gate for Claude Code — verifies your deploy candidate is a git-descendant of what's actually live (so it can't silently drop a route or feature) and confirms the rollback path works, before you ship. Load-bearing checks are deterministic exit-code scripts; AI agents add code/security/visual/SEO judgment on top. MIT |
| [AI Agent Safety Starter Pack](https://github.com/el-zachariah/ai-agent-safety-starter-pack) | 0 | Free repo preflight and command-hook starter pack for Claude Code, Codex, Cursor, and other AI coding agents. Includes a one-minute risk scorecard, red-flag-to-action matrix, handoff playbook, upgrade checklist, and copy-paste agent task prompt. |
| [ConfigDeck](https://github.com/tepesama/configdeck-cli) | 0 | Marketplace and directory for Claude Code configs — search 1,200+ subagents, skills, commands, hooks and MCP and install into `.claude/` in one click or via `npx configdeck add`. Portable via agentskills.io, every listing safety-scanned. [configdeck.com](https://configdeck.com) |
| [safedeps](https://github.com/Jeneidi/safedeps) | 0 | Grounds dependency choices in live OSV.dev/CVE data so Claude stops suggesting known-vulnerable package versions. Skill + `PreToolUse` hook, stdlib-only, no API key. |
| [opscale-setup](https://github.com/jordan23wagner-ops/opscale-setup) | 0 | One-command Claude Code setup — deploys 10 production hooks, 5 skills, CLAUDE.md, and settings.json tailored to your stack via a 3-question wizard. Zero deps, MIT. `npx opscale-setup` |
| [pointsandstays-mcp](https://github.com/DPWonder/pointsandstays-mcp) | 0 | Keyless Streamable HTTP MCP server (`https://pointsandstays-mcp.team-f86.workers.dev/mcp`) with 6 read-only travel fine-print and credit card points math tools: live transfer bonuses, expiring travel credits, tourist taxes, airline bag/delay refund rules, resort fee waivers, and true-cost calculations backed by CC BY 4.0 datasets at [pointsandstays.com/data](https://pointsandstays.com/data/). Install: `claude mcp add --transport http points-and-stays https://pointsandstays-mcp.team-f86.workers.dev/mcp` |
| [agentdiet](https://github.com/rktdev/agentdiet) | 0 | Local CLI (`npx agentdiet`) that audits startup context across Claude Code, Codex CLI, Cursor, Gemini CLI and OpenCode, flags unused MCP servers and skills from session logs, and trims them with SHA-256 backups for byte-for-byte restore. MIT |
| [Memoreal](https://github.com/kolivritech/memoreal-mcp) | 0 | Deterministic long-term memory and polyglot code intelligence MCP server and plugin for Claude Code and 16 other AI coding harnesses. 32 MCP tools (cross-session recall, call trees, blast-radius impact, dead code, test gaps), lifecycle hooks, and worktree-aware namespaces. MIT connector. Use the pinned MCP preset with service credentials supplied outside the repository. |
| [Sounding Line](https://github.com/tylnexttime/sounding-line) | 0 | Local memory for Claude Code in one SQLite file. When a view changes, the old one stays with its end date and the reason. Recall by describing the moment; no server, no account. Publishes its own test results, failures included. Plugin or setup script, MIT |
| [Perfloop](https://perfloop.ai) | 0 | Hosted MCP server and Claude Code plugin ([perfloop/plugins](https://github.com/perfloop/plugins)) that finds bugs, security flaws, and performance regressions in repositories and proves each fix with a failing-before/passing-after check or benchmark before opening a pull request. [Docs](https://perfloop.ai/coding-agent-performance). |
| [FinHot](https://finhot.wangdada8208.xyz/en/agent) | 0 | Free, no-auth financial news intelligence for China and global markets with AI-translated bilingual EN/ZH summaries, source-linked daily briefings, remote MCP server (`https://finhot.wangdada8208.xyz/api/mcp`, 7 read-only tools), REST API v1 ([OpenAPI](https://finhot.wangdada8208.xyz/openapi-v1.json)), and bilingual RSS feeds. [Live site](https://finhot.wangdada8208.xyz/en). [Docs/repo](https://github.com/wangdada8208/finhot-mcp). |
| [veselo-ai](https://github.com/KOLAYDER69/veselo-ai) | 0 | OpenAI-compatible AI API gateway & remote Streamable HTTP MCP server (`https://veselo.ai/mcp`) giving Claude Code, Cursor, and Cline access to 205 text, image, video, TTS, STT, and music models under one pay-as-you-go balance. Zero-dep CLI & Python SDK, MIT. Docs: [veselo.ai/docs/mcp](https://veselo.ai/docs/mcp) |
| [Memory Cloud](https://github.com/DomiAi2026/memory-cloud) | 0 | Cross-Agent shared cloud memory layer (MCP server and CLI) for Claude Code, Codex, Cursor and other AI Agents |
| [claude-code-md-color](https://github.com/LetitiaChan/claude-code-md-color) | 0 | Claude Code terminal plugin that colors `**bold**` (`#f38ba8` pink) and `` `inline code` `` (`#a6e3a1` green) in `AssistantMessage` replies using the Catppuccin Mocha palette (matching Codex TUI), while falling back to the native Markdown renderer for code blocks, tables, headings, and links. TypeScript, MIT. |
| [Byheart](https://github.com/pzzaworks/byheart) | 0 | Tells code a coding agent looked up from code it wrote from memory, and checks the remembered imports against the installed packages. |
| [Trodden](https://github.com/pzzaworks/trodden) | 0 | Reads coding agent session logs, finds the files agents looked for and never found, and writes signs to the real ones for the next session. |
| [Unsaid](https://github.com/pzzaworks/unsaid) | 0 | Gives one prompt to several coding agents, or to one agent several times, and lists the decisions the prompt left open. |
| [AgentCost Guard Lite](https://github.com/kentsmallt/agentcost-guard-lite) | 0 | Free, zero-dependency Python 3.9+ CLI that audits the always-loaded token cost of CLAUDE.md, AGENTS.md, Cursor rules and Copilot instructions: counts tokens per file, separates always-loaded from scoped and on-demand rules, flags bloated files and paragraphs duplicated across files, detects secrets (shown redacted), suggests where to cut, estimates per-turn and per-session cost, and can fail CI with `--max-tokens`. MIT |
| [approval-check](https://github.com/kenken0830/approval-check) | 0 | Tests your Claude Code permission rules in throwaway folders and reports which deletes, pushes, and `.env` reads really get stopped. `npx github:kenken0830/approval-check prove --here` (Node 20+, MIT) |
| [mcp-connector-certifier](https://github.com/scales-baby/mcp-connector-certifier) | 0 | CLI that runs 57 checks on a remote MCP server against the published Claude Connectors Directory requirements: OAuth 2.1, PKCE, Streamable HTTP, tool annotations, prompt injection wording, and privacy and docs pages. Each problem links to the rule behind it. Zero runtime dependencies, Node 22+, installs from a versioned GitHub release. Unofficial, MIT |
| [MCP Guard AI](https://github.com/Shah-Limon/vscode-mcp-guard) | 0 | Zero-dependency offline VS Code / Cursor / Windsurf extension and Node.js CLI auditing `mcp.json`, `CLAUDE.md`, `SKILL.md`, `AGENTS.md`, and `.cursorrules` across 11 rules (unpinned `npx`/`uvx`, shell pipes, host path exposure, hardcoded secrets, Trojan Source Unicode, hidden HTML comments, prompt injection) with inline Quick Fixes and a browser sandbox at [mcpguard](https://shah-limon.github.io/devcrypto-hub/mcpguard/). MIT core; SARIF/JSON export, CI exit-code gate, and custom allowlists require an offline Pro key. |
| [cc-status-line](https://github.com/aryan-arora27/cc-status-line) | 0 | Status line for Claude Code showing model, effort, git branch and uncommitted changes, session cost, prompt cache state, and fixed-size bars for context, 5-hour, and weekly usage, with hints for when to compact or start a new session. Adapts to terminal width. Python 3.8+ standard library only, with an installer and uninstaller. MIT |
| [claude-code-cheat-sheet](https://cc.storyfox.cz/) | — | Complete one-page printable reference — all shortcuts, commands, CLI flags, MCP config, memory, skills, agents. Auto-updated daily from official docs. [EN](https://cc.storyfox.cz/) · [ZH](https://cc.storyfox.cz/zh/) · [JA](https://cc.storyfox.cz/jp/) · [KO](https://cc.storyfox.cz/kr/) |
| [Not Human Search MCP](https://nothumansearch.ai/) | — | Agent-first search engine for AI-accessible tools — 9,000+ sites indexed. Search by category, check agentic scores, verify MCP endpoints. MCP server at `nothumansearch.ai/mcp`, REST API at `/api/v1/search`. Go. |
| [AI Dev Jobs MCP](https://aidevboard.com/) | — | AI/ML job board with 5,200+ roles across 260+ companies. Search jobs, filter by tags/salary/location, post listings programmatically. MCP server at `aidevboard.com/mcp`, REST API at `/api/v1/jobs`. Go. |
| [ToolRouter](https://toolrouter.com) | — | Give Claude Code superpowers -- 150+ tools on demand with one account. Competitor research, video production, web search, image generation, security scanning, and more. `claude mcp add toolrouter -- npx -y toolrouter-mcp` |
| [TokRepo](https://tokrepo.com) | — | Curated, community-ranked registry of 600+ agent skills, MCP servers, prompts, scripts, workflows, and configs. Cross-platform tagging (Claude Code, Codex CLI, Gemini CLI, Cursor), upvotes and usage data |
| [Claude Code Skills 中文精选集](https://claude-skills.bt199.com/) | — | Chinese curated directory of 140+ Claude Code Skills, Agents, Plugins, and workflows for Chinese-speaking Claude Code users |
| [Bring Your AI](https://bringyour.ai/claude-code-to-codex) | — | Local-first Claude Code to Codex migration path. Keeps harness files local, maps CLAUDE.md/AGENTS.md guidance and MCP config, and adds a Codex import checklist for hooks, secret refs, and non-equivalent behavior before Codex edits code. |
| [Drevon](https://drevon.dev) | — | Mac desktop workspace for GTM engineers. Run parallel AI agents powered by Claude Code, Codex, or Copilot to build target lists, score accounts, and pull prospect intel. |
| [SkillSignal Cross-Agent Converter](https://skill-signal.org/tools/converter) | — | Free, client-side converter between `SKILL.md`, Cursor `.mdc`, Windsurf rules, `AGENTS.md`, GitHub Copilot instructions, and Cline with automatic YAML frontmatter completion |
| [SkillSignal Security & Permission Linter](https://skill-signal.org/tools/scanner) | — | Browser-only static risk scanner for `SKILL.md` and agent rules (flags destructive shell commands, credential reads, outbound requests, and prompt injection) |
| [Skillselion](https://skillselion.com) | — | Directory of thousands of community-vetted Claude Code skills, MCP servers & marketplaces ranked by real install counts. Its `skillselion-mcp` server lets an agent search and `load_skill` a real SKILL.md mid-task. `npx -y skillselion-mcp` |
| [Pinthread](https://pinthread.dev/mcp-server/) | — | Hosted website feedback MCP server for Claude Code. Reviewers pin threaded comments to page elements, and coding agents read, reply to, and resolve them. Remote endpoint: `https://pinthread.dev/mcp` |
| [Macswarm](https://macswarm.com) | — | Hosted macOS Pods on Apple silicon with the Latest Xcode and iOS Simulators for Claude Code and Codex agents, billed per Pod-hour. |
| [AI Code With](https://aicodewith.ai/en) | — | Hosted pay-as-you-go unified API for coding agents such as Claude Code, Codex, OpenCode, and Cursor, with documented OpenAI- and Anthropic-compatible endpoints. [Docs](https://docs.aicodewith.ai/en/docs/quickstart). [Pricing](https://aicodewith.ai/en/pricing). |
| [HopBase](https://hop-base.com) | — | Hosted OpenAI- and Anthropic-compatible AI API gateway unifying Claude, GPT/Codex, Gemini, DeepSeek, and Grok behind one base URL with failover, team quotas, and a read-only MCP server (`com.hop-base/mcp`). [Docs](https://hop-base.com/en/docs). [AI Agent Setup](https://hop-base.com/en/docs/getting-started/ai-agent). [Pricing](https://hop-base.com/pricing). |
| [Otdano](https://otdano.ru/docs) | — | Multi-agent workspace and task board for teams running local Claude Code, Codex, and Gemini CLI agents alongside human reviewers: staged tasks, scheduled autopilots, review verdicts, and file handoffs. Local-agent mode is free. [Backlog workflow](https://otdano.ru/usecases/beklog-zadach-s-ii-agentami). |
| [HypeDesk](https://hypedesk.io/mcp) | — | Hosted MCP server with a checked, daily-updated database of places to promote a product (launch platforms, directories, newsletters, subreddits, awesome lists): the link each listing really gives, badge rules and exact submission forms, so Claude Code can plan a launch, fill the forms and track every place. Remote endpoint: `https://hypedesk.io/mcp` (OAuth). Paid, from $49 for 12 months |
| [Agent Skills Guide](https://agentskillsguide.dev/) | — | Searchable directory of about 3,500 public Claude skills from 264 GitHub repos, each with an install command, plus a browser-based SKILL.md validator and generator, AGENTS.md and CLAUDE.md generators with linters, Claude Code subagent and hooks generators, and a Claude Code cost calculator |
| [What Ate My Claude Code Limit?](https://courselabs.io/tools/claude-code-limit/) | — | Free browser page that reads Claude Code .jsonl history on your computer (never uploaded, no sign-up) and splits estimated usage into six causes adding to 100%, with suggested changes |
| [Pairloom](https://pairloomai.com) | — | Task handoffs between Claude Code and Codex over MCP. The agent being left drafts decisions, failed approaches, changed files, and next steps; a person reviews and sends the draft before the other agent can read it. Hosted, closed source. First handoff free, then $8.99/month with a 3-month minimum. |
| [QuestionPunk](https://www.questionpunk.com/features/mcp-server) | — | Hosted survey and AI interview MCP server. Claude Code can draft a study, edit its questions, publish it when you ask, and read responses, reports and cross-tabs. OAuth sign-in. Remote endpoint: `https://app.questionpunk.com/api/v1` |


---

## Resources

Tutorials, guides, and deep-dives on Claude Code.

| Resource | Type | Description |
|----------|------|-------------|
| [Claude Code Official Docs](https://docs.anthropic.com/en/docs/claude-code) | Docs | Official Anthropic documentation for Claude Code |
| [Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) | Guide | Anthropic’s guide to keeping agents productive across multiple context windows |
| [Auto Mode Engineering](https://www.anthropic.com/engineering/claude-code-auto-mode) | Blog | How Auto Mode's two-layer safety system works under the hood |
| [Claude Code Guide](https://claudecodeguide.dev) | Guide | Beginner-friendly guide from first install to daily operating system, zero jargon ([GitHub](https://github.com/mshadmanrahman/claudecode-guide)) |
| [Claude Code Hooks Mastery](https://github.com/disler/claude-code-hooks-mastery) | Tutorial | Complete mastery guide with production-ready hook scripts |
| [Vexilo · A field guide to Claude Code](https://vexilo.app/?lang=en) | Field Guide | Visual interactive index — 31 agents · 99 commands · 123 skills · 13 rules, organized around the 5-step workflow (Research → Plan → Test-first → Security → Commit). One-click "Teach Claude this handbook" feeds the whole guide into a local Claude session in 30 seconds. Runs in browser, no install ([companion repo](https://github.com/lilhawk7077/claude-code-resources)) |
| [Claude Code Changelog (Chinese)](https://xianshulaoshi.github.io/claude-code-changelog-cn/) | Reference | Auto-updated Chinese translation of Anthropic's official Claude Code changelog (450+ versions) with AI-extracted release highlights, categorized details, topic/monthly archives, and RSS feed ([GitHub](https://github.com/xianshulaoshi/claude-code-changelog-cn)) |
| [A home for your mind: the AI harness that powers up your work](https://waldo.vanderlore.de/blog/personal-ai-operating-system/) | Guide | Five steps from a chat window to a Claude Code setup that knows your work, remembers decisions and runs on its own |
| [Claude Code Cheat Sheet (coding-cheatsheet.com)](https://coding-cheatsheet.com/) | Reference | Searchable quick reference for Claude Code commands, configuration, MCP servers, workflows, shortcuts, and common errors |
| [500k.io Skills Bank](https://500k.io/skills) | Directory | Searchable index of 638+ Claude, Claude Code and MCP skills — install command, compatibility matrix and popularity signals per entry, refreshed weekly |
| [Skills vs MCP vs Plugins](https://www.morphllm.com/context-engineering) | Guide | When to use which extension mechanism in Claude Code |
| [Context Engineering 101](https://newsletter.victordibia.com/p/context-engineering-101-how-agents) | Article | Three core strategies: compaction, isolation, agentic memory |
| [Computer Use from CLI](https://code.claude.com/docs/en/computer-use) | Docs | Let Claude control your desktop — open apps, click, type, screenshot. macOS, Pro/Max, v2.1.85+. Per-app approval, tiered access, Esc abort |
| [Dispatch & Remote Control](https://claude.com/blog/dispatch-and-computer-use) | Blog | Run Claude Code from phone/web, schedule recurring tasks, remote session control |
| [Claude Code Cheat Sheet (Storyfox)](https://cc.storyfox.cz/) | Reference | One-page printable reference, auto-updated daily, 4 languages |
| [Multi-Agent Orchestra](https://addyosmani.com/blog/code-agent-orchestra/) | Blog | Addy Osmani's survey of multi-agent coding patterns |
| [Claude CCAR-F & CCDV-F MCP & Guardrails Pattern Picker](https://nextgencertprep.com/tools/claude-mcp-tool-boundary-picker/) | Reference | Free zero-login interactive decision matrix covering 12 Claude Code & MCP architecture patterns (subagent context isolation, PreToolUse hooks, path-scoped rules, MCP host authorization, prompt caching, structured outputs) with official Anthropic doc links and a 6-question check ([MIT checklists & Anki](https://github.com/yingjieapple2026-tech/2027-cert-blueprint-checklists)) |
| [Claude Certified Architect – Foundations Study Guide](https://github.com/lsszz2100/Claude-architect-Certification) | Study Guide | Korean study book for the CCAR-F exam: 5 domains, 6 scenario walkthroughs, 12 worked sample questions, 50 practice questions and a 2026-11 exam update. Free to read on WikiDocs ([English intro](https://github.com/lsszz2100/Claude-architect-Certification/blob/main/README.en.md)). |
| [Best MCP Servers](https://bestmcpservers.ai) | Directory | Directory of MCP servers with tools, auth requirements and install configs for Claude Code, Cursor and VS Code ([GitHub](https://github.com/Partridge12/best-mcp-servers)) |
| [APITip — Chinese AI Coding CLI, MCP & Agent Skills Guide](https://apitip.com/) | Guide | Chinese developer field guide covering 31 AI coding CLIs (Claude Code, Codex CLI, OpenCode, Cursor), 14 tool comparisons, 26 open-source MCP configs, and 80 Agent Skills (`SKILL.md`) with zero-secret starter templates ([GitHub](https://github.com/usoftglobal/ai-coding-cli-mcp-skills-templates)) |
| [Vibe Game Publishing — 20-Platform Indie & Web Game Publishing Wiki](https://wiki.lumio.games/) | Reference | 68-page four-language open knowledge base covering review rules, SDK specs, ad monetization, and cross-border tax checklists across 20 global & China game platforms (YouTube Playables, Poki, CrazyGames, itch.io, Steam, WeChat, TikTok), paired with an installable Claude Code & Codex skill ([MIT repo](https://github.com/LumioGames/vibe-game-publishing)) |

## Related Awesome Lists

GitHub projects are ordered by stars. Star counts are from December 20, 2026.

| List | Stars | Focus |
|------|-------|-------|
| [awesome-llm-apps](https://github.com/Shubhamsaboo/awesome-llm-apps) | 148,637 | LLM-powered applications and multi-agent systems |
| [awesome-claude-skills (Composio)](https://github.com/ComposioHQ/awesome-claude-skills) | 81,954 | 30 curated skills + 832 SaaS automation templates via Composio. Strong on document processing, creative, and business skills |
| [claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) | 74,247 | Comprehensive reference implementation for Claude Code config |
| [awesome-claude-code (hesreallyhim)](https://github.com/hesreallyhim/awesome-claude-code) | 60,405 | Skills, hooks, slash-commands, and orchestrators |
| [antigravity-awesome-skills](https://github.com/sickn33/antigravity-awesome-skills) | 52,529 | 1,326+ installable agentic skills with CLI |
| [awesome-ai-agents](https://github.com/e2b-dev/awesome-ai-agents) | 31,409 | Open-source and closed-source AI agents |
| [awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents) | 27,426 | 100+ specialized Claude Code subagents |
| [awesome-mcp-servers](https://github.com/appcypher/awesome-mcp-servers) | 5,862 | Curated MCP servers across 30 categories |
| [awesome-claude-design](https://github.com/rohitg00/awesome-claude-design) | 1,295 | DESIGN.md files grouped by aesthetic family (editorial, terminal, warm, data-dense, cinematic, playful, glass, brutalist, indie) + remix recipes + prompt packs for Claude Design (Anthropic Labs) |
| [awesome-mcp-security](https://github.com/Puliczek/awesome-mcp-security) | 758 | MCP security: papers, incident write-ups, scanners, gateways, runtime protection tools and vulnerable labs |
| [Awesome AI Startups](https://github.com/nowork-studio/awesome-ai-startups) | 242 | Curated directory of ~440 indie-built AI products (bootstrapped, pre-seed, angel-funded) across 18 categories — AI agents, coding tools, marketing, audio/voice, image/design, video, and more |
| [Hookstack](https://github.com/steve-magne/hookstack) | 7 | Community catalogue of 90 production-ready Claude Code hooks covering 25 lifecycle events. Browse at hookstack.app, install with `npx hookstack-cli@latest install`. MIT. |
| [awesome-game-skill](https://github.com/gdfsdjj145/awesome-game-skill) | 6 | 15 MIT-licensed game development skills (`SKILL.md`) for Claude Code, Codex, and Cursor (combat juice, shaders, AI sprite pipelines, puzzle solvers, roguelike math) paired with live browser labs at [gameskill.dev](https://gameskill.dev) |
| [the-perfect-orchestrator](https://github.com/daman8271/the-perfect-orchestrator) | 1 | One lead Claude Code session commands N autonomous workers in tmux panes — spawns, briefs, monitors, then adversarially verifies results. Pure bash + tmux, zero daemons, coordination via plain files. Also installable as a plugin shipping the `/orch` skill. MIT |

---

## Star History

<a href="https://star-history.com/#rohitg00/awesome-claude-code-toolkit&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=rohitg00/awesome-claude-code-toolkit&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=rohitg00/awesome-claude-code-toolkit&type=Date" />
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=rohitg00/awesome-claude-code-toolkit&type=Date" width="600" />
  </picture>
</a>

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

[Apache-2.0](LICENSE) · [Disclaimer](DISCLAIMER.md) · [Project support](SPONSORS.md)
