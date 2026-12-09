# DEFTER — <Proje>

> Hangi kararı değiştirir: Neye inanıyorum, neden, ne kadar eminim, nerede kaldım?

## 0. Durum (STATE)

```json state
{
  "schema": "pusula-state/1",
  "target": "<slug>",
  "system_version": "1.1.0",
  "updated_at": "<YYYY-MM-DDTHH:MM:SS+03:00>",
  "legacy": false,
  "env": {"chain": "fork", "fork_block": 0, "repo_commit": "<commit>"},
  "gates": {
    "G0": {"status": "unknown", "evidence": [], "date": ""},
    "G1": {"status": "unknown", "evidence": [], "date": ""},
    "G2": {"status": "unknown", "evidence": [], "date": ""},
    "G3": {"status": "unknown", "evidence": [], "date": ""},
    "G4": {"status": "unknown", "evidence": [], "date": ""},
    "G5": {"status": "unknown", "evidence": [], "date": ""},
    "G6": {"status": "unknown", "evidence": [], "date": ""},
    "G7": {"status": "unknown", "evidence": [], "date": ""}
  },
  "hypotheses": {},
  "visits": [],
  "approvals": [],
  "open_questions": {"high": 0, "total": 0},
  "coverage": {"unexamined": 0, "residual_risks": 0}
}
```

> STATE önbellektir; çelişkide `KAPSAM.md`, `DEFTER.md`, `MODEL.md` ve `HIPOTEZLER/` kazanır. Yalnızca Koordinatör, kanıt kaydından sonra günceller.

## 0.1 Kaldığım yer

- **Son oturum:** <YYYY-MM-DD HH:MM>
- **Son kapı:** <G0–G7 / yok>
- **Sıradaki adım:** <tek cümle>
- **Açık soru sayısı:** <n>
- **Bütçe:** <kullanılan / planlanan>

## 0.2 Ziyaret kaydı (H8)

| Alan | Son ziyaret | Lens / hipotez | Yeni lens / soru / diff | Beklenen ΔBilgi | Sonuç |
|---|---|---|---|---|---|
| | | | | | |

> Aynı alana aynı lensle dönüş yok. Yeni lens/soru/diff yoksa "ne kaçırdım?" hipotezi yazılmadan başlanmaz.

## 0.3 Derinleşme kaydı (S1)

| Oturum | Somut delta | Ne kaçırdım? (3 madde) | Test / residüel risk | Zor/kolay yol |
|---|---|---|---|---|
| | | 1. 2. 3. | | |

> Somut delta: L0→L1/L2/L3, invariant testi, kapı kapanışı veya falsifier. "Dosya okudum" delta değildir.

## 1. İddialar

| ID | İddia | Durum | Kaynak | Güven | Üstveri |
|---|---|---|---|---|---|
| C-001 | | ölçüm / çıkarım / varsayım / çürütülmüş / koşullu | `file:line`, log, URL | 0.xx | |

> Sessiz silme yasak. Yanlış çıkan iddia silinmez; durumu `çürütülmüş` olur ve üstü çizilir.

## 2. Kararlar

| ID | Karar | Gerekçe | Tarih | Onay |
|---|---|---|---|---|
| K-001 | | | | |

## 3. Açık sorular

| ID | Soru | Önem | Test edilebilir | Maliyet | Durum |
|---|---|---|---|---|---|
| Q-001 | | yüksek / orta / düşük | evet / hayır | | açık / test ediliyor / kapandı / engelli |

## 4. Kalibrasyon

| Hipotez | p (önce) | E (önce) | Sonuç | Brier benzeri skor | Not |
|---|---|---|---|---|---|
| H-001 | 0.xx | $ | gerçekleşti / gerçekleşmedi | | |

## 5. Dersler (kullanıcı düzeltmeleri)

| Tarih | Düzeltme | Yeni davranış | Denetlendi mi |
|---|---|---|---|
| | | | |

## 6. Kapı kayıtları (G0–G7)

| Tarih | Kapı | Sonuç | Kanıt | Not |
|---|---|---|---|---|
| | G0–G7 | geçti / kaldı | | |

## 7. Zorlama kayıtları (H1–H8)

| Tarih | Kapı | Sonuç | Kanıt | Not |
|---|---|---|---|---|
| | H1–H8 | open / closed | `gate-check` çıktısı | |
