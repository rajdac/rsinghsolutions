# Infrastructure
Local (owner's Mac, Intel, 16 GB): Next.js 3000, Compose Postgres 5432, Redis 6379, Mailpit SMTP 1025 and inbox 8025, local n8n 5678. Loopback only. Docker client 29.10.2, engine 29.7.2; start with a 4 GB Docker memory budget.
VPS (confirmed reachable 17 Dec 2026): Bluehost Ubuntu 24.04, 4 vCPU, 8 GB, 200 GB, Coolify, Docker, Cloudflare, Tailscale, n8n with its own PostgreSQL, Ollama llama3.2:3b. The VPS n8n is live.
Measure idle memory, swap and disk before M2. n8n and Ollama may already use most of the 8 GB. Never expose Redis, Ollama, databases or workers publicly.
Testing: Vitest for logic, Playwright for journeys, keyboard and axe accessibility checks for UI changes. Later local ports: CRM 3001, LMS 3002, Python 8000.
Keep staging and live databases, queues, keys, files and recipients separate. On the VPS n8n, staging work uses its own project and test credentials. No credentials here.
Record backup reference, last restore test date and on-call owner after verification.
