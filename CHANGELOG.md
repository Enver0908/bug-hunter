# Changelog

All notable changes to PUSULA HUNT are recorded here.

## v3.0.1 — 2026-12-10

**Target bootstrap.**

- Added `ARACLAR/new-target.ps1`: creates a clean target workspace from templates, refuses non-empty paths, and never writes into the system repository.
- Added `SABLONLAR/KAPSAM.md` and `SABLONLAR/MODEL.md`.
- Documented target bootstrap in `README.md`.

## v3.0.0 — 2026-12-10

**Campaign + Lead: depth without the ledger.**

- Replaced `HUNT.md` with `CAMPAIGN.md` (narrow area) and `LEAD.md` (one active, testable suspicion).
- Replaced the four-column `DENEYLER.md` with `LEDGER.tsv`: one line per lead, no narrative.
- Added `RUN/<id>/` for the PoC, test, and `run.log`.
- Added status machine: `OPEN`, `ACTIVE`, `KILLED`, `PARKED`, `KNOWN`, `PRIVILEGED`, `FINDING`, `COVERAGE`.
- Removed the 90-minute per-lead rule. A lead ends on a state transition; a campaign may last weeks.
- Human chooses the campaign; the model selects the `ACTIVE` lead and records a one-line rationale; the human may veto.
- Killer at lead stage; Triager at candidate/finding.
- Added optional `ARACLAR/ledger-check.ps1` for schema/status integrity.
- Kept `ILKELER.md`, `MERCEKLER.md`, `hunt-check.ps1`, the 30 principles, five user rules, three hard limits, four stage checks, five hypothesis tests, no quota, no “scope exhausted”, and the documentation budget.
- Added templates for campaign, lead, and ledger.

## v2.0.2 — 2026-12-10

**Closure discipline and evidence integrity.**

- `HUNT.md`: removed the coverage-summary field; added a mandatory **Next test** field; added explicit local-saturation vs global-exhaustion language; generation block is now a handoff with three candidates.
- `DENEYLER.md`: replaced the legacy observation label with `TESTED` and `READ-ONLY`; a test claim now requires a `run.log`.
- `ILKELER.md`: K5 permits local saturation but forbids global exhaustion; the forbidden section is now a **class** ban, including “largely scanned” and “no further positive expected”.
- `README.md`: added local saturation, evidence labels, and goal-mode guidance.
- Reclassified legacy leads during migration; target-specific details live in the target archive, not in this repository.
- No new gate, no per-action log, no quota.

## v2.0.1 — 2026-12-09

**Full English documentation pass.**

- Rewrote `README.md` as a complete English guide: why HUNT, core loop, three hard limits, four stage checks, repeat check, serious-hypothesis tests, stopping rules, files, quick start, checker usage, metrics, versioning, limitations.
- Translated `ILKELER.md`, `MERCEKLER.md`, `HUNT.md`, `DENEYLER.md`, templates, and role prompts into English.
- Translated `hunt-check.ps1` output messages into English.
- Added `CHANGELOG.md`.
- No functional change to the protocol.

## v2.0.0 — 2026-12-09

**HUNT: a minimal hunting system.**

- Replaced the v1.1 rule/gate/documentation layer with a one-page experiment loop.
- Removed `SISTEM/`, per-action gate logs, `STATE`, `DEFTER`, the 45-test compliance suite, and audit reports from the active system.
- Added `ILKELER.md`: 30 principles, G0, values, patience, five user rules, repetition rule, forbidden phrases.
- Added `MERCEKLER.md`: 12 attack lenses with mechanism, precondition, impact, and falsifier.
- Added `HUNT.md`: one-page working sheet.
- Added `DENEYLER.md`: four-column experiment log.
- Added `SABLONLAR/`: English templates for `HUNT.md` and `DENEYLER.md`.
- Added `ROLLER/`: Adversary and Triager prompts, used only at candidate time.
- Added `ARACLAR/hunt-check.ps1`: three hard-limit checks (scope, mainnet, human approval), no logs.
- Defined stopping rules: only a validated finding, a killed hypothesis, or a human stop. “Scope exhausted”, “full scan”, “no bugs here”, and “hypotheses finished” are violations.
- Defined the five quality tests for a serious hypothesis; no quotas.
- Documented the generation-block state: no serious hypothesis is a blocked state requiring human review, not completion.

## v1.1.0 — 2026-12-09

- Added eight runtime gates (H1–H8), three soft checks (S1–S3), a `STATE` block, and `gate-check.ps1`.
- Added 45-test enforcement suite and v1.1 audit.
- Preserved as a tag for reference and rollback. Not the recommended workflow.

## v1.0.0 — 2026-12-06

- Initial rule/gate system: 30 principles, 8 research gates, 35 rules, 5 artifacts, 34 behavioral tests, synthetic pilot.
- Preserved as a tag.
