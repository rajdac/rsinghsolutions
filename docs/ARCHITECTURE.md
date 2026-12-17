# Architecture
Frontend first. Next.js, React and TypeScript in apps/web. pnpm workspace. Backend owns amounts, order state and access grants.
Use fixtures first. Add Drizzle and PostgreSQL, Redis for public cache, pg-boss for jobs and apps/worker when required.
Payments sit behind one server-side interface. M5 uses a test implementation that works only locally and on staging. P1 adds Razorpay behind the same interface.
n8n handles integrations and reporting. Develop on the local Mac n8n; staging and live use the VPS n8n. Its existing DB remains separate. The application saves each lead before calling n8n.
Paid files live in private object storage, never in Git or the image. Locally they sit in products/private/, which is ignored.
Later: CMS and blog, CRM, LMS, Jev, Ollama and optional pgvector. No Supabase service.
Traceability: every request gets a request ID that appears in server logs and as a reference on error pages (M1). /api/health reports the running commit SHA (M2). Images are tagged with the commit SHA. Worker jobs log the order or lead ID they handle (M5). Logs never contain secrets or customer details.
Each tool and the reason for it: [TECH-STACK.md](TECH-STACK.md).
