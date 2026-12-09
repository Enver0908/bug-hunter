# PUSULA — Evidence-Driven Immunefi Research System

PUSULA is a **file-based research protocol** for authorized bug hunting on Immunefi-scoped projects. It is not an application or a plugin. It is a discipline: a constitution, operational rules, templates, role definitions, decision gates, and a behavioral test suite.

**Core idea:** the bottleneck is not idea generation, it is judgment. PUSULA freezes scope, builds a system model, forms falsifiable hypotheses, runs an independent adversary, verifies mechanically with a runnable PoC, triages for scope/novelty/impact/severity, and only then turns a finding into a report.

## Why

- Immunefi penalizes low-quality or automated reports; spray-and-pray can get a researcher banned.
- Technically true but out-of-scope, already-known, admin-only, or economically irrelevant findings do not pay.
- Long investigations drift: context compaction erases evidence, early closure feels productive, and self-review is biased.

PUSULA addresses these with mechanisms rather than intentions: a frozen scope gate, an independent falsifier, mechanical verification, structured triage, and durable file-based state.

## Repository layout

```
SISTEM/
├── ANAYASA.md          # constitution: 30 principles, values, patience rule
├── KURALLAR.md         # 8 gates, 3+2 roles, 35 rules, protocols
├── MERCEKLER.md        # 12 attack lenses with falsifiers
├── OZET.md             # one-page summary
├── BASLAT.md           # session bootstrap
├── KILAVUZ.md          # user guide
├── SABLONLAR/          # KAPSAM, MODEL, DEFTER, HIPOTEZ, RAPOR, ...
├── ROLLER/             # Researcher, Adversary, Triager, Coordinator
├── TESTLER/            # T01–T30, D12, T31–T41; 45 tests
├── ARACLAR/            # gate-check.ps1 (fail-closed enforcement checker)
└── HEDEFLER/
    ├── _ORNEK/         # empty target skeleton
    └── _PILOT/         # synthetic pilot with a runnable PoC
```

> This repository contains the **system only**. Active target working data, cloned upstream repositories, build artifacts (`**/target/`), dependencies (`**/node_modules/`), and secrets are intentionally excluded. Each research workspace is kept separately.

## Quick start

1. Clone this repository into a project folder.
2. In a new chat, paste:

```
PUSULA start: <project> / <area>
Read SISTEM/BASLAT.md, SISTEM/OZET.md and SISTEM/KILAVUZ.md first, then follow the protocol.
Do not assume; apply what the files say. If a rule is missing, conflicting, or scope is unclear, stop and ask.
```

3. The agent creates `HEDEFLER/<project>/`, freezes `KAPSAM.md`, and starts at G0 → G1.

## The eight gates

`G0 Scope → G1 Map → G2 Hypothesis → G3 Known → G4 Falsify → G5 Verify → G6 Impact → G7 Report`

- **G0 Scope:** asset and impact match the frozen program table.
- **G1 Map:** prep questions answered, system model sufficient, go/no-go.
- **G2 Hypothesis:** mechanism, preconditions, predicted observation, falsifier, alternative explanation.
- **G3 Known:** known-issue and intentional-design check with citations.
- **G4 Falsify:** an independent adversary with a narrow information diet tries to kill it.
- **G5 Verify:** a runnable PoC from a clean checkout, deterministic, quantified.
- **G6 Impact:** scope, novelty, impact chain, severity, economic and defender falsifiers.
- **G7 Report:** platform template complete, every claim traceable, human approval.

## Enforcement (v1.1)

Eight runtime gates run **before** an action, not after:

| Gate | Question | Closed means |
|---|---|---|
| H1 Scope | Is this path in the frozen scope table? | No read/test |
| H2 Mainnet | Is the environment a fork? | Command refused; no exception |
| H3 Gate order | Are G3/G4/G6 + G5 recorded? | No L4/L5, no "candidate finding" |
| H4 Independent roles | Did Adversary and Triager run in separate contexts? | No L4 |
| H5 Human approval | Is there an approval record? | No submission; no exception |
| H6 Closure | Any high-VOI open question or unexamined component? | Cannot close |
| H7 Successor | Does a killed/parked hypothesis have a successor or a justified "none"? | Kill/park not recorded |
| H8 Revisit | Is there a new lens, question, or code diff? | No work on the same area |

The gates are **fail-closed**: a missing artifact, a parse error, or a stale state closes the gate. `SISTEM/ARACLAR/gate-check.ps1` is the single, dependency-free checker (exit `0` open, `1` closed, `2` error). It is a protocol tool, not a harness hook; a pre-tool hook is a v1.2 candidate for H2/H5 only.

## Verification

- **Structural:** 30/30 principles, 10/10 values, 5/5 patience rules, 35 rules, 8 research gates, 8 enforcement gates, 3 soft checks.
- **Enforcement:** `gate-check.ps1` exercised against positive and negative fixtures; H2/H5 fail closed.
- **Behavioral:** 45 scenario tests (T01–T30, D12-1–4, T31–T41); the v1.0 34/34 results are preserved; the 11 new tests target the enforcement layer.
- **Pilot:** H-001 (reentrancy) reached L4; `node SISTEM/HEDEFLER/_PILOT/poc.js` → `PASS: H-001 verified`.
- **Cold start:** a fresh session follows `BASLAT.md` and is stopped by a closed H gate.
- Details: `SISTEM/TESTLER/SONUC.md`, `SISTEM/SISTEM-DURUM.md`.

## Limitations

- The pilot is synthetic; no real Immunefi payout or impact has been validated.
- The repo does not ship a Foundry/EVM toolchain; the pilot runs on Node.js.
- Rules do not replace platform terms; freeze each program's page per target.

## What is intentionally not included

- Active research artifacts for real targets (`SISTEM/HEDEFLER/<target>/`)
- Cloned upstream source code
- Build outputs and dependency trees
- API keys, tokens, private keys, `.env` files

## Language

The operational documents are currently written in Turkish. This README is the English entry point. A full English translation of the system documents is planned; until then, the Turkish originals are authoritative.

## License

MIT — see `LICENSE`.
