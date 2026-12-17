# 0001 · Owner decisions, 17 December 2026

Decided by Rajeev.

| Decision | Consequence |
|---|---|
| GitHub repo rajdac/rsinghsolutions is public (free plan) | Strict rules on secrets and paid files; GHCR images stay private |
| Razorpay after the development MVP (stage P1) | M5 uses a test payment step; M6 is a services-only release |
| Local n8n for development, VPS n8n for staging and live | Workflows are built locally first; VPS testing uses a separate project |
| Keep the `beginer` folder | Same path in both assistants |
| Use Claude Code and Codex in one folder | One writer per file; one builds, the other reviews |
| planning/full_details.html is the master plan | Plan changes go there |
| The main planning files are public on GitHub, without planning/archive/ (evening of 17 Dec, replaces "local only") | Server details, the n8n address, business strategy and draft price lists were removed; they stay in planning/private-details.md and the archive on the Mac |
| No Supabase, Vercel or n8n Cloud | Everything self-hosted on the existing VPS |
| Hermes Agent is a candidate for M16, not the MVP | Evaluate after launch |
| Draft product formats: PDF for B01, B02, F01; ZIP (workflow file, setup guide, sample data) for T01, T02 | M3 and M4 build to these formats |
| A few ebooks and media, up to 50 GB over the first six months | Folders and rules are in assets/README.md; no separate media service for now |
