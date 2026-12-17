---
name: rs-brainstorm
description: Work out what to build with the owner before any code. Use for a new feature, page, product, automation, service or any area the RSingh Solutions project has not tried before, when the same functionality keeps being reworked, or when the owner says brainstorm or grill me. Use this instead of superpowers:brainstorming in this project.
---

The goal is a shared understanding and a short design the owner has approved. No product code, installs or scaffolding before that. Small clear fixes skip this skill.

## 1. Look first

Read the feature's check in docs/FEATURES.md, the milestone, docs/GLOSSARY.md, docs/decisions/, the "Lessons" in earlier milestone files and the code involved. For outside tools, check current official documentation.

Find facts yourself. Ask the owner only for decisions: goals, taste, money, risk, priorities. Never ask what the project already answers.

## 2. Understand why

Say back in a few lines what you think they want, who it is for, what exists today and any conflict you found. If the reason is not known, ask one open question about it with no options attached, because options steer the answer. Make it the only question in that message and wait for the reply.

## 3. Grill in short rounds

- Ask up to three numbered questions per round, only ones that do not depend on each other. If one answer changes the rest, ask it alone. If the owner asks for one at a time, do that.
- With each question give your recommended answer and the reason, worded so that "yes" accepts it. Explain it in plain words.
- Ask only when the answer changes what gets built. Otherwise state your choice so it can be corrected. Code structure and file placement are your calls to state, not questions.
- Test the idea with concrete cases: an empty cart, a repeated form, a failed email, a phone at 375 px, an outage.
- Challenge vague or clashing words. Agree one term and add it to docs/GLOSSARY.md straight away.
- If what the owner says does not match the code or docs, show both.
- After each part, play back what was decided. Mark what the owner said and what you assumed.

Stop when no open question would change the result. If the topic is really several projects, agree an order and take one at a time.

## 4. Show or try

Use a text sketch or mockup for anything visual. When talking cannot settle a question, offer a small throwaway prototype that answers that one question. Use fake data, keep it out of the main code, and write down what it taught. Keeping any of its code is a new decision.

## 5. Choose an approach

Show two, or at most three, real approaches with cost, risk and effect on the 8 GB VPS and the plan budgets. Recommend the simplest that passes the feature's check. If only one makes sense, say why. Use rs-architect for a new service, dependency, data model or boundary. The owner picks.

## 6. Write the short design

Save it as docs/designs/<ID>-<name>.md, one page where possible: why, what success looks like, not doing, approaches and the choice, decisions, how it will be tested (existing seams first), open risks. Separate owner decisions from your assumptions. The repository is public, so leave out private details.

Reread it as a builder who missed the conversation and close the gaps. Then ask the owner to approve the document itself. A yes to an earlier idea is not approval of the design.

Add a docs/decisions/ record only when the choice is hard to reverse, would surprise a later reader and had a real alternative.

## When work keeps going round

Use this at the third round of changes to the same functionality, counting earlier sessions shown in git log and docs/log/. Small planned steps that each move forward do not count.

1. Tell the owner in one or two lines what keeps changing, and suggest stepping back. If they prefer to continue, continue.
2. List what each round changed and why it did not settle.
3. Find the cause. A bug that returns needs Superpowers systematic-debugging. An unclear goal needs the question rounds above. A design that no longer fits needs rs-architect. Work that has outgrown one page needs "Large projects" below.
4. Agree what "done" looks like with a check, update the design, then continue. Record the lesson.

## Large projects

Use the full method when the work is too big for one session or one page, such as scaling past the VPS, complex RAG, a move to AWS or Azure, Kubernetes, Kafka, a data warehouse, or many linked pipelines and background jobs. Check the trigger in the S1 backlog (docs/ROADMAP.md) first, with measurements.

1. Write the destination and keep a decision map in the design document: decided, still open, not yet clear, out of scope. Settle one open decision per session.
2. Research facts from current official sources and prototype the riskiest part first.
3. Write the full design, adding cost per month, security and data access, migration steps, rollback, and how success is measured against today's system.
4. Have the other assistant read it as the builder and list what is missing. Then ask the owner to approve it.
5. Split it into milestones that each leave a working system.

## After approval

Write the plan (Superpowers writing-plans) and build with rs-feature.

Ideas adapted from Superpowers brainstorming (obra/superpowers) and Matt Pocock's grilling, domain-modeling and prototype skills (mattpocock/skills), both MIT.
