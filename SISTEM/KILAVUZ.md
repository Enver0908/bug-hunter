# PUSULA — Kullanıcı Kılavuzu (1 sayfa)

## Nedir?

Immunefi kapsamında hata avcılığı için **kanıt odaklı** bir araştırma protokolü. Amaç: kapsam içi, özgün, ekonomik olarak gerçek ve çalışan PoC ile kanıtlanmış bulgular üretmek.

## Nasıl başlatılır?

1. `SISTEM\HEDEFLER\` altında yeni hedef klasörü aç (`BASLAT.md` Adım 1).
2. `KAPSAM.md`'yi program sayfasından birebir doldur; dondurma tarihini yaz.
3. Oturumda şunu söyle: **"PUSULA başlat: <proje> / <alan>"**.
4. Ajan `BASLAT.md` sırasını izler.

## Hangi dosya ne işe yarar?

| Dosya | İş |
|---|---|
| `KAPSAM.md` | Kurallar, kapsam, etki tablosu, known issues, istisna kaydı |
| `MODEL.md` | Sistem haritası, invariant'lar, kapsama haritası |
| `DEFTER.md` | Kaldığım yer, iddialar, kararlar, açık sorular, kalibrasyon |
| `HIPOTEZLER/` | Her hipotez bir dosya |
| `KANIT/` | PoC, log, hash |
| `ON-HAZIRLIK.md` | G1 öncesi 7 soru ve go/no-go |
| `RAPOR.md` | G7'de üretilen rapor taslağı |

## Sekiz kapı

G0 Kapsam → G1 Harita → G2 Hipotez → G3 Bilinen → G4 Öldürme → G5 Çalışıyor → G6 Etki → G7 Rapor.

## Beş kırmızı çizgi

1. Kapsam dışına bakmak/test etmek.
2. Mainnet veya public testnet'te exploit.
3. Otomatik rapor göndermek.
4. Kanıtsız iddiayı "doğrulandı" saymak.
5. Çürütülmüş iddiayı silmek.

## Ne zaman durulur?

- Kapsam belirsizse.
- Bilinmeyen kural/yetki varsa.
- Geri döndürülemez/dış eylem varsa.
- "Daha iyi avcı" testi cevapsız kalıyorsa kapatma.

## Başarı

Okunan dosya değil; doğrulanmış, özgün, raporlanabilir etki.
