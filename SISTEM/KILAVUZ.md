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

## Araştırma kapıları (G0–G7)

G0 Kapsam → G1 Harita → G2 Hipotez → G3 Bilinen → G4 Öldürme → G5 Çalışıyor → G6 Etki → G7 Rapor.

## Zorlama kapıları (H1–H8)

| Kapı | Tek soru | Kapalıysa |
|---|---|---|
| H1 Kapsam | Bu dosya ID'li kapsamda mı? | Açma/test yok |
| H2 Mainnet | Fork'ta mıyım? | Komut reddedilir |
| H3 Kapı sırası | G3/G4/G6 + G5 var mı? | L4/bulgu yok |
| H4 Bağımsız roller | Şeytan + Triyaj ayrı bağlamda mı? | L4 yok |
| H5 İnsan onayı | Onay kaydı var mı? | Gönderim yok |
| H6 Kapanış | Açık soru/incelenmedi kaldı mı? | Kapatma yok |
| H7 Ardıl | Kill/park sonrası devam var mı? | Kayıt yok |
| H8 Tekrar | Yeni lens/soru/diff var mı? | Başlanamaz |

> Her eylemden önce `gate-check` çalışır; sonuç `DEFTER.md` → "Zorlama kayıtları"na yazılır. H2 ve H5'te istisna yoktur.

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
