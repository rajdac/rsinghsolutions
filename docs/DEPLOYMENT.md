# Release procedure
Repository: rajdac/rsinghsolutions, public (free plan). Confirm it exists and is empty before the first push. Never force-push.
Branch → checks → PR → approved merge → GitHub Actions → private GHCR image.
Public repo: Actions logs are public, so never echo secrets. Pull requests from forks get no secrets. Set the rsingh-web package to private after the first push and give Coolify a read-only token (read:packages).
Deploy exact digest manually through Coolify to staging.rsinghsolutions.com. Verify test flows and release SHA.
Owner approves promoting same digest to rsinghsolutions.com. The domain is active with no site yet; review Cloudflare records before pointing it at the VPS.
Record previous digests, config revision and backup reference. Restore previous compatible images on failure.
App rollback does not undo database changes. Rehearse restores in isolation.
Real checkout is enabled only in stage P1, after Razorpay activation and the commerce checks.
