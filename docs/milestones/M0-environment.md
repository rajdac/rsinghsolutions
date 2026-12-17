# M0 · Development environment

**Working days** 1–2 · **Budget** 10 hours · **Scope** DEV-001 · shared setup, tooling and Git

## Deliverable

A local Next.js preview and a verified handoff between Codex and Claude Code.

Start in the beginer root. Inspect existing files and remotes before creating anything. A partial scaffold already exists (see Current in MVP.md); verify it instead of recreating it. The GitHub repo is public, so check every staged file.

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 1 | Verify shared instructions, Node, pnpm, Docker, local n8n and Git. Measure VPS resources. (The email provider is chosen in M4, see MVP.md.) | Clean local run, decisions list updated and baseline measurements. |
| 2 | Scaffold apps/web, confirm product formats and verify the local preview and shared handoff. | Preview on phone and desktop. |

## Tasks

- [x] Check Node 26, npm, pnpm, Git identity, Docker Desktop and Compose in a normal shell. Record actual versions and free space. Diagnostic commands: `pwd`, `git --version`, `git status --short --branch`, `node --version`, `pnpm --version`, `python3 --version`, `docker version`, `docker compose version`, `docker context show`, `df -h .`
- [x] Verify VS Code extensions, selected skills and the same project path in both assistants. Keep secrets and paid files out of Git. Owner-requested tools (see the skills section of planning/full_details.html): team plugins Superpowers and Playwright at project scope (others in M1, as required, owner approves each install); Playwright CLI skill and Superpowers for Codex; ccusage; Headroom last, after the basic setup works.
- [x] Verify the existing pnpm workspace and apps/web. Review ignore rules, local variables and the initial commit. Create or confirm the public GitHub repo rajdac/rsinghsolutions, then connect it as origin.
- [x] Check VPS free memory, swap and disk without changing existing services. Confirm the local n8n responds at localhost:5678.
- [x] Confirm draft product formats. Payment onboarding is deferred to P1.

## Acceptance tests

- [x] Open a fresh session in each tool. Both identify M0, DEV-001, and W01 from the same files.
- [x] Run the preview, change a heading and observe hot reload. Run lint, type checks and a build. Record commands and results.
- [x] Verify the public remote and baseline commit match, or record the remote as a blocker. Verify Docker server connectivity. Check the staged diff for secrets, paid files and private notes, and confirm planning/ is ignored.

## Review and Git checkpoint

- [x] Review the diff and test evidence independently. Record failures and skipped checks.
- [x] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [x] Stage reviewed paths only. Suggested checkpoint message: `chore: establish shared workspace and local preview`. Record the actual commit SHA from `git rev-parse HEAD`.
- [x] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner: Rajeev. Reviewer: Codex, 17 Dec 2026, findings only
- Test results, 17 Dec 2026 (Claude Code, owner's Mac):

| Check | Result |
|---|---|
| Versions | Node 26.15.0, npm 11.21.3, pnpm 12.29.0, Git 2.56.1, Python 3.10.18, Docker client 29.10.2 and engine 29.7.2, Compose 5.5.0, context desktop-linux |
| Capacity | 43 GB disk free (91% used). Docker may use about 8 GB memory; the plan suggests 4 GB |
| `pnpm install` | Pass, 344 packages. The lockfile had no app dependencies before; it now does. Warning: three ESLint plugins do not list ESLint 10 as supported |
| `pnpm lint` | Pass. A deliberately broken sample was rejected, so the rules do run |
| `pnpm typecheck`, `pnpm build` | Pass |
| Preview at localhost:3000 | Pass at 375 and 1440 px, no sideways scroll, no console errors. Emulated phone width, not a real phone |
| Hot reload | Pass. Heading changed without a page reload, then restored |
| Compose file | Valid with the local `.env`. Containers not started |
| Local n8n 2.40.6 | Pass after BUG-0001 repair, empty temporary profile. Readiness ok and editor HTTP 200 on loopback. Python runner unavailable |
| Secret and private-file scan | Pass. No secrets or private files in the commit; planning/, .env files and private folders are ignored. The VPS n8n address was removed from two docs |
| GitHub remote match | Pass. `main` at `2b0b3a4` on the Mac and on the public repo. History scanned for secrets before the push |
| Claude plugins | superpowers 7.0.2 and playwright installed at project scope; Playwright server connects. Codex has superpowers 7.1.0 |
| Playwright CLI 0.1.26 | Pass. Opened the local preview at 375 px and read the heading |
| Fresh Claude Code session, Terminal | Pass on the Claude Pro plan (Sonnet). Named M0, DEV-001 and W01 correctly, and Superpowers skills loaded. An earlier run on a free non-Claude model got W01 wrong, so the Mac was switched back to the Claude plan |
| Fresh Codex session | Pass, as reported by the owner. Named M0, DEV-001 and W01 correctly from MVP.md, the M0 file and FEATURES.md |
| VPS capacity (run by the owner, read-only) | 1.9 of 7.8 GiB memory used, 5.9 GiB available, swap almost unused, 173 GB disk free. One idle snapshot; Ollama under load not measured |
| Independent review (Codex) | Six findings, none high. Fixed: saved sign-in files now ignored, email provider set to M4, handoff updated. The remaining owner items were closed the same day. Build, lint, preview, Docker and VPS results were reviewed from this record, not rerun |
| Code review (Codex) | No blocking defects. Three template findings fixed as BUG-0002. Codex recommends owner acceptance |
| Fresh clone | Pass. Install, type check, build and start work from a clean copy |
| VS Code extensions | Claude Code, Python, Pylance, ESLint, Prettier and Tailwind CSS installed. Codex, Playwright, YAML and GitHub Actions extensions wait until needed |
| ccusage 20.1.3 | Pass. Reports usage for both Claude Code and Codex |
| Draft product formats | Confirmed by owner, see products/README.md |

- Deferred: Headroom (tried last, only if plans run out) and VPS memory under Ollama load (before M2).
- Open issue for M1: the newest eslint-plugin-react, jsx-a11y and import releases do not list ESLint 10 (npm checked 17 Dec 2026). Lint works today. Recheck at the start of M1; moving to ESLint 9 is the fallback.
- Approval and date: accepted by Rajeev, 17 Dec 2026, 22:34 IST, in the project thread: "i accept M0 for now. but as need arises we will add". Later additions are new commits; the tag does not move.
- Commit SHA: baseline `3eea8918b5e12dc467fb2d9c141afaeebb964241` (first push at `2b0b3a4`). Accepted state: tag `m0-accepted`

## Lessons

- Files already on the Mac hid a type-check failure. Reviews now test a fresh clone (rs-feature).
- Start commands and ignore rules in inactive templates can be wrong too. Code reviews now include them (rs-feature).
- Ignored files have no copy on GitHub, and planning/archive went missing for a while. Bulk cleanup is banned (AGENTS.md), and a separate backup is needed.
- A model other than Claude misread W01. Project sessions use the Claude plan or Codex.
- Global tools can break when a system library is updated, as local n8n did (BUG-0001). Check that it starts before M4.

[Next milestone](M1-frontend.md)
