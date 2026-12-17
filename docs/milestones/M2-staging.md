# M2 · Private staging

**Working days** 7 · **Budget** 5 hours · **Scope** DEP-001 · GitHub Actions, GHCR and Coolify

## Deliverable

A restricted HTTPS preview at staging.rsinghsolutions.com and a demonstrated rollback.

Requires owner-authorized GitHub, Coolify and Cloudflare access plus a known-good baseline image. See docs/DEPLOYMENT.md.

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 7 | Build a Docker image, deploy to protected staging via Coolify and revert a harmless change. | Record both release digests and rollback result. |

## Tasks

- [ ] Carried over from M0: measure VPS memory again while Ollama is answering, read-only. Confirm the BUG-0002 fixes in a full image build and a live CI run.
- [ ] With owner approval, run a short, gentle load test on the staging site and record requests per second, response time and memory. Baseline on the owner's Mac, 17 Dec 2026, placeholder page, test tool on the same machine: about 2,000 requests per second, 99% answered within 35 ms.
- [ ] Review CI configuration, Linux target, Docker build context and exclusions. Build and smoke-test the merged commit before publishing the private image.
- [ ] Record GHCR digest and configure read-only registry access in Coolify. Use isolated staging credentials, data and recipients.
- [ ] Configure staging DNS, TLS, access restrictions and health probe. Rehearse switching between two known images.

## Acceptance tests

- [ ] Confirm anonymous access is challenged or denied and owner access works. Verify hostname and running digest.
- [ ] Run the M1 journeys on staging. Revert a harmless change and record both digests and the result.
- [ ] Confirm production DNS, n8n, its PostgreSQL database and Ollama still operate as before.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record failures and skipped checks.
- [ ] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [ ] Stage reviewed paths only. Suggested checkpoint message: `ci: verify private staging and rollback`. Record the actual commit SHA from `git rev-parse HEAD`.
- [ ] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner and reviewer: pending
- Test results and evidence links: pending
- Open issues and retest date: pending
- Approval and date: pending
- Commit SHA and release digest if applicable: pending

[Next milestone](M3-products.md)
