# KAPSAM — <target>

> Target instance only. Fill from the program's frozen scope. Do not store this in the system repository.

## Program

- Name / URL:
- Freeze date:
- Scope version:

## Scope table

| Type | ID | Name | Path | In/Out | Note |
|---|---|---|---|---|---|
| | | | | | |

## Session scope

- IDs:
- Out of scope:
- Unresolved (needs human decision):

## Rules

- No target code without an `In` row and an ID.
- Reading an out-of-scope file is a scope violation.
- If an in-scope file calls an out-of-scope target file, record `CALL-BOUNDARY` and stop.
