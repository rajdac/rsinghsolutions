# Security

This repository is public.

- Never commit: credentials, API keys, `.env` files, customer or lead data, paid ebooks or templates, n8n workflow exports, database dumps or backups.
- Secrets live only in local `.env` files, GitHub Actions secrets and Coolify.
- Paid files live in `products/private/` and private workflow exports in `automations/private/`. Git ignores both.
- If a secret is committed by mistake, treat it as leaked: rotate it first, then remove it from history.

To report a problem, contact the owner through the contact page on rsinghsolutions.com.
