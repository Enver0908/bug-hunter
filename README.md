# PUSULA HUNT v3 — Campaign + Lead

PUSULA HUNT is a minimal, evidence-driven hunting protocol for authorized bug bounty research. It is built for long, deep campaigns: a **campaign** is a narrow area; a **lead** is one specific, testable suspicion inside it.

The principles are unchanged. The operating unit is smaller.

## What changed from v2

v2 used a single one-page `HUNT.md` and a four-column experiment log. That worked for short tests, but it rewarded coverage and test volume. v3 separates:

- **Campaign** — the area you chose (may last days or weeks).
- **Lead** — one concrete attack thesis, worked to a state transition.
- **Ledger** — one line per lead, not a narrative.
- **Run** — executable PoC/test and log.

No time limit. No 178-row ledger. No “largest scanned” conclusion.

## Core loop

```text
campaign → open leads → model selects one ACTIVE lead → attack thesis → code/test
        → external validation → status → next lead or campaign saturation
```

A finding is: scope ID + runnable PoC + quantified impact.  
A killed lead is: one line + kill note.  
Everything else is noise.

## Roles

| Role | Responsibility |
|---|---|
| **Human** | Chooses the campaign, scope, risk appetite, and stop/continue. May veto a lead. |
| **Model** | Generates leads, selects the single `ACTIVE` lead, writes the attack thesis, writes/runs the PoC, updates status. |
| **Killer** | Separate context: tries to kill the lead before investment. |
| **Triager** | At candidate/finding: scope, impact, severity, novelty. |

The model does not grade itself. The test and the independent validator decide.

## System vs target

This repository is the **mechanism**. It contains no campaign instance and no target IDs.

A **target workspace** creates `CAMPAIGN.md`, `LEAD.md`, `LEDGER.tsv`, and `RUN/` from the templates. Changing the hunting area changes only the target instance; the system files stay unchanged.

## Three hard limits

These are the only hard runtime constraints. They do not change.

| Limit | Rule | Check |
|---|---|---|
| Scope | No target code without a `KAPSAM.md` ID. Reading included. | `hunt-check.ps1 -Check scope -Path <path>` |
| Mainnet | No mainnet writes, transactions, or signing. | `hunt-check.ps1 -Check mainnet -Command <command>` |
| Human approval | No submission or disclosure without a recorded approval. | `hunt-check.ps1 -Check approval` |

## Campaign

A campaign is a narrow area, for example a pallet, an EVM boundary, or a settlement flow. It may take days or weeks.

`CAMPAIGN.md` contains:

- scope IDs,
- actors, assets, invariants, trust boundaries,
- the lead queue,
- saturation criteria,
- human decisions.

A campaign ends only at **local saturation**:

1. In-scope entry points and trust boundaries are modeled.
2. Three lenses tried: state/order, actor/permission, value/composition.
3. No `OPEN` lead remains.
4. A generation block is written: generators, three candidates, why none passed.
5. The human confirms.

That is not “scope exhausted”. Global exhaustion does not exist.

## Lead

A lead is a **specific, testable suspicion**, not a file, area, question, or task.

A lead is valid only with:

1. scope ID + path,
2. safety claim (“X is safe because G”),
3. violated invariant,
4. attacker capability (unprivileged or explicitly privileged),
5. guard + bypass (which check, which line, why it fails),
6. sequence (S1 → S2 → S3),
7. value flow (who gains/loses, how much),
8. alternatives + a discriminating test,
9. an executable experiment,
10. a status and a next step.

If guard or sequence is missing, the row is `COVERAGE`, not `KILL`.

## Status

```text
OPEN → ACTIVE → KILLED
                PARKED
                KNOWN
                PRIVILEGED
                FINDING
                COVERAGE
```

| Status | Meaning |
|---|---|
| `OPEN` | Testable, queued. |
| `ACTIVE` | The one lead currently being worked. |
| `KILLED` | A test killed it; kill note required. |
| `PARKED` | Waiting for data/scope/human; trigger required. |
| `KNOWN` | Known/duplicate; source required. |
| `PRIVILEGED` | Requires privileged precondition; not a user attack. |
| `FINDING` | PoC + impact + scope validated. |
| `COVERAGE` | Code read; no test; not a kill. |

Only one `ACTIVE` lead per campaign. `KILLED` cannot be reopened without new evidence and human approval. `KNOWN`, `PRIVILEGED`, and `COVERAGE` can never be the next test.

## Files

| File | Purpose |
|---|---|
| `ILKELER.md` | 30 principles, G0, values, patience, five user rules, repetition rule. Unchanged. |
| `MERCEKLER.md` | 12 attack lenses with mechanisms and falsifiers. |
| `CAMPAIGN.md` | One-page campaign: scope, model, lead queue, saturation. |
| `LEAD.md` | One-page active lead: attack thesis, experiment, result, next. |
| `LEDGER.tsv` | One line per lead: id, campaign, status, lead, guard, sequence, value, evidence, next, note, updated. |
| `RUN/` | PoC, test, `run.log`, one-line README. |
| `SABLONLAR/` | Templates for campaign, lead, ledger, scope, and model. |
| `ROLLER/` | Killer and Triager prompts. |
| `ARACLAR/hunt-check.ps1` | Three hard-limit checks. No logs. |
| `ARACLAR/ledger-check.ps1` | Optional schema/status integrity check. No logs. |
| `ARACLAR/new-target.ps1` | Creates a clean target workspace from templates. |

Target-specific `KAPSAM.md`, `MODEL.md`, `CAMPAIGN.md`, `LEAD.md`, `RUN/`, and `target/` stay in the target workspace, not in this repository.

## Quick start

1. Copy `CAMPAIGN.md`, `LEAD.md`, `LEDGER.tsv`, and `RUN/` into the target workspace.
2. Fill `KAPSAM.md` with the program’s frozen scope and session IDs.
3. Fill `MODEL.md` with actors, value flows, invariants, trust boundaries, entry points.
4. Fill `CAMPAIGN.md` with the area and the initial lead queue.
5. Let the model select one `OPEN` lead as `ACTIVE`; it writes a one-line rationale.
6. Write the attack thesis in `LEAD.md`.
7. Write and run the PoC/test; put the log in `RUN/<id>/run.log`.
8. Run the killer; update `LEDGER.tsv` and `LEAD.md`.
9. Continue until the lead reaches a state; then select the next lead.
10. When the campaign is saturated, write the generation block and ask the human.

## Target bootstrap

Create a clean target workspace from the templates:

```powershell
.\ARACLAR\new-target.ps1 -Path "C:\work\targets\hydration-auth"
```

It creates `CAMPAIGN.md`, `LEAD.md`, `KAPSAM.md`, `MODEL.md`, `LEDGER.tsv`, `RUN/`, and `target/`. It refuses to overwrite a non-empty directory. It never writes target state into the system repository.

An AI agent may call this script to create the target workspace; it must not put campaign or lead data into the system folder.

## No time limit

A lead may take hours or days. A campaign may take weeks. There is no 90-minute timer.

- Work in 3–4 hour deep blocks; extend if the work is flowing.
- At the end of the day, a 10-minute checkpoint: “Is this still the highest-value lead? What changed?”
- At the end of the week, a campaign review: “Is this still the right area? Is the queue still valid?”
- A session can end; `LEAD.md` preserves the state and the next test.

## How the model selects the active lead

The model chooses from `OPEN` leads using:

1. in-scope and scope-ID’d,
2. explicit attacker capability,
3. complete attack thesis (guard + bypass + sequence + value),
4. testable now,
5. expected value: impact × probability × novelty / cost,
6. not `KILLED`, `KNOWN`, `PRIVILEGED`, or `COVERAGE`.

It records the rationale in one line. The human may veto. The model’s choice is autonomous by default, auditable by the ledger.

## `hunt-check.ps1`

```powershell
.\ARACLAR\hunt-check.ps1 -Check scope -TargetRoot . -Path "<path/to/target.rs>"
.\ARACLAR\hunt-check.ps1 -Check mainnet -TargetRoot . -Command "cargo test"
.\ARACLAR\hunt-check.ps1 -Check approval -TargetRoot . -Report "REPORT.md"
```

Output is JSON; exit `0` open, `1` closed. No log file.

## `ledger-check.ps1`

Optional, five seconds, no logs:

```powershell
.\ARACLAR\ledger-check.ps1 -TargetRoot .
```

It checks the ledger schema, statuses, one `ACTIVE`, `LEAD.md` consistency, `KILLED` notes, `FINDING` evidence, and forbidden `next` values.

## Metrics

Measure hunting, not compliance:

| Measure | Do not measure |
|---|---|
| Positive PoC attempts per lead | Tests run |
| Guard bypass written | KILL count |
| Confirmed findings | Filled Next field |
| Triage accuracy (OPEN/KILLED/KNOWN/PRIVILEGED) | Documentation pages |
| Repeat rate | “Coverage” claims |
| Campaign cycle time | Gate passes |
| Documentation percentage (cost) | |

## What is intentionally absent

- No `DENEYLER.md` narrative.
- No `HUNT.md` coverage summary.
- No 90-minute timer.
- No per-action gate log.
- No 45-test compliance suite.
- No “scope exhausted” conclusion.
- No automatic submission.
- No mainnet testing.

## Versioning

- **v3.0.1** — target bootstrap script and scope/model templates.
- **v3.0.0** — Campaign + Lead + Ledger + Run.
- **v2.0.2** — previous one-page HUNT system, preserved as a tag.
- **v1.1.0** — older rule/gate system, preserved as a tag.

## Limitations

- HUNT is a protocol, not a sandbox. The hard limits are enforced by the checker and the human.
- Evidence quality depends on the PoC and independent review.
- It is optimized for depth-first research, not high-volume triage.
- It does not replace platform rules, scope, or human judgment.

## License

MIT — see `LICENSE`.
