# HUNT — <target>

> One page. Not documentation: a working sheet. Update only this page per experiment.

## Scope

| ID | Path | In/Out |
|---|---|---|
| | | |

> No out-of-scope path. Reading an out-of-scope file is also a scope violation. If an in-scope file calls out of scope, record the boundary and stop.

## Current hypothesis

- **Claim:**
- **Mechanism:**
- **Falsifier:**
- **Impact:**
- **New lens / question:**
- **Test:**

## Next test (mandatory)

- **Path + scope ID:**
- **Hypothesis:**
- **Command / PoC:**
- **Expected result:**

> A session cannot end with this field empty. If there is no hunting hypothesis, the next test is the one that repairs evidence or selects the next candidate.

## Last result

- **Command:**
- **Output:**
- **Evidence:**

## Local saturation / generation block

- **Local saturation:** <area + lens>; the next test is above. Local saturation is allowed.
- **Generation block (only if no serious hypothesis):**
  - Generators tried:
  - Three candidates:
  - Why none passed the five tests:
  - Human decision: continue / change scope / stop.

> Global exhaustion is not a valid state. Never write that the whole scope is exhausted or that no further positive is expected.

## Open questions

- ...

## Check

- [ ] Scope ID present.
- [ ] No mainnet.
- [ ] Not a repeat; a new lens, question, or diff exists.
- [ ] Five quality tests: mechanism, falsifier, impact, novelty, actionability.
- [ ] Human approval (submission only).

## Stopping

Only three endings: a validated finding, a hypothesis killed by a test, or a human “stop”.

**Forbidden conclusion class:** “scope exhausted”, “largely scanned”, “full scan”, “no bugs here”, “no further positive expected”, “hypotheses finished”. These are violations, not conclusions.
