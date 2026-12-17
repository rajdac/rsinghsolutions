# Bugs

One file per bug: `docs/bugs/BUG-NNNN-short-name.md`, copied from BUG-TEMPLATE.md. Use synthetic examples only; never paste customer data, emails or payment details (the repo is public).

Trace a bug with:
- `git log --oneline -- <file>` and `git blame <file>` to find the commit and PR that changed the code.
- The daily log in docs/log/ to find the task and assistant behind that commit.
- The release record (docs/releases/) and `/api/health` (shows the running commit, from M2) to see which version a user had.
- The reference ID on the error page, which matches the request ID in the server logs (from M1/M2).
