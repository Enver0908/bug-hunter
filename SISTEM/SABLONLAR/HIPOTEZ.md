# H-<id> — <tek cümlelik iddia>

> Hangi kararı değiştirir: Bu hipotez canlı mı, sıradaki test ne, öldü mü?

## 1. Durum

- **Seviye:** L0 / L1 / L2 / L3 / L4 / L5 / kill / park
- **p (gerçek olma olasılığı):** 0.xx — gerekçe: <...>
- **E (beklenen etki):** $___ — varlık/senaryo: <...>
- **C (sıradaki test maliyeti):** <saat/$>
- **ΔBilgi:** 0.xx — testin p'yi ne kadar değiştirebileceği
- **Sıradaki test:** <tek cümle>
- **Ardıl:** <H-xxx | yok — gerekçe + açık soru/kapsama notu>
- **Yeni lens/soru (revisit):** <yeni lens | yeni soru | kod diff'i | yok>

## 2. İddia

<Salgırgan X yaparak Y'yi kaybettirebilir; çünkü Z.>

## 2.1 Saldırı anlatısı (S3)

<Güvenli görünen varsayım: ...>
<Ben bu sistemi nasıl kırardım: ...>
<Hangi invariant çöker: ...>
<Bu anlatıyı çürütecek tek test: ...>

## 3. Mekanizma

<Hangi kod yolu, hangi sırayla, hangi koşulda yanlış davranıyor? `file:line` atıfları.>

## 4. Ön koşullar

- [ ] Saldırganın sahip olması gereken: <...>
- [ ] Zincir/durum koşulu: <...>
- [ ] Kullanıcı etkileşimi: <...>
- [ ] Zaman penceresi: <...>
- [ ] Ayrıcalıklı yol mu? <evet/hayır>

## 5. Öngörülen gözlem

<Test çalışırsa ne görürüz? Sayı, olay, bakiye değişimi.>

## 6. Falsifier

<Hangi test, hipotez yanlışsa kesin olarak başarısız olur?>

## 7. Rakip açıklamalar (ACH)

| Açıklama | Destekleyen kanıt | Aykırı kanıt |
|---|---|---|
| H1 (bu hipotez) | | |
| H2 | | |
| H3 | | |

## 8. Kanıt işaretçileri

- Kod: `path/file.sol:123-145`
- Deploy: `0x...` (blok: ___)
- Log: `KANIT/H-xxx/run.log` (sha256: ___)
- Çalıştırma: `<tek komut>`

## 9. Şeytan notu (bağımsız)

- **Verdict:** KILL / AFFIRM / INCONCLUSIVE
- **Denenen testler:** <...>
- **Gerekçe:** <öldürdüyse hangi kanıtla; öldüremediyse neden>

## 10. Triyaj notu (bağımsız)

- **Kapsam:** `KAPSAM.md` satırı ___
- **Özgünlük:** Solodit / denetim / rakip taraması ___
- **Ciddiyet:** `KAPSAM.md` satırı ___
- **Ekonomik falsifier:** ___
- **Savunma falsifier:** ___
- **Karar:** AFİRMA / İNDİR / RED
- **Gerekçe:** <kural atfı>

## 11. Kapanış

- **Kill/park gerekçesi:** <...>
- **Ardıl:** <H-xxx | yok — gerekçe + açık soru/kapsama notu>
- **Yeniden açma koşulu:** <hangi yeni bilgiyle açılır>
