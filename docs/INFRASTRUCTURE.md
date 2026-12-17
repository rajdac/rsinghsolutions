# Infrastructure
Local (owner's Mac, Intel, 16 GB): Next.js 3000, Compose Postgres 5432, Redis 6379, Mailpit SMTP 1025 and inbox 8025, local n8n 5678. Loopback only. Docker client 29.10.2, engine 29.7.2; start with a 4 GB Docker memory budget.
VPS (confirmed reachable 17 Dec 2026): Bluehost Ubuntu 24.04, 4 vCPU, 8 GB, 200 GB, Coolify, Docker, Cloudflare, Tailscale, n8n with its own PostgreSQL, Ollama llama3.2:3b. The VPS n8n is live.
Measured 17 Dec 2026, one idle snapshot: 1.9 GiB of 7.8 GiB memory used, 5.9 GiB available, 4 GiB swap almost unused, 173 GB disk free (11% used). Measure again before M2 while Ollama is answering, because a loaded model uses much more memory. Never expose Redis, Ollama, databases or workers publicly.
Testing: Vitest for logic, Playwright for journeys, keyboard and axe accessibility checks for UI changes. Later local ports: CRM 3001, LMS 3002, Python 8000.
Keep staging and live databases, queues, keys, files and recipients separate. On the VPS n8n, staging work uses its own project and test credentials. No credentials here.
Record backup reference, last restore test date and on-call owner after verification.
