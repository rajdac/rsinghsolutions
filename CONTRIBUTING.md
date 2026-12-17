# Working on this project

Two assistants (Claude Code and Codex) and the owner share this folder.

1. Read docs/MVP.md → Current. Work on one feature ID at a time.
2. Check `git status` first. One writer per file. Don't switch branches during someone else's task.
3. Create a branch: `feat/W01-homepage`, `fix/...`. Docs-only updates may go on main.
4. Make the smallest change that passes the feature's check. Run lint, type checks, tests and build.
5. Check the staged diff for secrets, paid files and personal data. The repo is public.
6. Open a pull request with the feature ID, tests run, screenshots, risks and rollback.
7. The other assistant reviews (Claude `code-review` plugin, or Codex `/review`). The owner merges.
8. Update the docs listed in AGENTS.md ("Keep docs current") in the same commit, then Current in docs/MVP.md with evidence and one next action.

Log each finished task in docs/log/ and each bug in docs/bugs/.

## Commit messages

Write `type: ID what changed`, for example `docs: DEV-001 list exact tool versions`.

| Type | Use it for | Example |
|---|---|---|
| feat | A new feature | `feat: W01 add homepage hero` |
| fix | A bug fix | `fix: BUG-0003 correct cart total rounding` |
| docs | Documents | `docs: DEV-001 list exact tool versions` |
| test | Tests only | `test: W04 cover the savings calculator` |
| content | Product or page text | `content: B01 add sample pages` |
| chore | Setup and tools | `chore: DEV-001 update ignore rules` |
| ci | Automated checks and builds | `ci: DEV-001 run lint on pull requests` |
| release | A release | `release: M6 record live version` |

- Start with an action word, stay under about 70 characters and keep one topic per commit.
- IDs come from docs/FEATURES.md, or docs/bugs/ for a bug.
- Messages are public, so never include passwords, customer names or private details.
