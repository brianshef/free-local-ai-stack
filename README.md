# Free Local AI Stack (Windows 11 + WSL2)

A **$0, local-first agentic coding stack** using FOSS tools: **Rancher Desktop**, **Docker Compose**, **OmniRoute**, **OpenCode**, and **Ollama** (with free cloud tiers prioritized and local GPU fallback).

## ⚠️ Important ToS Safety Warning
**Do NOT connect Google Antigravity OAuth to OmniRoute.** Proxying Antigravity OAuth through third-party tools can result in account restriction.
Instead, always use a standard **Google AI Studio API key** from [aistudio.google.com/apikey](https://aistudio.google.com/apikey).
- Note: Newly generated AI Studio keys may start with `AQ.` (or the older `AIza`).
- If OmniRoute's built-in Gemini preset rejects the `AQ.` prefix, add it as an **OpenAI Compatible** provider instead:
  - **Base URL:** `https://generativelanguage.googleapis.com/v1beta/openai`
  - **API Type:** Chat Completions
  - **Models Path:** `/models`

## Quick Start
```bash
git clone https://github.com/brianshef/free-local-ai-stack.git
cd free-local-ai-stack
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

## Free Cloud API Keys
1. Google AI Studio (Gemini): aistudio.google.com/apikey
1. OpenRouter (:free models): openrouter.ai/keys
1. Groq: console.groq.com/keys

### Adding Ollama Self-Hosted in OmniRoute
- Provider Type: OpenAI Compatible
- API Type: Chat Completions
- Models Path: /models
- Base URL: http://<WIN_IP>:11434/v1 (printed by setup.ps1)
- Model: qwen2.5-coder:7b

### Recommended coding-free-ladder Priority Order
1. Google AI Studio (Gemini) — Free tier (gemini-2.5-flash / flash-lite)
1. OpenRouter (:free) — Free coding models
1. Groq — Fast free fallback
1. Ollama Cloud (optional)
1. Ollama Self-Hosted (qwen2.5-coder:7b) — Local fallback floor (no rate limits)

## Troubleshooting
- WSL2 can't reach Ollama (`11434`): Add a Windows Firewall inbound rule allowing TCP port `11434` on your private/WSL network interface.
- Slow local fallback cold starts: `setup.ps1` sets `OLLAMA_KEEP_ALIVE=-1` so the model stays warm in VRAM.
- Slow cloud responses or `429` errors: Check failover logs with:

```Bash
docker logs --tail 30 omniroute
```

## Top 10 Free AI Agent Skill & Enhancement Repositories

You can extend OpenCode (and other coding agents) with free, open-source agent skills, workflow templates, and prompt patterns from these popular GitHub repositories:

| # | Repository | What It Gives You | Best For |
| :--- | :--- | :--- | :--- |
| **1** | **Superpowers** (Jesse Vincent) | End-to-end engineering methodology: brainstorming, planning, TDD, systematic debugging, Git worktrees, and code review. | Giving your agent a disciplined, senior-engineer workflow. |
| **2** | **Skills for Real Engineers** (Matt Pocock) | Pick-and-choose workflow skills (`grill-me`, `to-spec`, `to-tickets`, `implement`, `code-review`, `domain-modeling`). | Borrowing pragmatic engineering workflows one task at a time. |
| **3** | **ECC** (Affaan Mustafa) | All-in-one pack with 290+ skills, specialized agents, command shims, cross-session memory, and AgentShield security scanning. | Maximum raw capabilities, hooks, and persistent memory. |
| **4** | **Awesome LLM Apps** ([`Shubhamsaboo/awesome-llm-apps`](https://github.com/Shubhamsaboo/awesome-llm-apps)) | 100+ open-source AI agents, RAG apps, and standalone utility skills compatible with Gemini, Qwen, Llama, and OpenAI-compatible APIs. | Installing standalone utility skills or studying full agent apps. |
| **5** | **Agent Skills** ([`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills)) | Production-focused software engineering skills installable individually via the Skills CLI (`npx skills add addyosmani/agent-skills --list`). | Adding targeted production skills (like TDD) without a huge bundle. |
| **6** | **prompts.chat** ([`f/prompts.chat`](https://github.com/f/prompts.chat)) | The largest community-curated prompt library across Gemini, Qwen, Llama, GPT, and Claude. | Quick, reusable system prompts and role templates. |
| **7** | **Fabric** ([`danielmiessler/fabric`](https://github.com/danielmiessler/fabric)) | Free CLI framework for organizing and chaining reusable AI prompt "patterns" (summarization, coding, analysis, security). | Terminal-first prompt chaining and automation. |
| **8** | **Prompt Engineering Guide** ([`dair-ai/Prompt-Engineering-Guide`](https://github.com/dair-ai/Prompt-Engineering-Guide)) | Open-source reference for prompt engineering, context engineering, and tool-calling patterns. | Writing tighter prompts for smaller local models like `qwen2.5-coder:7b`. |
| **9** | **Awesome AI Agents** ([`e2b-dev/awesome-ai-agents`](https://github.com/e2b-dev/awesome-ai-agents)) | Curated directory of open-source autonomous AI agent frameworks, sandboxes, and tools. | Discovering new free agent runtimes and tools. |
| **10** | **Awesome MCP Servers** ([`punkpeye/awesome-mcp-servers`](https://github.com/punkpeye/awesome-mcp-servers)) | Curated list of Model Context Protocol (MCP) servers for connecting agents to Git, SQLite, filesystems, browsers, and APIs. | Giving OpenCode direct tool access to local apps and data. |