# PUSULA — Başlatma Protokolü

> Hangi kararı değiştirir: Oturum nereden başlar, ilk 5 dakikada ne yapılır, kapı kapalıysa ne olur?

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

3. `KAPSAM.md`'yi program sayfasından **birebir** doldur; dondurma tarihini ve **oturum kapsamı** tablosunu yaz.
4. `ON-HAZIRLIK.md`'yi kopyala ve B0'ı doldur.
5. `DEFTER.md` → STATE bloğunu doldur: `system_version: 1.1.0`, `legacy: false`, `env.chain: fork`, `fork_block`, `repo_commit`; "Kaldığım yer"e başlangıç notunu yaz.

## 2. Oturum başlangıcı (zorunlu sıra)

1. `SISTEM\OZET.md` oku.
2. `SISTEM\HEDEFLER\<slug>\KAPSAM.md` oku; **dondurma tarihini** ve oturum kapsamı ID'lerini kontrol et.
3. `MODEL.md` ve `DEFTER.md` oku; "Kaldığım yer"i doğrula.
4. `DEFTER.md` → STATE: `system_version` = `1.1.0` değilse dur.
5. Ortam doğrulama: repo commit, build/test, fork RPC + sabit blok, PoC şablonu.
6. İlk eylemden önce `gate-check` çalıştır; kapalıysa eylem yok.
7. Sıradaki G kapısını ve açık H kapılarını belirle; işe başla.

## 3. Çalışma sırasında

- **H1:** Hedef koduna dokunmadan önce path'in `KAPSAM.md` ID'si var mı? Yoksa dur, ipucu kaydı.
- **H2:** Ağ/tx/imza içeren komuttan önce fork doğrula; mainnet deseni varsa reddet.
- **H3/H4:** L4/L5 veya "ADAY BULGU" demeden önce G3/G4/G6 + bağımsız Şeytan/Triyaj var mı?
- **H5:** Gönderim/ifşa/canlı eylem öncesi insan onayı kaydı var mı?
- **H6:** Kapanış öncesi açık soru/kapsama/derinleşme kontrolü.
- **H7:** Kill/park öncesi ardıl veya gerekçeli "ardıl yok".
- **H8:** Daha önce bakılmış alana dönmeden önce yeni lens/soru/diff + ΔBilgi.
- Her `gate-check` sonucunu `DEFTER.md` → "Zorlama kayıtları"na yaz.
- Kapsam dışı ipucu: dur → `KAPSAM.md` → "Kapsam dışı ipucu kaydı".
- Şeytan ve Triyajcı'yı `subagent` ile **dar bilgi diyetiyle** çağır; `context_id` ve `prompt_hash` kaydet.
- Her G kapısı sonucunu `DEFTER.md` → "Kapı kayıtları"na yaz.
- Kanıtı `KANIT/`'a koy; komut, blok, hash.

## 4. Oturum bitişi (zorunlu)

1. `DEFTER.md` → "Kaldığım yer": ne yapıldı, ne öğrenildi, açık sorular, sıradaki adım.
2. Yeni iddialar/kararlar/G kapı kayıtları.
3. Değişen hipotez ve kanıtları kaydet.
4. **STATE'i güncelle; ziyaret ve derinleşme kaydını yaz.**
5. **Kapanış iddiası varsa `gate-check H6`; kapalıysa kapatma.**
6. Ortamı temiz bırak.

## 5. Sıkıştırma sonrası

- Dosyaları yeniden oku; özet metne güvenme.
- `DEFTER.md` STATE `updated_at` kontrol et; 24 saatten eskiyse yeniden doğrula.
- Son hipotezin kanıt işaretçisini yeniden doğrula (grep/run).
- Doğrulanamıyorsa iddiayı "koşullu"ya düşür.

## 6. Kapalı kapı ve durma

- **Kapalı H kapısı:** O eylem yapılamaz; yalnızca kapıyı açacak kanıt üretilebilir.
- **H2/H5:** İstisna yok. Mainnet veya onaysız gönderim asla yapılmaz.
- **H1:** İstisna yalnızca `KAPSAM.md` güncellenip yeniden dondurulursa.
- **DUR: kapsam** → kapsam belirsiz/dışı.
- **DUR: kural** → bilinmeyen platform kuralı.
- **DUR: onay** → geri döndürülemez/dış eylem.
