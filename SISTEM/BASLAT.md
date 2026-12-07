# PUSULA — Başlatma Protokolü

> Hangi kararı değiştirir: Oturum nereden başlar, ilk 5 dakikada ne yapılır?

## 1. Yeni hedef kurulumu (≤30 dakika)

> Not: Kökteki `PUSULA.md` ve `EL-KITABI.md` araştırma ekidir; operasyonel kaynak `SISTEM/`'dir. Süreklilik `DEFTER.md` → "Kaldığım yer" ile sağlanır; ayrı bir `ILERLEME.md` yoktur.

1. Hedef slug'ı seç: `<proje>-<alan>` (küçük harf, tire).
2. Klasörü oluştur:

```powershell
New-Item -ItemType Directory -Force "SISTEM\HEDEFLER\<slug>\HIPOTEZLER", "SISTEM\HEDEFLER\<slug>\KANIT"
Copy-Item "SISTEM\SABLONLAR\KAPSAM.md" "SISTEM\HEDEFLER\<slug>\KAPSAM.md"
Copy-Item "SISTEM\SABLONLAR\MODEL.md" "SISTEM\HEDEFLER\<slug>\MODEL.md"
Copy-Item "SISTEM\SABLONLAR\DEFTER.md" "SISTEM\HEDEFLER\<slug>\DEFTER.md"
```

3. `KAPSAM.md`'yi program sayfasından **birebir** doldur; dondurma tarihini yaz.
4. `ON-HAZIRLIK.md`'yi kopyala ve B0'ı doldur.
5. `DEFTER.md` → "Kaldığım yer"e başlangıç notunu yaz.

## 2. Oturum başlangıcı (zorunlu sıra)

1. `SISTEM\OZET.md` oku.
2. `SISTEM\HEDEFLER\<slug>\KAPSAM.md` oku; **dondurma tarihini** kontrol et.
3. `MODEL.md` ve `DEFTER.md` oku; "Kaldığım yer"i doğrula.
4. Ortam doğrulama:
   - repo commit,
   - build/test çalışıyor mu,
   - fork RPC + sabit blok,
   - PoC şablonu.
5. Sıradaki kapıyı belirle (G0–G7).
6. İşe başla.

## 3. Çalışma sırasında

- Her yeni bileşen/hipotez için **G0 kapsam kontrolü** tekrarla.
- Kapsam dışı ipucu: dur → `KAPSAM.md` → "Kapsam dışı ipucu kaydı".
- Şeytan ve Triyajcı'yı `subagent` ile **dar bilgi diyetiyle** çağır.
- Her kapı sonucunu `DEFTER.md` → "Kapı kayıtları"na yaz.
- Kanıtı `KANIT/`'a koy; komut, blok, hash.

## 4. Oturum bitişi (zorunlu)

1. `DEFTER.md` → "Kaldığım yer": ne yapıldı, ne öğrenildi, açık sorular, sıradaki adım.
2. Yeni iddialar/kararlar/kapı kayıtları.
3. Değişen hipotez ve kanıtları kaydet.
4. Ortamı temiz bırak.

## 5. Sıkıştırma sonrası

- Dosyaları yeniden oku; özet metne güvenme.
- Son hipotezin kanıt işaretçisini yeniden doğrula (grep/run).
- Doğrulanamıyorsa iddiayı "koşullu"ya düşür.

## 6. Durma komutları

- `DUR: kapsam` → kapsam belirsiz/dışı.
- `DUR: kural` → bilinmeyen platform kuralı.
- `DUR: onay` → geri döndürülemez/dış eylem.
