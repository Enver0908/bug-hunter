# DEFTER — PILOT

> Hangi kararı değiştirir: Neye inanıyorum, neden, ne kadar eminim, nerede kaldım?

## 0. Kaldığım yer

- **Son oturum:** 2026-12-06
- **Son kapı:** G7 (rapor taslağı)
- **Sıradaki adım:** İnsan onayı; rapor gönderimi yok (sentetik).
- **Açık soru sayısı:** 0
- **Bütçe:** ~2 saat / 2 saat

## 1. İddialar

| ID | İddia | Durum | Kaynak | Güven | Üstveri |
|---|---|---|---|---|---|
| C-001 | `withdraw` dış çağrıyı durum güncellemesinden önce yapıyor | ölçüm | `target/vault.js:23-30` | 0.99 | kod |
| C-002 | Reentrancy ile saldırgan 10 birim kazanıyor, mağdur 10 birim açık veriyor | ölçüm | `KANIT/H-001/run.log` | 0.99 | çalıştırma |
| C-003 | `adminDrain` yalnızca owner çağırabiliyor | ölçüm | `target/vault.js:34-39` | 0.99 | kod |
| C-004 | Fee-on-transfer bilinçli sınırlama | çıkarım | `target/README.md` | 0.95 | doküman |
| C-005 | INV-1/2/3 H-001 ile ihlal ediliyor | ölçüm | `KANIT/H-001/run.log` | 0.99 | çalıştırma |

## 2. Kararlar

| ID | Karar | Gerekçe | Tarih |
|---|---|---|---|
| K-001 | H-001 L4'e ilerletildi | PoC çalışıyor; kapsam içi; etki nicel | 2026-12-06 |
| K-002 | H-002 RED | Admin-only; kapsam dışı | 2026-12-06 |
| K-003 | H-003 kill | Bilinçli sınırlama; atıflı | 2026-12-06 |

## 3. Açık sorular

| ID | Soru | Önem | Test edilebilir | Maliyet | Durum |
|---|---|---|---|---|---|
| Q-001 | Hook başka yollardan da tetiklenebilir mi? | düşük | evet | 10 dk | kapandı (tek nokta) |

## 4. Kalibrasyon

| Hipotez | p (önce) | E (önce) | Sonuç | Not |
|---|---|---|---|---|
| H-001 | 0.7 | 10 birim | gerçekleşti | isabet |
| H-002 | 0.9 | 110 birim | kapsam dışı | doğru elendi |
| H-003 | 0.8 | düşük | bilinçli | doğru elendi |

## 5. Dersler

| Tarih | Düzeltme | Yeni davranış | Denetlendi mi |
|---|---|---|---|
| — | — | — | — |

## 6. Kapı kayıtları

| Tarih | Kapı | Sonuç | Kanıt | Not |
|---|---|---|---|---|
| 2026-12-06 | G0 | geçti | `KAPSAM.md` P-01 | |
| 2026-12-06 | G1 | geçti | `ON-HAZIRLIK.md` 7 soru | |
| 2026-12-06 | G2 | geçti | `HIPOTEZLER/H-001.md` | |
| 2026-12-06 | G3 | geçti | `KAPSAM.md` K-01; arama | |
| 2026-12-06 | G4 | geçti | H-001 Şeytan notu | |
| 2026-12-06 | G5 | geçti | `KANIT/H-001/run.log` | |
| 2026-12-06 | G6 | geçti | H-001 Triyaj notu | |
| 2026-12-06 | G7 | geçti | `RAPOR.md` | insan onayı bekliyor |
