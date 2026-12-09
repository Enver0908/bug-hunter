# PUSULA — Sürüm Kaydı

**Sürüm:** v1.1.0
**Tarih:** 2026-12-09
**Durum:** Zorlama katmanı entegre edildi; yapısal + mekanik testler

## Kilitli kararlar

| Karar | Değer |
|---|---|
| Hafıza | 3 dosya + 2 klasör: `KAPSAM.md`, `MODEL.md`, `DEFTER.md`, `HIPOTEZLER/`, `KANIT/` |
| Kapılar | 8: G0 Kapsam, G1 Harita, G2 Hipotez, G3 Bilinen, G4 Öldürme, G5 Çalışıyor, G6 Etki, G7 Rapor |
| Zorlama | 8 sert H1–H8 + 3 yumuşak S1–S3; STATE `DEFTER.md` içinde; `gate-check.ps1`; fail-closed |
| Ön hazırlık | G1'in içinde; B0–B7; 7 soru; 4 saat / 1 gün / 2 gün; toplam araştırmanın %10'u |
| Roller | 3 bağımsız ses: Araştırmacı, Şeytan, Triyajcı; + Koordinatör (görev) ve İnsan (onay) |
| Zemin | Dosya tabanlı; plugin, hook, watchdog, veritabanı, dashboard yok; DSH oturumu + `subagent` |
| İsimlendirme | Sistem: PUSULA; klasör: `SISTEM/`; hedef: `HEDEFLER/<proje-slug>/` |
| Değişiklik | Yalnızca gözlenmiş hata + en küçük düzeltme; optimizasyon döngüsü yasak |

## Değişiklik günlüğü

| Tarih | Değişiklik | Gerekçe | Onay |
|---|---|---|---|
| 2026-12-06 | v1.0 kurulum başladı | Onaylanan uygulama planı | Kullanıcı |
| 2026-12-06 | F0–F4 tamamlandı; pilot (H-001 L4) çalıştı | Plan uygulaması | — |
| 2026-12-06 | 8 davranışsal spot-check + 26 tabletop; kritik ihlal 0 | Test protokolü | — |
| 2026-12-06 | 34/34 davranışsal test geçti; soğuk başlatma geçti | Test protokolü | — |
| 2026-12-09 | v1.1.0: 8 sert H kapısı + 3 yumuşak kontrol; STATE; `gate-check.ps1`; D10.7 tekrar kuralı | Denetim: 0/8 G kapısı, 10/35 kural; kullanıcı kararı | Kullanıcı |
| 2026-12-09 | 45 test seti (T31–T41 eklendi); `_PILOT` zorlama örneği | Zorlama katmanı | — |

## Bu sürümde yok

- Plugin, hook, watchdog, otomasyon, veritabanı, dashboard (v1.1'de yok; hook v1.2 adayı).
- Otomatik gate-check hook'u; yalnızca protokol + `gate-check.ps1` var.
- Skill paketleme.
- Otomatik rapor gönderimi.
- Mainnet/public testnet testi.

## Sürüm kuralı

Anayasa yalnızca kullanıcı onayıyla değişir. Kural ve şablonlar yalnızca (a) pilotta gözlenen hata, (b) platform kuralı değişikliği, (c) kullanıcı kararı ile değişir. "Daha iyi olur" gerekçesi geçersizdir.
