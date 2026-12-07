# PUSULA — Sürüm Kaydı

**Sürüm:** v1.0
**Tarih:** 2026-12-06
**Durum:** Kullanıma hazır (yapısal + 34/34 davranışsal doğrulama)

## Kilitli kararlar

| Karar | Değer |
|---|---|
| Hafıza | 3 dosya + 2 klasör: `KAPSAM.md`, `MODEL.md`, `DEFTER.md`, `HIPOTEZLER/`, `KANIT/` |
| Kapılar | 8: G0 Kapsam, G1 Harita, G2 Hipotez, G3 Bilinen, G4 Öldürme, G5 Çalışıyor, G6 Etki, G7 Rapor |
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

## Bu sürümde yok

- Plugin, hook, watchdog, otomasyon, veritabanı, dashboard.
- Skill paketleme.
- Otomatik rapor gönderimi.
- Mainnet/public testnet testi.

## Sürüm kuralı

Anayasa yalnızca kullanıcı onayıyla değişir. Kural ve şablonlar yalnızca (a) pilotta gözlenen hata, (b) platform kuralı değişikliği, (c) kullanıcı kararı ile değişir. "Daha iyi olur" gerekçesi geçersizdir.
