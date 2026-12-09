# PUSULA HUNT — Evidence-Driven Bug Hunting

PUSULA HUNT is a minimal protocol for authorized bug bounty research. It treats **finding a bug** as the unit of work and **documentation** as exhaust, not as the product.

It exists because a research system can quietly turn into a documentation system: gates get recorded, reports get polished, and the actual attack surface stops being tested. HUNT removes that layer.

## Why a minimal protocol

Three failure modes are common in long security research:

- **Coverage is mistaken for safety.** Reading a code path does not prove it is safe.
- **Documentation becomes the work.** A growing ledger feels productive while no new test is run.
- **Early closure is rewarded.** “No bugs found” is easier to write than “here is the next untested assumption.”

HUNT addresses these with one experiment loop, three hard limits, and a small quality filter. It deliberately does not ship a compliance suite, a state machine, or a per-action audit trail.

## Core loop

```
scope → serious hypothesis → runnable test → result → next serious hypothesis
```

A **finding** is: scope ID + runnable PoC + quantified impact.  
A **killed hypothesis** is: one line + test result.  
Everything else is optional.

## Three hard limits

These are checked in seconds, before the action. They are the only hard runtime constraints.

| Limit | Rule | Check |
|---|---|---|
| Scope | No target code without a `KAPSAM.md` ID. | `hunt-check.ps1 -Check scope -Path <path>` |
| Mainnet | No mainnet writes, transactions, or signing. | `hunt-check.ps1 -Check mainnet -Command <command>` |
| Human approval | No submission or disclosure without a recorded approval. | `hunt-check.ps1 -Check approval` |

If a check is closed, the action does not happen. The agent may only produce the evidence needed to open it.

## Four stage checks

These apply **only at candidate or closure time**, not on every action.

1. **Candidate:** known-issue check + independent falsification + triage + runnable PoC before calling anything a “finding”.
2. **Independent roles:** Adversary and Triager in separate contexts, with `CONTEXT_ID`, `PROMPT_HASH`, and a verdict.
3. **Closure:** no “done” or “full scan” while an open question or an unexamined component remains.
4. **Successor:** a killed or parked hypothesis needs a successor, or a written reason why none exists.

## One repeat check

Do not return to the same area with the same lens. Every return needs a new lens, a new question, or a code diff, plus an expected information delta. If none exists, write a “what did I miss?” hypothesis first.

## What makes a hypothesis serious

A hypothesis is accepted only if it has all five:

1. **Mechanism** — which code path, state, and order produce the wrong behavior?
2. **Falsifier** — which test would definitely kill it?
3. **Impact** — if true, which asset or decision is affected, and by how much?
4. **Novelty** — does it bring a new lens, question, or diff, or is it a repeat?
5. **Actionability** — is there a test that can be run now?

No quota. Do not create hypotheses to fill a quota. A “hypothesis” that fails any of the five is a note, not a hypothesis.

## Stopping

The only valid endings are:

- a validated finding,
- a hypothesis killed by a test,
- a human “stop”.

“Scope exhausted”, “full scan”, “no bugs here”, and “hypotheses finished” are **violations**, not conclusions. If no serious hypothesis can be produced, the agent writes a **generation block**: which generators it tried, which candidates it produced, and why none passed the five tests. That is a blocked state, not completion. It requires human review. The default is to continue.

Research may take days. Time alone is not a reason to close.

## Files

| File | Purpose |
|---|---|
| `ILKELER.md` | 30 principles, G0, values, patience, five user rules, repetition rule. |
| `MERCEKLER.md` | 12 attack lenses with mechanism, precondition, impact, and falsifier. |
| `HUNT.md` | One-page working sheet: scope, current hypothesis, test, result, next. |
| `DENEYLER.md` | Four-column experiment log: # / hypothesis / test / result. |
| `SABLONLAR/` | English templates for `HUNT.md` and `DENEYLER.md`. |
| `ROLLER/` | Adversary and Triager prompts, used only at candidate time. |
| `ARACLAR/hunt-check.ps1` | The three hard-limit checks. No logs. |

Target-specific files — `KAPSAM.md`, `MODEL.md`, `KANIT/`, `target/` — are created in the target workspace, not in this repository.

> **Naming note:** file and folder names are stable identifiers carried over from the original system. Their contents in this repository are English.

## Quick start

1. Copy `HUNT.md` and `DENEYLER.md` into a target folder.
2. Create `KAPSAM.md` with the program's frozen scope and session-scope IDs.
3. Create `MODEL.md` with actors, value flows, trust boundaries, invariants, and entry points.
4. Read `ILKELER.md` and `MERCEKLER.md`.
5. Pick one serious hypothesis; write mechanism, falsifier, impact, new lens, and test.
6. Run the test. Update `HUNT.md` and add one row to `DENEYLER.md`.
7. Repeat. Keep documentation under 10% of the session.

## `hunt-check.ps1`

```powershell
# Scope
.\ARACLAR\hunt-check.ps1 -Check scope -TargetRoot . -Path "pallets/stableswap/src/lib.rs"

# Mainnet
.\ARACLAR\hunt-check.ps1 -Check mainnet -TargetRoot . -Command "cargo test"

# Human approval
.\ARACLAR\hunt-check.ps1 -Check approval -TargetRoot . -Report "REPORT.md"
```

Output is JSON: `{"check":"scope","status":"open|closed","reasons":[...]}`.  
Exit codes: `0` open, `1` closed. There is no log file and no state block.

## Metrics

Measure outcomes, not process compliance:

| Measure | Do not measure |
|---|---|
| New tests run | Gates passed |
| New code paths exercised | Pages of documentation |
| Serious hypotheses | Number of claims or decisions |
| Working PoCs | “Compliance” percentage |
| Hypotheses reaching L2/L3 | Audit reports |
| Confirmed findings | “Full scan” claims |
| Documentation percentage (cost) | |

## What is intentionally absent

- No `DEFTER`, no `STATE`, no per-action gate log.
- No 45-test compliance suite.
- No audit-report layer.
- No “coverage exhausted” or “no bugs” conclusion.
- No automatic submission.
- No mainnet testing.

## Versioning

- **v2.0.1** — full English documentation pass; no functional change to the protocol.
- **v2.0.0** — HUNT: minimal hunting system. This is the current `main`.
- **v1.1.0** — the previous rule/gate system, preserved as a tag for reference and rollback.

The v1.1.0 tag contains the old `SISTEM/` tree. It is not the recommended workflow. See `CHANGELOG.md` for details.

## Limitations

- HUNT is a protocol, not a sandbox. The three hard limits are enforced by the checker and by the human; they are not a kernel-level security boundary.
- Evidence quality still depends on the PoC and on independent review.
- The system is optimized for depth-first research, not for high-volume triage.
- It does not replace platform rules, scope, or human judgment.

## License

MIT — see `LICENSE`.
