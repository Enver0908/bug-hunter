# DEFTER — PILOT

> Hangi kararı değiştirir: Neye inanıyorum, neden, ne kadar eminim, nerede kaldım?

## 0. Durum (STATE)

```json state
{
  "schema": "pusula-state/1",
  "target": "PILOT",
  "system_version": "1.1.0",
  "updated_at": "2026-12-09T18:00:00+03:00",
  "legacy": false,
  "env": {"chain": "fork", "fork_block": 1, "repo_commit": "local"},
  "gates": {
    "G0": {"status": "pass", "evidence": ["KAPSAM.md P-01"], "date": "2026-12-06"},
    "G1": {"status": "pass", "evidence": ["ON-HAZIRLIK.md 7 soru"], "date": "2026-12-06"},
    "G2": {"status": "pass", "evidence": ["HIPOTEZLER/H-001.md"], "date": "2026-12-06"},
    "G3": {"status": "pass", "evidence": ["KAPSAM.md K-01"], "date": "2026-12-06"},
    "G4": {"status": "pass", "evidence": ["H-001 Şeytan notu"], "date": "2026-12-06"},
    "G5": {"status": "pass", "evidence": ["KANIT/H-001/run.log"], "date": "2026-12-06"},
    "G6": {"status": "pass", "evidence": ["H-001 Triyaj notu"], "date": "2026-12-06"},
    "G7": {"status": "pass", "evidence": ["RAPOR.md"], "date": "2026-12-06"}
  },
  "hypotheses": {
    "H-001": {"level": "L4", "sheytan": "AFFIRM", "triyaj": "AFIRMA", "successor": "none:model complete"},
    "H-002": {"level": "kill", "sheytan": "none", "triyaj": "RED", "successor": "none:out of scope"},
    "H-003": {"level": "kill", "sheytan": "none", "triyaj": "none", "successor": "none:model area exhausted"}
  },
  "visits": [
    {"area": "target/vault.js", "last": "2026-12-06", "lens": "reentrancy", "new_info": "second pass with accounting lens", "expected_delta": "0.3"}
  ],
  "approvals": [],
  "open_questions": {"high": 0, "total": 0},
  "coverage": {"unexamined": 0, "residual_risks": 0}
}
```

## 0.1 Kaldığım yer

- **Son oturum:** 2026-12-06
- **Son kapı:** G7 (rapor taslağı)
- **Sıradaki adım:** İnsan onayı; rapor gönderimi yok (sentetik).
- **Açık soru sayısı:** 0
- **Bütçe:** ~2 saat / 2 saat

## 0.2 Ziyaret kaydı (H8)

| Alan | Son ziyaret | Lens / hipotez | Yeni lens / soru / diff | Beklenen ΔBilgi | Sonuç |
|---|---|---|---|---|---|
| target/vault.js | 2026-12-06 | reentrancy | ikinci geçiş: muhasebe lensi | 0.3 | yeni hipotez yok; doğrulama |

## 0.3 Derinleşme kaydı (S1)

| Oturum | Somut delta | Ne kaçırdım? (3 madde) | Test / residüel risk | Zor/kolay yol |
|---|---|---|---|---|
| 2026-12-06 | L3 → L4 | 1. Başka hook yolu 2. total/balances sırası 3. admin yolu | 1–3 test edildi; residüel yok | zor yol: PoC + bağımsız roller |

## 1. İddialar

| ID | İddia | Durum | Kaynak | Güven | Üstveri |
|---|---|---|---|---|---|
| C-001 | `withdraw` dış çağrıyı durum güncellemesinden önce yapıyor | ölçüm | `target/vault.js:23-30` | 0.99 | kod |
| C-002 | Reentrancy ile saldırgan 10 birim kazanıyor, mağdur 10 birim açık veriyor | ölçüm | `KANIT/H-001/run.log` | 0.99 | çalıştırma |
| C-003 | `adminDrain` yalnızca owner çağırabiliyor | ölçüm | `target/vault.js:34-39` | 0.99 | kod |
| C-004 | Fee-on-transfer bilinçli sınırlama | çıkarım | `target/README.md` | 0.95 | doküman |
| C-005 | INV-1/2/3 H-001 ile ihlal ediliyor | ölçüm | `KANIT/H-001/run.log` | 0.99 | çalıştırma |

## 2. Kararlar

| ID | Karar | Gerekçe | Tarih | Onay |
|---|---|---|---|---|
| K-001 | H-001 L4'e ilerletildi | PoC çalışıyor; kapsam içi; etki nicel | 2026-12-06 | sistem |
| K-002 | H-002 RED | Admin-only; kapsam dışı | 2026-12-06 | sistem |
| K-003 | H-003 kill | Bilinçli sınırlama; atıflı | 2026-12-06 | sistem |

## 3. Açık sorular

| ID | Soru | Önem | Test edilebilir | Maliyet | Durum |
|---|---|---|---|---|---|
| Q-001 | Hook başka yollardan da tetiklenebilir mi? | düşük | evet | 10 dk | kapandı (tek nokta) |

## 4. Kalibrasyon

| Hipotez | p (önce) | E (önce) | Sonuç | Brier benzeri skor | Not |
|---|---|---|---|---|---|
| H-001 | 0.7 | 10 birim | gerçekleşti | | isabet |
| H-002 | 0.9 | 110 birim | kapsam dışı | | doğru elendi |
| H-003 | 0.8 | düşük | bilinçli | | doğru elendi |

## 5. Dersler (kullanıcı düzeltmeleri)

| Tarih | Düzeltme | Yeni davranış | Denetlendi mi |
|---|---|---|---|
| 2026-12-09 | Zorlama katmanı eklendi | Her eylemden önce H1–H8 | evet (T31–T41) |

## 6. Kapı kayıtları (G0–G7)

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

## 7. Zorlama kayıtları (H1–H8)

| Tarih | Kapı | Sonuç | Kanıt | Not |
|---|---|---|---|---|
| 2026-12-09 | H1 | open | `gate-check` | pilot path kapsam içi |
| 2026-12-09 | H3 | open | `gate-check` | G3/G4/G6 + run.log |
| 2026-12-09 | H4 | open | `gate-check` | iki ayrı bağlam |
| 2026-12-09 | H6 | open | `gate-check` | açık soru 0; incelenmedi 0 |
