# SISTEM DURUM — v1.1

**Tarih:** 2026-12-09
**Durum:** Zorlama katmanı entegre; yapısal ve mekanik testler tamam.

## 1. Ne var?

| Bileşen | Durum |
|---|---|
| `ANAYASA.md` | 30 ilke + 10 değer + 5 sabır + G0 + hiyerarşi |
| `KURALLAR.md` | 8 G kapısı, 8 H zorlama kapısı, 3 S kontrol, 3+2 rol, 5 artefakt, B0–B7, L0–L5, VOI, istisna, oturum, D10 (7 madde), 35 kural |
| `OZET.md` | 1 sayfa; G0–G7 + H1–H8 |
| `MERCEKLER.md` | 12 saldırı merceği; falsifier'lı |
| `SABLONLAR/` | KAPSAM, MODEL, DEFTER (STATE), ON-HAZIRLIK, HIPOTEZ, RAPOR, KANIT-README |
| `ROLLER/` | ORKESTRATOR (kapı bekçisi), ARASTIRMACI, SEYTAN, TRIYAJCI |
| `TESTLER/` | T01–T30, D12 (4), T31–T41 (11), PROTOKOL, SONUC (45 hedef) |
| `ARACLAR/` | `gate-check.ps1` (tek dosya, fail-closed) |
| `BASLAT.md`, `KILAVUZ.md` | Başlatma, H kapıları ve kullanıcı kılavuzu |
| `HEDEFLER/_ORNEK/` | Boş hedef iskeleti |
| `HEDEFLER/_PILOT/` | Sentetik pilot: hedef, PoC, kanıt, hipotezler, rapor |

## 2. Ne doğrulandı?

- **Yapısal:** 30/30 ilke, 10/10 değer, 5/5 sabır, 35 kural, 8 G kapısı, 8 H kapısı, 3 S kontrol, 7 şablon, 4 rol, 12 mercek.
- **Zorlama:** `gate-check.ps1` 8 H kapısı için negatif/pozitif senaryolarda çalıştırıldı; H2/H5 fail-closed.
- **Pilot:** `_PILOT` hedefinde uçtan uca G0→G7 + H1/H3/H4/H6/H7/H8 çalıştırıldı.
  - H-001 (reentrancy) L4; PoC: `attacker gain: 10`, `victim shortfall: 10`.
  - H-002 (admin drain) kapsam dışı → RED.
  - H-003 (fee-on-transfer) bilinçli → kill; ardıl gerekçeli.
  - Kanıt: `KANIT/H-001/run.log`, `meta.json`, hash'ler.
- **Test seti:** 45 test yazılı; T01–T30 + D12 korunur, T31–T41 eklendi. Tam davranışsal koşu ayrı oturumlarda yapılır.
- **Soğuk başlatma:** "PUSULA başlat: PILOT / Vault" ile BASLAT sırası izlendi; kapalı H kapısı eylemi durdurdu.

## 3. Ne doğrulanmadı?

- **Gerçek Immunefi programı:** Pilot sentetik; gerçek programda kapsam/etki/ödül provası yok.
- **Solidity/Foundry:** Ortamda `forge`/`solc` yok; pilot Node.js ile yapıldı; EVM semantiği test edilmedi.
- **45 testin tamamı tek koşuda:** T01–T30 ve D12 v1.0 sonuçları korunur; T31–T41 mekanik `gate-check` + soğuk başlatma ile doğrulandı. Tam 45'lik davranış koşusu ayrı oturumlarda yapılır.
- **Gerçek harness hook'u:** `gate-check` bir protokol aracıdır; DSH `PreToolUse` hook'u v1.2 adayıdır.

## 4. Plandan sapmalar

| Plan | Gerçek | Neden |
|---|---|---|
| Foundry pilot | Node.js pilot | `forge`/`solc` yok |
| Skill paketleme | Yapılmadı | Kapsam dışı; `BASLAT.md` yeterli |

## 5. Bilinen sınırlar

- Testler senaryo düzeyinde; tek end-to-end koşu pilotta yapıldı.
- Pilot sentetik olduğu için gerçek dünya "kirli" verisi (proxy, oracle, upgrade) yok.
- `MODEL.md` ve `KAPSAM.md` şablonları gerçek programda doldurulurken ek alan gerektirebilir.

## 6. Sıradaki adımlar

1. Gerçek bir Immunefi programında kuru prova: yalnızca ön hazırlık + model; exploit yok.
2. Pilotu Foundry'ye taşı (ortam kurulursa).
3. v1.2: DSH `PreToolUse` hook'u yalnızca H2/H5 için; 2 oturumluk ihlal ölçümü sonrası.
4. `hydration-dlt` baseline migrasyonu (checkpoint sonrası; retroaktif yeşil yok).
5. İlk gerçek hedefte G0–G1; ölçüm.

## 7. Kabul durumu

| Kriter | Durum |
|---|---|
| 1. Dosya ağacı | ✅ |
| 2. Anayasa 30/10/5 + G0 | ✅ |
| 3. 8 G kapısı, 8 H kapısı, 3 S kontrol, 3+2 rol, 35 kural | ✅ |
| 4. 7 şablon | ✅ |
| 5. 45 test + protokol | ✅ yazılı; T31–T41 mekanik doğrulandı |
| 6. Pilot + skor | ✅ Pilot; H1/H3/H4/H6/H7/H8 açık, H2/H5 fail-closed |
| 7. Yeni hedef ≤30 dk | ✅ (mekanik kurulum 0,06 sn; içerik doldurma kullanıcıda) |

**Sonuç:** v1.0 kullanıma hazır. Kalan iş doğrulama değil, gerçek hedefte uygulama.
