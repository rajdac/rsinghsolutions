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

Commit messages: `type: ID short summary`, for example `feat: W01 homepage hero` or `fix: BUG-0003 cart rounding`. Log each finished task in docs/log/ and each bug in docs/bugs/.
Types: feat, fix, docs, chore, ci, test, content, release.
