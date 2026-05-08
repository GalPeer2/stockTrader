# Stock Trader

A personal stock market management tool — and a learning sandbox for building real software with AI agents embedded throughout.

## Goals

1. **Functional app** — track portfolios, monitor positions, surface insights
2. **AI-first design** — every feature considers whether an AI agent can handle it better
3. **Learning in public** — explore how Claude and LLMs fit into real development workflows

## AI Features (planned / in progress)

| Feature | Status | Notes |
|---|---|---|
| README auto-update hook | ✅ Active | Updates this file after significant code changes |
| Market analysis agent | 🔜 Planned | Natural language summaries of portfolio performance |
| Anomaly detection | 🔜 Planned | Flag unusual price or volume activity |
| NL query interface | 🔜 Planned | Ask questions about your portfolio in plain English |
| Automated alerts | 🔜 Planned | AI-decided alerting based on conditions |

## Project Structure

```
stockTrader/
├── scripts/
│   └── update_readme.js   # AI hook — auto-updates this README
├── .claude/
│   └── settings.json      # Claude Code hooks config
├── CLAUDE.md              # AI collaboration instructions
└── README.md
```

## Setup

```bash
npm install
```

Requires an `ANTHROPIC_API_KEY` environment variable for the README auto-update hook. When running inside Claude Code, this is set automatically.

## Tech Stack

> To be defined as the project grows.

## Development

This project uses [Claude Code](https://claude.ai/code) as the primary development environment, with hooks that automate maintenance tasks (like keeping this README current) after each session.
