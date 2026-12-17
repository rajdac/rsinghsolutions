---
name: rs-feature
description: Implement or review one approved RSingh website feature by ID.
---

Read Current and the matching check in docs/FEATURES.md. Inspect status and agree on file ownership. In review mode report findings only. Otherwise implement the smallest scoped change, run the relevant test (agree the seams first and test behaviour through public interfaces, not internals; use docs/GLOSSARY.md terms), and report files, evidence and remaining risks. The repository is public: never stage secrets, .env files, paid files or real customer data, and check the staged diff before committing.

## New or unfamiliar work

1. Brainstorm with the owner before any code (Superpowers brainstorming). Ask one question at a time, check current official documentation, and compare at most two options with their costs and risks. Use rs-architect if a service, dependency, data model or boundary is involved.
2. Read "Lessons" in the earlier milestone files and the related docs/bugs/ records. Say which ones apply.
3. Write a short plan with a check for each step, and get the owner's approval. If something is uncertain, try it first in a small throwaway test outside the main code.
4. Build in small steps on a branch, with a test or visible result for each.
5. Have the other assistant review it as below, then record what was learned.

## Reviews

The assistant that did not write the code reviews it, findings only, with no file changes.

1. Requirements review: compare the work with its check in docs/FEATURES.md and the milestone file. Look for missing evidence and documents that disagree.
2. Code review: look for defects in the diff, including inactive templates, configuration and ignore rules.
3. Report each finding with severity, file and line, how it was reproduced, and which checks were not rerun. End with a clear recommendation.

The builder then reproduces each finding before changing anything, makes the smallest fix, and tests the old and new behaviour. Record a real bug in docs/bugs/ and the review result in the milestone file. Put anything deferred on the task list of the milestone that will do it. If a finding is wrong, say why.

Check these, because the M0 reviews found problems there:

- A fresh clone must install, type check, build and start. Files already on this Mac can hide a failure, such as generated Next.js types.
- Start commands must run from the folder that holds the build (apps/web).
- A new private file type goes in both .gitignore and .dockerignore.
- The same decision must not carry different dates or milestones in two documents.
