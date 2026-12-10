# CAMPAIGN — <area>

> Target instance only. The system repository ships this as a blank template; never put a live campaign in the system repo.

**Status:** ACTIVE | SATURATED | PAUSED | CLOSED

## Scope

| ID | Path | In/Out |
|---|---|---|
| | | |

> Only scope IDs from the program table. An unresolved path is out until a human decision.

## Model

- Actors:
- Assets and value flows:
- Invariants:
- Trust boundaries:
- Entry points:

## Doctrine

- **Assume nothing, question everything.** Reopen prior “safe” assumptions under new roles, order, state, and composition.
- **Hunt trust boundaries and call filters.** Follow origin → call → filter → dispatch → egress; a file is not a boundary.
- **Adversarial reasoning.** Where do authorized and unauthorized access mix? What breaks when two safe components compose? Which guarantee fails when order, time, or role changes?
- **Recursive.** Every failed hypothesis yields new information; find the root cause and its variants.
- **Evidence-driven.** Separate verified, untested, and eliminated; do not produce false positives; do not eliminate an untested hypothesis on the first failure.
- **No shallow closure.** “No vulnerabilities found” is not “No vulnerabilities exist”. State what was proved, eliminated, and still untested.
- **Composition.** Turn low-impact behaviors into a high-impact chain; reason about call filter + origin + state + economic outcome together.

## Lead queue

| Lead | Status | One-line |
|---|---|---|
| | | |

> Exactly one lead is `ACTIVE`. The model selects it; the human may veto.

## Saturation criteria

- [ ] In-scope entry points and trust boundaries are modeled.
- [ ] Three lenses tried: state/order, actor/permission, value/composition.
- [ ] No `OPEN` lead remains.
- [ ] Generation block written: generators, three candidates, why none passed.
- [ ] Human decision recorded.

> Saturation is local. Global “scope exhausted” is forbidden.

## Human decisions

- Campaign choice:
- Scope exceptions:
- Stop/continue:
