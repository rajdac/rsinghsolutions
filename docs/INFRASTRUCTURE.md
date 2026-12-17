# Infrastructure
Local (owner's Mac, Intel, 16 GB): Next.js 3000, Compose Postgres 5432, Redis 6379, Mailpit SMTP 1025 and inbox 8025, local n8n 5678. Loopback only. Docker client 29.10.2, engine 29.7.2; start with a 4 GB Docker memory budget.
VPS (confirmed reachable 17 Dec 2026): Linux, 4 vCPU, 8 GB, 200 GB, Coolify, Docker, Cloudflare, n8n with its own PostgreSQL, Ollama llama3.2:3b. The VPS n8n is live. Provider and access details are in planning/private-details.md (local only).
Measured 17 Dec 2026, one idle snapshot: 1.9 GiB of 7.8 GiB memory used, 5.9 GiB available, 4 GiB swap almost unused, 173 GB disk free (11% used). Measure again before M2 while Ollama is answering, because a loaded model uses much more memory. Never expose Redis, Ollama, databases or workers publicly.
Testing: Vitest for logic, Playwright for journeys, keyboard and axe accessibility checks for UI changes. Later local ports: CRM 3001, LMS 3002, Python 8000.
Keep staging and live databases, queues, keys, files and recipients separate. On the VPS n8n, staging work uses its own project and test credentials. No credentials here.
Record backup reference, last restore test date and on-call owner after verification.

## Expected capacity

Estimates for the 4 CPU, 8 GB VPS, made 17 Dec 2026. The VPS itself has not been load tested; M2 replaces these with measured numbers.

| Request | Rough estimate |
|---|---|
| Simple pages (home, services, FAQ) | 300 to 1,000 per second |
| Pages using the database (orders, forms) | 50 to 200 per second |
| n8n workflows | A few per second, depending on the steps |
| Ollama answers | About one at a time, several seconds or more each |

At 50 requests per second, with one such request per visitor every 30 seconds, that is about 1,500 people at once.

Basis: the placeholder page served about 2,000 requests per second on the owner's Mac with no failures. The estimates are lower because the VPS has fewer cores, shares them with n8n and Ollama, and real pages are heavier.

Likely first limits: Ollama using the processor, large images and videos using the network, then memory when n8n, Ollama and the database are busy together. The signs for a larger server are in the S1 backlog in docs/ROADMAP.md.

## Media storage

Up to 50 GB is expected over six months. On 17 Dec 2026 the VPS had 173 GB free and the owner's Mac 33 GB, so the Mac cannot hold all of it. Folders and rules are in assets/README.md.
