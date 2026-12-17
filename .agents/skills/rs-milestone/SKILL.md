---
name: rs-milestone
description: Save, publish, close or recover work on the RSingh Solutions project. Use when the owner wants to commit or push changes, finish or accept a milestone, tag it, or find, compare or restore files from an earlier milestone.
---

Read Current in docs/MVP.md first. The exact Git commands are in README.md, under "Everyday Git" and "Find or recover an older version". The repository is public.

## Save and publish

1. `git fetch`, then `git status`. Stop and ask if there are changes nobody in this task made.
2. If code changed, run `pnpm lint`, `pnpm typecheck` and `pnpm build`. Do not commit a failure as finished work.
3. Update the docs listed under "Keep docs current" in AGENTS.md.
4. `git add` the files by name. Read `git diff --staged` for secrets, customer data, private paths and paid files.
5. Commit with a message in the CONTRIBUTING.md pattern, `type: ID what changed`.
6. Ask the owner before `git push`. Afterwards compare `git rev-parse HEAD` with `git ls-remote origin refs/heads/<branch>` and report the result.

The owner is learning Git. If they want to run a step themselves, leave the change uncommitted, give one command at a time, say what they should see, and do not touch files until they finish.

## Close a milestone

1. Go through every task and acceptance test in the milestone file. Record the result of each one, including failures and checks not run.
2. Ask the other assistant for a requirements review and a code review, as described under "Reviews" in the rs-feature skill. Fix or record each finding.
3. Look back before closing. Run the structure health check in rs-architect. Ask what failed, what was slow and what the code or architecture now needs. Put each lesson in the skill, test or doc that would have caught it, propose at most three improvements to the owner, and record the lessons under "Lessons" in the milestone file.
4. Add anything deferred to the task list of the milestone that will do it.
5. Show the owner the requirements, results and known limits, then ask whether they accept. Only their own clear yes counts. "Done" or "ok" to another question is not acceptance.
6. After they accept, record name and date in the milestone file. In docs/MVP.md update Current, the status table and the Checkpoint column (tag name). Update the status in PROJECT_CONTEXT.md and add a log line.
7. Commit, then tag that commit: `git tag -a m0-accepted -m "M0 accepted"`, using the milestone's number.
8. With the owner's approval, push the branch and then the tag: `git push origin m0-accepted`. Check both on GitHub.
9. Start the next milestone in a new session.

Never move or delete an accepted tag. If something was missed, fix it in a new commit.

## Recover earlier files

1. Run `git tag` to find the milestone. If it has no tag, search `git log --oneline --grep="<ID>"`.
2. List, open or compare first with `git ls-tree`, `git show` and `git diff`. These change nothing.
3. Before `git restore --source=<tag> <file>`, check that the file has no uncommitted edits, tell the owner it will be replaced, and get a yes.
4. Show `git diff`, then save it as above.

Git has no copy of ignored files: planning/archive/, products/private/, automations/private/, automations/personal/ and .env files. Say so and point to the owner's backup. Never run `git clean`, `git reset --hard` or `git push --force`.
