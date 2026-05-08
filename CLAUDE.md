# Stock Trader Project

## About This Project

This is a personal stock market management tool — but more importantly, it's a learning sandbox for working with AI agents in real software systems.

**Primary goals:**
1. Build a functional stock market management application
2. Learn how to use AI agents effectively for coding and system integration
3. Experiment with embedding AI capabilities into real workflows

## About the Developer

Software engineer using AI tools to practice and improve coding skills. Exploring how AI agents can assist with development, architecture decisions, and automation.

## AI Usage Guidelines

- **Proactively suggest AI improvements**: Whenever there's an opportunity to use AI agents, LLM-powered features, or automation that would be better with AI, flag it explicitly.
- **Think AI-first**: When designing features, consider whether an AI agent could handle it (e.g., market analysis, anomaly detection, natural language queries over portfolio data, automated alerts).
- **Educate as you build**: Explain *why* a given AI approach is used — not just what it does.

## Per-Response Requirements

### 1. Prompt Log — Context Annotation
After completing each response, append a context annotation to `prompt-log.txt` so the log is human-readable when reviewed later. Use the PowerShell tool or Write tool. Format:
```
Context : <one sentence — what goal this prompt was trying to accomplish>
Tags    : <comma-separated from: feature | bug-fix | config | learning | refactor | question | ai-integration>
```

### 2. Claude Usage Feedback (only when meaningful)
Add a **Claude Tip** section only when there is something genuinely useful to say — a concrete prompt improvement, a specific Claude feature that would have materially helped, or a reusable automation opportunity. Skip it entirely for routine responses where no actionable insight exists. Never add boilerplate tips.

## Prompt Log

Every user prompt is automatically recorded in `prompt-log.txt` (hook captures raw prompt + session + timestamp). Claude appends context after each response.

## Project Structure

_To be defined as the project grows._

## Tech Stack

_To be defined._
