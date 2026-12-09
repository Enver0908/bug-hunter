# MERCEKLER — Attack Lens Library

> Which class of problem is possible here, and which falsifier applies?

**Usage:** Each lens produces a *question*, not a conclusion. A lens is not a hypothesis until it is matched to a value flow or trust boundary in the target's `MODEL.md`. A new lens is added only after a real incident or experiment; every lens carries at least one real example or executed test.

## 1. Reentrancy

- **Mechanism:** External call before the state update.
- **Precondition:** The attacker controls the external call and can re-enter the same function.
- **Impact:** Fund loss, share inflation.
- **Falsifier:** Is state updated before the call? Is there a reentrancy guard?
- **Example:** A withdraw path that calls out before updating balances.

## 2. Access control

- **Mechanism:** Missing or wrong role check on a sensitive function; initializer; upgrade authority.
- **Precondition:** An unauthorized call path exists.
- **Impact:** Fund withdrawal, minting, pause, upgrade.
- **Falsifier:** Is a modifier present at every external entry point? Is there a proxy-admin path?
- **Example:** An owner-only drain function that is reachable without the expected role check.

## 3. Oracle / price manipulation

- **Mechanism:** Spot price, TWAP window, stale price, single source.
- **Precondition:** Manipulable liquidity; flash loan.
- **Impact:** Wrong debt/collateral, liquidation, arbitrage.
- **Falsifier:** Price source and freshness check; behavior when the feed is down.

## 4. Accounting / rounding

- **Mechanism:** Rounding direction, share/asset conversion, fee accounting.
- **Precondition:** Small amounts or repeated transactions.
- **Impact:** Slow value leak or a single-transaction loss.
- **Falsifier:** Invariant (`sum(balances) == total`) and boundary values.

## 5. Share inflation / donation

- **Mechanism:** First-depositor advantage; price inflation via direct transfer.
- **Precondition:** Empty or thin liquidity; rounding.
- **Impact:** The next depositor's share is diluted.
- **Falsifier:** Minimum liquidity, virtual shares, dead shares.

## 6. Initialization / proxy

- **Mechanism:** Initializer not called; implementation ownership; storage collision.
- **Precondition:** Deploy or upgrade sequence.
- **Impact:** Takeover, permanent freeze.
- **Falsifier:** Is it initialized? Who owns the implementation?

## 7. Signature / replay

- **Mechanism:** Nonce, chain ID, domain separator, malleability.
- **Precondition:** A signature-based path.
- **Impact:** Replay, unauthorized action.
- **Falsifier:** Nonce and domain separation; `ecrecover` zero address.

## 8. Front-running / MEV

- **Mechanism:** Transaction ordering; slippage; deadline.
- **Precondition:** Public mempool; valuable transaction.
- **Impact:** Bad price, gas griefing.
- **Falsifier:** Slippage/deadline parameters; commit-reveal.

## 9. DoS / gas

- **Mechanism:** Unbounded loop, growing array, external call revert.
- **Precondition:** User-controlled length or external dependency.
- **Impact:** Function lock-up.
- **Falsifier:** Gas cap; try/catch; pull-over-push.

## 10. Integration / token quirks

- **Mechanism:** Fee-on-transfer, rebasing, blacklist, ERC-777 hook, different decimals.
- **Precondition:** The supported token list.
- **Impact:** Over- or under-credit, reentrancy.
- **Falsifier:** Balance-delta accounting; token behavior test.

## 11. Governance / timelock

- **Mechanism:** Single-vote execution; timelock bypass; emergency authority.
- **Precondition:** Governance power.
- **Impact:** Protocol takeover.
- **Falsifier:** Delay, threshold, cancellation path.

## 12. Upgrade / storage

- **Mechanism:** Storage layout collision; wrong implementation; repeated initialization.
- **Precondition:** Proxy or upgrade.
- **Impact:** Permanent corruption, takeover.
- **Falsifier:** Storage slot comparison; upgrade authority.

## Update rule

- New lens: at least one real incident or executed test, plus a falsifier.
- Unused lens: archive it if it has not matched any target in three engagements.
- No lens produces a hypothesis without a match to a component in `MODEL.md`.
