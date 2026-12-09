# Changelog

All notable changes to PUSULA HUNT are recorded here.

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
