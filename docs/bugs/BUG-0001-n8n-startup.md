# BUG-0001 · Local n8n startup

Reported by owner 17 Dec 2026, DEV-001, n8n 2.40.6 on Intel macOS with Node 26.15.0.

## Cause
Starting n8n failed at IsolatePool initialization. Loading isolated-vm directly showed a missing libllhttp 9.4 library. The Mac has 9.5. No repository commit caused this local dependency mismatch.

## Fix
Rebuilt a copy of isolated-vm with node-gyp against the installed Node headers, verified 6 × 7 returned 42, backed up the old binary and replaced isolated_vm.node locally. No code fix commit applies.

## Regression check
Start n8n with N8N_USER_FOLDER set to an empty temporary directory and N8N_LISTEN_ADDRESS=127.0.0.1. Verify /healthz/readiness returns ok and / returns HTTP 200 on port 5678. Both passed. Stop the test process. The missing Python environment still produces a warning.
