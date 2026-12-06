<div align="center">

# Self-Hosted AI & Automation Starter Kit (n8n + Postgres 16 + Caddy + Ollama)

[![Vespori Savings](https://vespori.com/api/badge?saved=2208&apps=6)](https://vespori.com/tools/saas-tax-calculator)
[![License: MIT](https://img.shields.io/badge/License-MIT-cyan.svg)](#license)

**Replace `$2,208+/yr` in recurring Zapier, Make, and proprietary SaaS bills with a hardened `$4–$6/mo` Docker stack you control end-to-end.**

[Live SaaS Tax Calculator](https://vespori.com/tools/saas-tax-calculator) ·
[AI Cache Tax Calculator](https://vespori.com/tools/ai-api-cost-calculator) ·
[1-Click Stack Generator](https://vespori.com/tools/stack-generator) ·
[Free 10-App Swap PDF ($0)](https://vespori.com/free)

</div>

---

## Why This Stack

| Proprietary SaaS | Typical Cost | Open-Source Replacement Included |
| :--- | :--- | :--- |
| Zapier Pro / Make Team | `$99–$298/mo` | **n8n Self-Hosted + Postgres 16** (`docker-compose.yml`) |
| Manual Nginx / SSL setup | Hours of config | **Caddy 2 Auto-HTTPS + Security Headers** (`Caddyfile`) |
| Unvalidated webhook glue | Fragile zaps | **7-Node Lead Triage Router** (`workflows/webhook_to_ai_slack.json`) |
| Cloud prompt-cache timeouts | `$59+/mo` pause tax | **Local Ollama Hybrid Guide** ([Free Claude Code Alternative](https://vespori.com/alternatives/free-claude-code-alternative)) |

## Included Files

- `docker-compose.yml` — Hardened n8n + Postgres 16 + Caddy 2 stack with `EXECUTIONS_DATA_PRUNE=true`, `N8N_PROXY_HOPS=1`, and connection-pool limits (`DB_POSTGRESDB_POOL_SIZE=10`).
- `Caddyfile` — Minimal Auto-HTTPS Let's Encrypt reverse proxy with WebSocket streaming and strict security headers (`HSTS`, `nosniff`, `Referrer-Policy`).
- `.env.example` — Clean environment template (zero hardcoded credentials).
- `workflows/webhook_to_ai_slack.json` — Ready-to-import 7-node n8n workflow with Sticky Note setup instructions, regex validation, `200`/`400` JSON responses, and Slack webhook alert.
- `scripts/healthcheck.sh` — Quick health & resource diagnostic script (`docker compose ps`, `/healthz`, disk, and memory).

## 3-Step Quickstart (`Ubuntu 24.04` / `Docker Compose v2`)

```bash
# 0. Clone the official Vespori MIT starter repo
git clone https://github.com/vespori/self-hosted-ai-stack-starter.git
cd self-hosted-ai-stack-starter

# 1. Configure domain & generate fresh secrets
cp .env.example .env
# Edit .env with your domain and strong random keys (e.g. openssl rand -hex 32)

# 2. Boot Postgres 16, n8n, and Caddy Auto-HTTPS
docker compose up -d

# 3. Verify liveness & container health
./scripts/healthcheck.sh
```

Then open your configured `N8N_DOMAIN`, create your owner account, and import `workflows/webhook_to_ai_slack.json` (**Workflows → Import from File**).

## Free Browser Calculators & Guides (`Zero Login`)

- **Audit 16 Cloud SaaS Tools:** [vespori.com/tools/saas-tax-calculator](https://vespori.com/tools/saas-tax-calculator)
- **Simulate Claude 5-Min Prompt Cache Pause Tax:** [vespori.com/tools/ai-api-cost-calculator](https://vespori.com/tools/ai-api-cost-calculator)
- **Zapier vs. n8n 3-Year Break-Even:** [vespori.com/tools/zapier-vs-n8n-calculator](https://vespori.com/tools/zapier-vs-n8n-calculator)
- **Custom Docker Compose Stack Builder:** [vespori.com/tools/stack-generator](https://vespori.com/tools/stack-generator)
- **Free 10-App Swap Cheatsheet PDF (`$0`):** [vespori.com/free](https://vespori.com/free)
- **RustDesk Windows Install & Self-Hosted Relay Guide:** [vespori.com/alternatives/free-teamviewer-alternative](https://vespori.com/alternatives/free-teamviewer-alternative)
- **NocoDB Open-Source Airtable Alternative Guide:** [vespori.com/alternatives/free-airtable-alternative](https://vespori.com/alternatives/free-airtable-alternative)
- **Best Local TTS & Voice Cloning Guide (`Kokoro-82M`):** [vespori.com/alternatives/free-local-voice-cloning-alternative](https://vespori.com/alternatives/free-local-voice-cloning-alternative)

## Need Production Migration Help?

Maintained by **[Vespori](https://github.com/vespori) / FutureStack AI** (`hello@vespori.com`). Need your existing Zapier or Make workflows ported in 48 hours? See [Done-For-You n8n Migration](https://vespori.com/services/done-for-you-n8n-migration).

## License

MIT License — see [LICENSE](./LICENSE).
