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
git clone [https://github.com/brianshef/free-local-ai-stack.git](https://github.com/brianshef/free-local-ai-stack.git)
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