# PUSULA — Özet (1 sayfa)

**Amaç:** Kapsam içi, özgün, ekonomik olarak gerçek ve çalışan PoC ile kanıtlanmış bulgular üretmek; bunları platform kurallarına uygun, savunulabilir bir rapora dönüştürmek.

## Sekiz kapı

| Kapı | Tek soru |
|---|---|
| G0 Kapsam | Bu iş kapsam içinde mi? |
| G1 Harita | Sistemi yeterince anladım mı, girmeye değer mi? |
| G2 Hipotez | Mekanizma + ön koşul + çürütme testi var mı? |
| G3 Bilinen | Bu zaten bilinen/bilinçli bir şey mi? |
| G4 Öldürme | Bağımsız biri öldürmeyi denedi mi? |
| G5 Çalışıyor | PoC temiz kurulumda çalışıyor mu? |
| G6 Etki | Gerçekten para/etki var mı, ciddiyet doğru mu? |
| G7 Rapor | Gönderilebilir mi? |

## Roller

| Rol | Tek satır |
|---|---|
| Araştırmacı | Model, hipotez, PoC üretir. |
| Şeytan | Dar bilgi diyetiyle hipotezi öldürmeye çalışır. |
| Triyajcı | Kapsam/özgünlük/etki/ciddiyet yargısı verir. |
| Koordinatör | Durum, öncelik, bütçe, kapı kaydı. |
| İnsan | Kapsam kabulü, gönderim, ifşa onayı. |

## Beş artefakt

| Artefakt | Tek satır |
|---|---|
| `KAPSAM.md` | Dondurulmuş kapsam, etki tablosu, yasaklar, known issues, istisna kaydı. |
| `MODEL.md` | Aktörler, değer akışları, güven sınırları, invariant'lar, kapsama haritası. |
| `DEFTER.md` | Kaldığım yer, iddialar, kararlar, açık sorular, kalibrasyon, dersler. |
| `HIPOTEZLER/` | Her hipotez bir dosya; L0–L5 durumu ve kanıt işaretçileri. |
| `KANIT/` | PoC, log, fork bloğu, hash; yeniden üretilebilir. |

## On değişmez

1. Kapsam arama uzayının sınırıdır; kapsam dışına bakılmaz.
2. Immunefi kural ve yasaklarına tam uyum; ihlalde dur.
3. Mainnet/public testnet testi yok; yalnızca fork/sandbox.
4. Rapor gönderimi, ifşa ve canlı sisteme dokunan her eylem insan onaylı.
5. Kanıtsız iddia yok; her iddia durum etiketi + kanıt işaretçisi taşır.
6. "Güvenli/sınırlı/manipüle edilemez" bir hipotezdir; çürütülmeden kapanmaz.
7. Bilinen/bilinçli: atıf yoksa geçerli değil.
8. "Bilinen ama hâlâ mevcut" yalnızca fix'in eksik olduğu PoC ile geçerli.
9. Ölü hipotez kanıtla ölür; silinmez, üstü çizilir.
10. Her artefakt ve kapı "hangi kararı değiştirdi?" sorusuna cevap verir.

## Dur

- Kapsam belirsizse veya kapsam dışına çıkıyorsan dur.
- Bilinmeyen kural veya yetki varsa dur, sor.
- Geri döndürülemez/dış eylem varsa insan onayı olmadan yapma.
