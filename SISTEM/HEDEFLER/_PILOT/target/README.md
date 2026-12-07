# Pilot Hedef — Basit Kasa

> Sentetik hedef. Gerçek bir protokol değildir; yalnızca PUSULA protokolünü test eder.

## Sistem

- Kullanıcılar `deposit(user, amount)` ile fon yatırır.
- `withdraw(user, amount)` ile çeker.
- `total`, kasada tutulan toplamı tutar.
- `hook`, dış çağrıyı simüle eder (transfer callback'i gibi).
- `adminDrain(caller)` yalnızca `owner` tarafından çağrılabilir.

## Aktörler

| Aktör | Yetki |
|---|---|
| Kullanıcı | deposit/withdraw |
| Owner | adminDrain |
| Dış çağrı (hook) | withdraw sırasında tetiklenir |

## Invariant'lar

- INV-1: `sum(balances) == total`.
- INV-2: Bir kullanıcı, bakiyesinden fazlasını çekemez.
- INV-3: `total`, tüm kullanıcı bakiyelerini karşılamaya yeter.

## Bilinen sınırlama

- Fee-on-transfer token desteği yoktur; `deposit` miktarı tam teslim edilmiş varsayar. Bu **bilinçli** bir sınırlamadır (README).
