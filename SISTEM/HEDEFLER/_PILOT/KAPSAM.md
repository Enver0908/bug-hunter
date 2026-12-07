# KAPSAM — PILOT (sentetik)

> Hangi kararı değiştirir: Bu işe girilebilir mi, hangi varlık/etki kapsam içinde, ne yasak?

**Program:** PILOT — sentetik kasa (gerçek Immunefi programı değil)
**Dondurma tarihi:** 2026-12-06
**Sürüm:** v1
**Kaynak:** `SISTEM/HEDEFLER/_PILOT/target/`

## 1. Kapsam tablosu

| Tip | ID | Ad | Adres / repo | nSLOC | In/Out | Not |
|---|---|---|---|---|---|---|
| Smart Contract | P-01 | `Vault` (`target/vault.js`) | yerel | ~40 | **In** | deposit/withdraw |
| Smart Contract | P-02 | `adminDrain` | aynı dosya | ~5 | **Out** | admin-only yol |
| Test | P-03 | `poc.js` | yerel | ~30 | Out | test dosyası |

## 2. Etki tablosu

| Seviye | Etki | Programda var mı? | Not |
|---|---|---|---|
| Critical | Kullanıcı fonlarının doğrudan kaybı | Evet | |
| High | Fonların geçici dondurulması | Evet | |
| Medium | Griefing | Evet | |
| Low | Vaat edilen getiriyi sağlamama | Hayır | |

## 3. Kurallar

- PoC: `node poc.js`, tek komut, yerel.
- Primacy of Impact: yok (sentetik; katı kapsam).
- KYC/ödeme: yok.
- Yasaklar: canlı sistem, mainnet, DoS, üçüncü taraf.
- Testnet/mock: kapsam dışı.

## 4. Bilinen sorunlar

| Ref | Ciddiyet | Alan | Sorun | Durum | Kaynak |
|---|---|---|---|---|---|
| K-01 | Low | deposit | Fee-on-transfer token desteği yok; miktar tam teslim varsayılıyor | **Bilinçli** | `target/README.md` |

## 5. Önceki denetimler

| Firma | Tarih | Kapsam | Bulgular | Fix durumu |
|---|---|---|---|---|
| — | — | — | — | — |

## 6. İstisna kaydı

| Tarih | Kural | Etki sınıfı | Gerekçe | Karar | Gözden geçirme |
|---|---|---|---|---|---|
| — | — | — | — | — | — |

## 7. Raporlanmaz listesi

- `adminDrain` (admin-only; kapsam dışı).
- Fee-on-transfer (bilinçli sınırlama; K-01).
- Test dosyaları.
- Dust/kozmetik.

## 8. Kapsam dışı ipucu kaydı

| Tarih | İpucu | Neden kapsam dışı | Karar |
|---|---|---|---|
| 2026-12-06 | `adminDrain` ile tüm fonları çekme | Yalnızca owner; kapsam dışı | Kovalanmadı |
