# AbletonTelekeneesis

> **Telekinetic control over Ableton Live 12** — An evolved fork of [LivePilot](https://github.com/dreamrec/LivePilot) with adaptive user learning, a native Electron desktop app, and a deeply personalized AI production brain.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![MCP](https://img.shields.io/badge/MCP-FastMCP-blue)](https://github.com/jlowin/fastmcp)
[![Ableton](https://img.shields.io/badge/Ableton-Live%2012-orange)](https://www.ableton.com/)
[![Status](https://img.shields.io/badge/Status-In%20Development-red)]()

---

## Current repository status

**Design scaffold — not an installable release.** This repository currently contains documentation, a dependency proposal and a disabled setup entry point. The LivePilot-derived runtime, desktop application, launcher, Remote Script and analyzer described below are planned capabilities, not implemented or validated features of this checkout. No Ableton connection is available from this repository alone.

## What is AbletonTelekeneesis?

AbletonTelekeneesis is a next-generation agentic MCP production system for Ableton Live 12. It starts from the deep foundation of LivePilot (430 tools, 53 domains, device atlas, Splice integration, spectral analysis) and supercharges it with:

- **A native Electron Desktop App** — your command center, replacing the need for Claude Desktop or Cursor as the only entry points
- **User Learning Engine** — the system learns YOUR workflow, YOUR genre preferences (techno/hardgroove), YOUR device chains, and YOUR session patterns over time
- **Adaptive Intelligence** — suggestions evolve based on how YOU produce, not generic defaults
- **Producer Memory Graph** — a persistent SQLite + vector embedding store that remembers every technique, device chain, sound decision, and session arc you've made
- **Telekinetic Mode** — intent-to-action: describe what you FEEL the track needs, and the system executes the full tool chain automatically

---

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│              ELECTRON DESKTOP APP (NEW)                      │
│  Chat UI · Session Monitor · Learning Dashboard · History   │
└──────────────────────┬──────────────────────────────────────┘
                       │ MCP (stdio / HTTP)
┌──────────────────────▼──────────────────────────────────────┐
│              TELEKENEESIS MCP SERVER                         │
│  ┌─────────────┐  ┌──────────────┐  ┌───────────────────┐  │
│  │ LivePilot   │  │ User Learning│  │  Adaptive Brain   │  │
│  │ Core (430+) │  │ Engine (NEW) │  │  Engine (NEW)     │  │
│  └─────────────┘  └──────────────┘  └───────────────────┘  │
│  ┌─────────────┐  ┌──────────────┐  ┌───────────────────┐  │
│  │ Memory Graph│  │ Style DNA    │  │  Telekinetic      │  │
│  │ SQLite+Vec  │  │ Profiler     │  │  Intent Parser    │  │
│  └─────────────┘  └──────────────┘  └───────────────────┘  │
└──────────────────────┬──────────────────────────────────────┘
                       │ TCP 9878 + UDP 9880
┌──────────────────────▼──────────────────────────────────────┐
│              ABLETON LIVE 12                                 │
│  Remote Script · M4L Analyzer · 9-band Spectral · LOM API   │
└─────────────────────────────────────────────────────────────┘
```

---

## Key Enhancements Over LivePilot

### 1. Electron Desktop App (`/desktop`)
- Native macOS/Windows app (Electron + React + TypeScript)
- Real-time session overview with spectral visualization
- Chat interface directly connected to MCP server (no Claude Desktop needed)
- Producer history log — see every AI action taken in the session
- One-click installer, auto-detects Ableton and connects
- Hotkey support: trigger semantic moves without typing

### 2. User Learning Engine (`/mcp_server/user_learning`)
- Tracks every tool call, parameter choice, and semantic move you make
- Builds a **Style DNA profile**: your preferred BPM range, key/scale, device families, sound design patterns
- Weights device suggestions based on YOUR usage history, not just the atlas defaults
- Session pattern recognition: learns your typical session arc (rough sketch → groove lock → sound design → mix)
- Genre specialization: techno/hardgroove patterns pre-seeded, personalized further over time

### 3. Producer Memory Graph (`/mcp_server/memory_graph`)
- Persistent SQLite database of all techniques, device chains, sound decisions
- Vector embeddings (sentence-transformers) for semantic similarity search
- Query: "find me the kick chain I used in that dark warehouse track" → retrieves exact chain
- Cross-session continuity: every project feeds the graph, making suggestions smarter over time
- Anti-repetition logic: avoids suggesting techniques you've used too recently

### 4. Adaptive Intelligence (`/mcp_server/adaptive_brain`)
- Re-ranks device atlas suggestions based on personal usage graph
- Dynamic semantic move compiler: adjusts move sequences to your skill level and preferences
- "Surprise Me" mode: controlled randomness that stays within your style envelope
- Feedback loop: thumbs up/down on suggestions updates the preference model in real-time

### 5. Telekinetic Intent Parser (`/mcp_server/telekinetic`)
- Natural language → full multi-tool execution plan
- Intent examples: "make this loop feel more dangerous", "this drop needs more weight", "give it that peak-time energy"
- Decomposes intent into spectral analysis → device chain decisions → semantic moves → parameter automation
- Pre-seeded with hardgroove/techno vocabulary

### 6. Enhanced Spectral Intelligence
- 9-band FFT extended with per-band trend tracking over session timeline
- Harmonic conflict detection: warns when new elements clash with existing frequency map
- Automatic gain staging suggestions based on spectral density
- Energy arc monitoring: tracks whether the session energy is building correctly

---

## Installation

Installation is intentionally disabled. `bash setup.sh` exits with status 1 before making system or configuration changes. Do not use the historical setup script as an installer.

Release prerequisites:

- Import the required runtime, desktop app, launcher and Ableton Remote Script through a reviewed change; verify upstream licensing and attribution.
- Lock and verify dependencies for each supported OS and architecture.
- Provide a tested, non-destructive installer that preserves existing MCP configuration, requires explicit consent for system changes, and supports rollback.
- Validate a read-only Ableton connection before enabling any execution capability.

No Homebrew, Node, Python or Perplexity setup is required to read the design.

---

## Roadmap

- [x] Repository setup and architecture design
- [ ] Fork and integrate LivePilot core (430 tools)
- [ ] Electron desktop app v0.1 (chat + session monitor)
- [ ] User Learning Engine v0.1 (style DNA profiler)
- [ ] Producer Memory Graph v0.1 (SQLite + embeddings)
- [ ] Adaptive Brain v0.1 (re-ranked device suggestions)
- [ ] Telekinetic Intent Parser v0.1
- [ ] Electron desktop app v1.0 (full UI)
- [ ] Installer for macOS
- [ ] Techno/Hardgroove preset pack for intent parser
- [ ] Public beta

---

## Credits

Built on the incredible foundation of [LivePilot by dreamrec](https://github.com/dreamrec/LivePilot) (BSL-1.1 license).
AbletonTelekeneesis additions are MIT licensed.

---

## License

MIT — see [LICENSE](LICENSE)
