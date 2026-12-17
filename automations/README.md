# Automations

- `private/` holds exports of the site's own n8n workflows. Ignored by Git.
- `personal/` holds personal automations. Ignored by Git.
- `n8n/README.md` (M4) lists each workflow, its trigger, test destination and retry notes, without exports or credentials.

Build on the local n8n first. On the VPS n8n, use a separate staging project and never change existing workflows.
