# DENEYLER — <target>

> Four columns. No narrative. Every row is one test or one code read.

| # | Hypothesis (one sentence) | Test (command/PoC or read) | Result |
|---|---|---|---|
| 1 | | | |

## Notes

- Result values: `KILL`, `PARK`, `TESTED`, `READ-ONLY`, `L1`–`L5`.
- `TESTED` means a command was run; the test column must point to a `run.log` with the command and exit code.
- `READ-ONLY` means code was read; no command was run. It cannot support “no candidate” or “scope exhausted”.
- The legacy observation label is retired. Use `READ-ONLY` or `TESTED`.
- Evidence path lives under `KANIT/`.
- Do not test the same row twice; open a new row only with a new lens, question, or diff.
