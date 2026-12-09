# PUSULA HUNT — Evidence-Driven Bug Hunting

PUSULA HUNT is a **minimal hunting protocol** for authorized bug bounty research. It is not a documentation system. The unit of work is an experiment, not a report.

## Core loop

```
scope → serious hypothesis → runnable test → result → next hypothesis
```

A finding is: **scope ID + runnable PoC + quantified impact**. A killed hypothesis is: **one line + test result**. Everything else is optional.

## Three hard limits

| Limit | Rule |
|---|---|
| Scope | No target code without a `KAPSAM.md` ID. |
| Mainnet | No mainnet writes, transactions, or signing. |
| Human approval | No submission or disclosure without a recorded human approval. |

`ARACLAR/hunt-check.ps1` checks these three in seconds. It does not write logs.

## What stays

- `ILKELER.md` — 30 principles, G0, values, patience, five user rules, repeat rule.
- `MERCEKLER.md` — 12 attack lenses with falsifiers.
- `HUNT.md` — one page: scope, current hypothesis, falsifier, test, result, next.
- `DENEYLER.md` — four columns: # / hypothesis / test / result.
- `KAPSAM.md`, `MODEL.md`, `KANIT/` — scope, system map, evidence.

## What does not exist

- No `DEFTER`, no `STATE`, no per-action gate logs.
- No 45-test compliance suite.
- No audit reports.
- No “coverage exhausted” or “no bugs” conclusion.

## Hypothesis quality

A hypothesis is serious only if it has all five:

1. mechanism,
2. falsifier,
3. impact,
4. novelty (new lens/question/diff),
5. an action that can be run now.

There is no quota. Do not create hypotheses to fill a quota.

## Stopping

The only valid endings are:

- a validated finding,
- a hypothesis killed by a test,
- a human “stop”.

“Scope exhausted”, “full scan”, “no bugs here”, and “hypotheses finished” are **violations**, not conclusions. A research session may take days.

## Quick start

1. Copy `HUNT.md` and `DENEYLER.md` into your target folder.
2. Fill `KAPSAM.md` with the program’s frozen scope and session-scope IDs.
3. Read `ILKELER.md` and `MERCEKLER.md`.
4. Pick one serious hypothesis; run the test; update `HUNT.md` and `DENEYLER.md`.
5. Repeat. Documentation must stay under 10% of the session.

## License

MIT — see `LICENSE`.
