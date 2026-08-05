# Systematic Debugging

> 加载时机：bug reports, failed tests, failed builds, runtime errors, flaky behavior.

## Principle

Do not guess-patch. Debugging reliability comes from evidence:

```
Reproduce -> Isolate -> Fix -> Verify
```

This flow overrides the normal edit flow for bug fixes.

## Phase 1: Reproduce

Goal: make the failure observable.

Collect:

- Exact input or action.
- Expected behavior.
- Actual behavior.
- Error output or stack trace.
- Environment details when relevant.

If the failure cannot be reproduced locally, use the strongest available substitute: failing test output, logs, screenshots, CI logs, or user-provided reproduction. State the limitation.

Gate: do not claim a fix can be verified without a reproduction or substitute evidence.

## Phase 2: Isolate

Goal: identify the smallest likely root cause.

Actions:

- Compare expected vs actual behavior.
- Search for recent or related code paths.
- Find a working example in the repo.
- Reduce to the responsible file, function, condition, or data shape.
- Form one concrete hypothesis.

Gate: do not edit broadly without a root-cause hypothesis tied to evidence.

## Phase 3: Fix

Goal: apply the smallest root-cause fix.

Rules:

- Fix the cause, not only the symptom.
- Keep unrelated refactors out.
- Add or update a regression test for L1+ when feasible.
- If the hypothesis changes, return to Isolation instead of stacking patches.

## Phase 4: Verify

Goal: prove the original failure is gone and no obvious regression was introduced.

Verify:

- Original reproduction or substitute evidence no longer fails.
- Relevant tests pass.
- Broader build/test/lint/type-check runs when scope warrants it.
- New regression test fails before the fix and passes after when practical.

Report failures honestly. If verification is partial, say exactly what remains unverified.

## Stop Conditions

Stop and ask or escalate when:

- No reproduction or substitute evidence exists.
- Root cause remains unknown after focused isolation.
- The issue appears production-only or dependency-owned.
- Three fix attempts fail.
- The fix touches security, data integrity, or production behavior; reclassify as L3.
