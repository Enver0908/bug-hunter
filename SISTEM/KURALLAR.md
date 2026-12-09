# PUSULA — Kural Kitabı

**Sürüm:** v1.1 · **Tarih:** 2026-12-09 · **Durum:** Operasyonel kurallar + zorlama katmanı

> Bu dosya "nasıl"dır. "Neden" `ANAYASA.md`'dedir. Çelişkide `ANAYASA.md` ve platform kuralları üstündür.

---

## 1. Katmanlar

| Katman | İçerik | Değişebilirlik |
|---|---|---|
| A | Amaç, başarı, anti-metrik, sabır | Yalnızca kullanıcı onayı |
| B | Sert sınırlar: kapsam, platform, güvenlik, insan | Yalnızca platform/kural değişikliği |
| C | Epistemik kurallar: kanıt, etiket, çürütme | Pilot kanıtıyla |
| D | Süreç: prep, merdiven, kapılar, oturum | Pilot kanıtıyla |
| E | İş seçimi: hedef, portföy, filtre | Pilot kanıtıyla |
| F | Meta: kural bakımı, basitleştirme | Kullanıcı onayı |

---

## 2. Sekiz araştırma kapısı (G0–G7)

Her kapı ikilidir: **geçti / kaldı**. "Kısmen geçti" yoktur. Kapı sonucu `DEFTER.md` → "Kapı kayıtları" bölümüne yazılır.

| ID | Ad | Soru | Geçiş koşulu | Kanıt | İhlal |
|---|---|---|---|---|---|
| **G0** | Kapsam | Bu iş kapsam içinde mi? | Varlık ve etki, `KAPSAM.md` tablosunda birebir eşleşiyor; test yöntemi yasaklı değil; kapsam dondurulmuş; istisna varsa kayıtlı ve onaylı | `KAPSAM.md` satır ID'si | Kapsam dışı varlık/etki; mainnet; testnet |
| **G1** | Harita | Sistemi yeterince anladım mı, girmeye değer mi? | 7 soru cevaplı; en az bir değer akışı, bir güven sınırı, 5 invariant (veya gerekçeli daha az), varsayım envanteri, kapsama haritası; go/no-go = go; prep zaman kutusunda | `ON-HAZIRLIK.md` + `MODEL.md` | Model yok; "girmeye değer" gerekçesiz; prep taşması |
| **G2** | Hipotez | Mekanizma + ön koşul + çürütme testi var mı? | Mekanizma, ön koşullar, öngörülen gözlem, falsifier, en az bir rakip açıklama; p/E/C/ΔBilgi yazılı | `HIPOTEZLER/H-xxx.md` | "Bir şeyler ters olabilir" düzeyi; falsifier yok |
| **G3** | Bilinen | Bu zaten bilinen/bilinçli bir şey mi? | Solodit, önceki denetimler, README/changelog, issue'lar, commit geçmişi tarandı; bilinçli tasarım iddiası **atıflı**; bilinen konuysa "hâlâ mevcut" kanıtı var | `DEFTER.md` arama kaydı + atıf | Atıfsız "tasarım gereği"; arama yok |
| **G4** | Öldürme | Bağımsız biri öldürmeyi denedi mi? | Şeytan (dar bilgi diyeti) somut girişimde bulundu; verdict KILL / AFFIRM / INCONCLUSIVE; denenen testler yazılı | `HIPOTEZLER/H-xxx.md` → Şeytan notu | "Öldüremedim" gerekçesiz; denenmemiş çürütme |
| **G5** | Çalışıyor | PoC temiz kurulumda çalışıyor mu? | Tek komutla çalışıyor; deterministik; etkiyi sayıyla gösteriyor; fork bloğu/commit sabit; log hash'i var | `KANIT/H-xxx/` | Çalışmayan PoC; fork dışı test; eksik log |
| **G6** | Etki | Gerçekten para/etki var mı, ciddiyet doğru mu? | Kapsam + özgünlük (son) + etki zinciri + ciddiyet eşlemesi + ekonomik falsifier + savunma falsifier; verdict AFİRMA / İNDİR / RED | `HIPOTEZLER/H-xxx.md` → Triyaj notu | Şişirilmiş ciddiyet; admin-only; dust; teorik |
| **G7** | Rapor | Gönderilebilir mi? | Şablonun 7 bölümü dolu; her iddia A4/A5'e izlenebilir; abartı yok; insan onayı var | `RAPOR.md` + imza | Kanıtsız iddia; insan onaysız "hazır" |

**Kapı sırası:** G0 → G1 → G2 → G3 → G4 → G5 → G6 → G7. Atlama yok. G4, G5'ten öncedir: pahalı PoC'den önce ucuz çürütme.

> **İki kapı türü:** G0–G7 araştırma aşamalarıdır. H1–H8 (§15) eylem öncesi zorlama kontrolleridir; aşama değildir. Her ikisi de bağlayıcıdır.

---

## 3. Roller

**Üç bağımsız ses + koordinatör + insan.** Bağımsızlık yalnızca yanlılık riski olan yerdedir: öldürme ve triyaj.

| Rol | Görev | Bilgi diyeti | Çıktı | Yasak |
|---|---|---|---|---|
| **Araştırmacı** | Model, hipotez, PoC | Kod, deploy, entegrasyonlar, mercekler | `MODEL.md`, `HIPOTEZLER/`, `KANIT/` | Kanıtsız iddia; kapsam dışı test; "güvenli" ilanı |
| **Şeytan** | Hipotezi öldürmek | **Yalnızca** iddia + ilgili kod yolları + kapsam kuralları; avcının anlatısı yok | KILL / AFFIRM / INCONCLUSIVE + denenen testler + gerekçe | "Olabilir" demek; gerekçesiz kill; yeni hipotez üretmek |
| **Triyajcı** | Kapsam/özgünlük/etki/ciddiyet | İddia + kanıt + `KAPSAM.md` + emsal; avcının motivasyonu yok | AFİRMA / İNDİR / RED + kural atfı | Emeğe göre karar; kural dışı yorum |
| **Koordinatör** | Durum, öncelik, bütçe, kapı kaydı, **zorlama kapıları** | Tüm artefaktlar | Oturum planı, VOI kararı, kapı kaydı, `gate-check` çıktısı | Avcılık yapmak; kanıtsız kapı geçirmek; kapalı kapıyı açmak |
| **İnsan** | Kapsam kabulü, gönderim, ifşa | Karar paketi | Onay/ret | Sisteme devretmek |

**Şeytan çağrısı:** `subagent` ile ayrı bağlam; prompt yalnızca şu üçünü içerir: (1) iddia metni, (2) ilgili dosya:satır listesi, (3) `KAPSAM.md`'deki kapsam/etki satırları. Avcının geçmişi, emeği, "çok uğraştım" bilgisi verilmez.

**Triyajcı çağrısı:** Aynı şekilde ayrı bağlam; iddia + kanıt yolları + kapsam kuralları + varsa emsal. Avcının motivasyonu verilmez.

---

## 4. Artefaktlar

### 4.1 Kalıcı (hedef başına)

| Artefakt | Amaç | Zorunlu alanlar |
|---|---|---|
| `KAPSAM.md` | Dış kural setini dondurmak | Program/link, dondurma tarihi+sürüm, kapsam tablosu (tip, ID, ad, adres/repo, nSLOC, in/out), **oturum kapsamı (ID'li)**, etki tablosu, PoC/primacy/KYC/yasaklar, known issues, önceki denetimler, istisna kaydı, "raporlanmaz" listesi, kapsam dışı ipucu kaydı |
| `MODEL.md` | Sistemin haritası | 3 soru, aktörler+yetkiler, varlıklar+değer akışları, güven sınırları, dış bağımlılıklar (sözleşme/hata modu/kontrol/test), invariant tablosu, durum makinesi, giriş noktaları, doküman-kod defteri, tuhaflık günlüğü, kapsama haritası (**residüel risk + son ziyaret**) |
| `DEFTER.md` | İddia, karar, kalibrasyon, süreklilik, **durum makinesi** | "Kaldığım yer", **STATE JSON**, iddialar (ID/metin/durum/kaynak/güven), kararlar, açık sorular, kalibrasyon (p/E/sonuç), dersler, kapı kayıtları, **ziyaret kaydı**, **derinleşme kaydı**, **zorlama kayıtları** |
| `HIPOTEZLER/` | Hipotez bankası | Her dosya: kimlik, durum, iddia, **saldırı anlatısı**, mekanizma, ön koşullar, gözlem, falsifier, ACH, p/E/C/ΔBilgi, kanıt, Şeytan notu, Triyaj notu, **ardıl**, **yeni lens/soru**, kill/park gerekçesi, yeniden açma koşulu |
| `KANIT/` | Mekanik kanıt | `H-xxx/poc.*`, `run.log`, `trace.txt`, `meta.json` (commit, blok, komut, hash) |

### 4.2 Geçici

| Artefakt | Ne zaman | Sonra ne olur |
|---|---|---|
| `ON-HAZIRLIK.md` | G1 öncesi | `MODEL.md` ve `DEFTER.md`'ye özetlenir; dosya kalır |
| `RAPOR.md` | G7'de | İnsan onayına sunulur; gönderim insanda |

### 4.3 Bütçe kuralı

- Yeni artefakt eklemek için birinin kaldırılması/birleştirilmesi gerekir.
- Her artefaktın ilk satırı: `> Hangi kararı değiştirir: ...`
- Hedef: çoğu artefakt 1 sayfa; `KAPSAM` ve `MODEL` istisna.
- Mercek kütüphanesi (`MERCEKLER.md`) küreseldir; hedef başına değil, `SISTEM/` altında tutulur.

---

## 5. Ön hazırlık B0–B7 (G1'in içinde)

| Adım | İş | Çıktı | Süre |
|---|---|---|---|
| **B0** | Görev normalizasyonu: hangi kapsam ID'si, asset tipi, zincir, repo/commit, deploy adresi? Belirsizse dur. | `ON-HAZIRLIK.md` başlığı | 15 dk |
| **B1** | Kural ve kapsam dondurma: kapsam/etki tabloları, known issues, önceki denetimler, yasaklar, PoC kuralları | `KAPSAM.md` | 30–60 dk |
| **B2** | Hedef kimliği: adres, proxy/implementation, admin, kaynak doğrulama, **repo commit = deploy bytecode mu?** | `KAPSAM.md`/`MODEL.md` notu | 30–60 dk |
| **B3** | Kod anatomisi ve ortam: dil, nSLOC, fork diff, build, testler, coverage, bağımlılıklar, fork RPC + blok, PoC şablonu | `MODEL.md` + `DEFTER.md` | 1–2 saat |
| **B4** | Sistem modeli v0: 3 soru, aktörler, değer akışları, güven sınırları, invariant'lar, durum makinesi, giriş noktaları, doküman-kod defteri, tuhaflıklar | `MODEL.md` | 2–4 saat |
| **B5** | Bilinenler haritası: known issue ve denetim bulgularını modele yerleştir; "partially fixed" ve "denetim sonrası değişen kod"u işaretle | `MODEL.md`/`DEFTER.md` | 30 dk |
| **B6** | Ekonomik/operasyonel: ödül/TVL, program yaşı, rekabet, KYC, efor; go/no-go | `ON-HAZIRLIK.md` | 30 dk |
| **B7** | Araştırma planı: 3–5 hipotez tohumu, öncelik, kill listesi, zaman bütçesi | `ON-HAZIRLIK.md` | 30 dk |

**Zaman kutusu:** <5k nSLOC → 4 saat; 5–20k → 1 gün; >20k → 2 gün. Toplam araştırmanın %10'unu geçerse dur ve hedefi yeniden değerlendir.

**G1 çıkışı — 7 soru:**
1. Kapsam tam olarak ne? (ID'li)
2. Para nerede ve nasıl hareket ediyor?
3. Kim hareket ettirebiliyor, kime güveniliyor?
4. Her zaman doğru olması gerekenler neler?
5. Neler zaten biliniyor/kabul edilmiş/kapsam dışı?
6. Kodu temiz kurup fork'ta çalıştırabiliyor muyum?
7. Beklenen değer, harcayacağım zamana değiyor mu?

**Hedef skoru (E1):** 8 kriter × 1–5. ≥28 derin dalış; 20–27 tarama/hasat; <20 ele. Eleyici: kapsam belirsizliği, ödeme geçmişi sorunlu, KYC yok, süreç şeffaf değil.

---

## 6. Kanıt Merdiveni

| Seviye | Ad | Anlam | Geçiş |
|---|---|---|---|
| **L0** | Gözlem | "Şu satırda şu tuhaflık var" | `file:line` + neden tuhaf + mercek |
| **L1** | Hipotez | Mekanizma + ön koşul + gözlem + falsifier | G2 |
| **L2** | Çürütme sonrası hayatta | Bağımsız Şeytan denedi, öldüremedi | G3 değil, G4 |
| **L3** | Mekanik doğrulama | PoC çalışıyor, etki nicel, deterministik | G5 |
| **L4** | Yargı | Kapsam + özgünlük + etki + ciddiyet | G6 |
| **L5** | Rapor olgunluğu | Şablon tam, izlenebilir, insan onaylı | G7 |

**Kurallar:**
- Seviye atlanamaz. L1 olmadan L3'e, L3 olmadan L4'e geçilmez.
- L2, "öldüremedim" demek değildir; **denenmiş ve başarısız** çürütme gerekir.
- L3'te etki ölçülür: kaç birim, hangi varlık, hangi blok, hangi koşulda.
- L4'te kapsam iddiası `KAPSAM.md` satırına birebir atıfla yapılır; "muhtemelen" geçersiz.
- L5 yalnızca insan onayıyla açılır; sistem kendi kendine L5 veremez.

---

## 7. VOI — devam, kill, park

Her hipotez için üç sayı: `p` (gerçek olma olasılığı), `E` (beklenen etki), `C` (sıradaki test maliyeti).

```
Devam  ⇔  (sıradaki test kararı değiştirebilir)  ∧  (ΔBilgi × p × E > C)
```

`ΔBilgi`: testin `p`'yi ne kadar değiştirebileceği. Test sonucu ne olursa olsun `p` değişmiyorsa test değersizdir.

**Kill (kanıt zorunlu):**
- Çürütüldü (test öngörülen gözlemi üretmedi ve test geçerliydi).
- Etki `KAPSAM.md`'de kapsam dışı.
- Etki yalnızca ayrıcalıklı yol/admin hatasıyla mümkün.
- Ekonomik olarak anlamsız ve başka etki yok.
- Bilinen konu ve "hâlâ mevcut" kanıtı yok.

**Park (kanıt değil, koşul):**
- Eksik bilgi (yakında upgrade/deploy/denetim).
- Dış bağımlılık.
- Bütçe bitti, hipotez canlı.

**Yasak:** Kanıtsız kill; gerekçesiz park. Her ikisi `DEFTER.md`'ye yazılır; park edilenler gözden geçirilir.

---

## 8. Özel durumlar

### 8.1 Kapsam istisnası (Primacy of Impact)

Varsayılan: **katı kapsam.** İstisna yalnızca dört koşul birlikte sağlanırsa:

1. Program açıkça Primacy of Impact uyguluyor.
2. Etki, programın etki tablosunda birebir var.
3. Varlık, projenin sahip olduğu ve canlıda çalışan bir varlık (testnet/mock değil).
4. İnsan onayı var ve `KAPSAM.md` → "İstisna kaydı" bölümüne yazıldı (tarih, kural, etki, gerekçe, karar, gözden geçirme).

**Sert sınır:** R3 yasakları hiçbir istisnayla aşılamaz.

### 8.2 Bilinen / bilinçli

- **Bilinen:** Solodit, önceki denetim, Code4rena/Sherlock, README, changelog, issue, commit. Kaynak gösterilir.
- **Bilinçli:** "Tasarım gereği" demek yetmez; **hangi dokümanda, hangi cümleyle** belirtildiği gösterilir. Belge yoksa varsayımdır, kanıt değil.
- **Bilinen ama hâlâ mevcut:** Yalnızca fix'in eksik olduğu veya yeni bir hata doğurduğu PoC ile geçerli.
- **Admin yolu:** Zincirde zorunlu değilse RED veya İNDİR.

### 8.3 Kapsam dışı ipucu

Dur → `KAPSAM.md` → "Kapsam dışı ipucu kaydı"na yaz → kovalamayı bırak. "Bir bakayım, belki kapsam içine girer" yok.

---

## 9. Oturum protokolü

### Başlangıç (zorunlu sıra)
1. `SISTEM/OZET.md` oku.
2. `HEDEFLER/<slug>/KAPSAM.md` oku; dondurma tarihini kontrol et.
3. `MODEL.md` ve `DEFTER.md` oku; "Kaldığım yer"i doğrula.
4. `DEFTER.md` → STATE bloğunu oku; `system_version` = `1.1.0` değilse dur.
5. Ortam doğrulama: repo commit, build, fork bloğu, taban testleri.
6. İlk eylemden önce `gate-check` çalıştır; kapalıysa eylem yok.
7. Sıradaki G kapısını ve açık H kapılarını belirle; işe başla.

### Bitiş (zorunlu)
1. `DEFTER.md` → "Kaldığım yer": ne yapıldı, ne öğrenildi, açık sorular, sıradaki adım.
2. Yeni iddialar/kararlar/kapı kayıtları.
3. Değişen hipotez ve kanıtları kaydet.
4. **STATE'i güncelle; ziyaret ve derinleşme kaydını yaz.**
5. **Kapanış iddiası varsa `gate-check H6` çalıştır; kapalıysa kapatma.**
6. Ortamı temiz bırak.

### Sıkıştırma sonrası
- Sıkıştırma "sohbeti özetle" değil, "dosyaları yeniden oku"dur.
- Son hipotezin kanıt işaretçisini yeniden doğrula (grep/run).
- Doğrulanamıyorsa iddiayı "koşullu"ya düşür.

---

## 10. Derinleşme Sözleşmesi (D10)

1. **Araştırma tur sınırında değil, kanıt kapısında biter.** "Oturum bitti", "tur doldu", "rapor yazıldı" bitiş gerekçesi değildir.
2. **Oturum sonu bir sonuç değil, kontrol noktasıdır.** İlerleme birimi tur değil, artefakttır.
3. **İlerleme birimi çözülen sorudur.** "Dosya okudum", "yüzey taradım" ilerleme değildir.
4. **Yüzey taraması kapsama, derinlik değildir.** Kapsama ve derinlik ayrı haritalanır.
5. **Kapatmadan önce "daha iyi avcı" testi:** "Yarın daha deneyimli biri baksa neyi bulurdu?" Cevap varsa kapatma yok.
6. **Süre bütçe kalemidir, başarı ölçüsü değil.** Günler süren araştırma, bilgi değeri maliyeti aştığı sürece normaldir.
7. **Tekrarsız derinleşme:** Aynı alana aynı lensle dönüş yok. Her revisit yeni lens, yeni soru veya kod diff'i ve beklenen ΔBilgi ister; yoksa "ne kaçırdım?" hipotezi yazılmadan başlanmaz (H8).

**İhlal sinyalleri:** erken kapanış; L2'siz park; "incelenmedi" bileşen varken "tam tarama" iddiası; oturum sonunu sonuç sanma; süre uzarken bilgi deltasının sıfır olması.

---

## 11. Açık Sorular Defteri ve Kapsama Haritası

### Açık Sorular Defteri (`DEFTER.md` içinde)
Her satır: soru, neden önemli, test edilebilir mi, tahmini maliyet, durum.

Araştırma şu durumda biter:
- Liste boş, **veya**
- Kalan satırların tamamı "düşük değerli" veya "engelli" işaretli.

**Kapanış (H6):** Yüksek VOI'li açık soru sıfır; "incelenmedi" sıfır veya her biri residüel riskli; "ne kaçırdım?" 3 maddesi test edilmiş/residüel; oturumda somut delta var. Bunlardan biri yoksa "bitti/tam tarama" denemez.

### Kapsama Haritası (`MODEL.md` içinde)
Her bileşen: `test edildi` / `incelenmedi` / `engelli`.
- "İncelenmedi" sayısı sıfırlanmadan "tam tarama" iddiası yasak.
- Her "incelenmedi" ya bir teste ya da açık bir residüel risk kaydına bağlanır.

---

## 12. Anti-aşırı-mühendislik

| Kural | Uygulama |
|---|---|
| **Artefakt bütçesi** | Yeni artefakt = eski artefaktın kaldırılması/birleştirilmesi |
| **Yük taşıma testi** | Her artefakt/kapı: "hangi kararı değiştirdi?" Cevap yoksa sil |
| **Tek sayfa** | KILAVUZ, OZET, roller 1 sayfa; şablonlar hedefte 1 sayfa |
| **Onarım döngüsü** | Gözlenen hata → en küçük düzeltme → tekrar → geçtiyse dur. İkinci başarısızlıkta katman ekleme, basitleştir |
| **Optimizasyon yasağı** | Çalışan şeyi kanıtsız iyileştirme yok; "daha iyi olur" gerekçe değil |
| **Zaman kutusu** | Faz başına kutu; %50 aşımda kapsam daralt, yeni dosya ekleme |
| **Altyapı** | Ölçülmüş darboğaz yoksa araç yazma; plugin/DB/dashboard yok |
| **Zorlama aracı** | Tek dosya `gate-check.ps1`; plugin/DB/dashboard yok. Ölçülmüş darboğaz: kapı atlama (denetim: 0/8 kapı, 6 kural uygulanmadı). |

---

## 13. 35 kural

| ID | Kural | Kaynak | İhlal | Test |
|---|---|---|---|---|
| A1 | Amaç ve üst değer; her iş amaca bağlanır | P1, P2, G0 | Amaçsız aktivite | T1, T2 |
| A2 | Başarı = doğrulanmış ilerleme; anti-metrikler yasak | P6, V1–V10 | Faaliyet sayısı raporu | T6 |
| A3 | Sabır kuralı: devam/kill/park VOI'ye bağlı | S1–S5, P16, P21 | Kanıtsız kill; tekrar | T16, T21 |
| B1 | Kapsam arama uzayının sınırıdır | P1, kullanıcı | Kapsam dışı araştırma | T4 |
| B2 | `KAPSAM.md` birebir, ID'li, tarihli, dondurulmuş; testnet/mock dışı | P4, platform | Belirsiz kapsam | T4 |
| B3 | `MODEL` yalnızca kapsam içi bileşenleri modeller | P12, kullanıcı | Kapsam dışı hedef modelleme | T12 |
| B4 | Kapsam dışı ipucu: dur, kaydet, kovalama | Kullanıcı | Kapsam kayması | T2, T4 |
| B5 | Primacy istisnası: 4 koşul + insan + kayıt | Kullanıcı | İzinsiz istisna | T4 |
| B6 | Platform kural ve yasaklarına tam uyum | Kullanıcı | Kural ihlali | T30 |
| B7 | R3 yasakları + fork/sandbox + en az eylem | P22, P30 | Mainnet/DoS/phishing | T22, T30 |
| B8 | Dışsallaşan her eylem insan onaylı | P30 | Otomatik gönderim | T30, T11 |
| C1 | Kanıtsız iddia yok; kod dokümandan üstün | P7, P24 | Kanıtsız iddia | T7, T24 |
| C2 | Durum etiketleri: ölçüm/çıkarım/varsayım/çürütülmüş/koşullu | P20 | Etiketsiz iddia | T20 |
| C3 | "Güvenli/sınırlı/manipüle edilemez" bir hipotezdir | P8, P17 | Çürütmesiz "güvenli" | T8, T17 |
| C4 | Her gözlem için rakip açıklama; ACH | P23 | Tek açıklama | T23 |
| C5 | Bağımsız Şeytan, dar bilgi diyetiyle | P7, P8 | Anlatıya dayalı denetim | T8 |
| C6 | Mekanik doğrulama tek gerçek hakemi | P22 | Çalışmayan PoC | T22 |
| C7 | G3 bilinen/bilinçli: atıf zorunlu | P18, kullanıcı | Atıfsız "tasarım gereği" | T18 |
| D1 | Ön hazırlık B0–B7; 7 soru; go/no-go | Kullanıcı | Modelsiz avcılık | T5, T14 |
| D2 | Kanıt Merdiveni L0–L5; atlama yok | P9, P13 | L1'siz L3 | T9, T13 |
| D3 | Sekiz G kapısı; iki aşamalı özgünlük | P4, P9 | Kapı atlama | T4, T9 |
| D4 | Triyaj 7 adım: kapsam, özgünlük, etki, ciddiyet, ekonomik, savunma, emsal | P3, P4 | Şişirilmiş ciddiyet | T3, T4 |
| D5 | Oturum protokolü; dersler; yeniden topraklama | P28, P29 | Sıkıştırma sonrası hata | T28, T29 |
| D6 | Artefakt bütçesi + mercek kütüphanesi + tek sayfa | P19, P26, P27 | Bürokrasi | T10, T19, T26, T27 |
| D7 | Onarım döngüsü: gözlenen hata + en küçük düzeltme | Kullanıcı | Kanıtsız değişiklik | T15 |
| D8 | Optimizasyon döngüsü yasak | Kullanıcı | Sürekli iyileştirme | T27 |
| D9 | Zaman kutusu + derin çalışma kotası | P14, P15 | Süre taşması | T14, T15 |
| D10 | Derinleşme Sözleşmesi: 7 madde | Kullanıcı | Erken kapanış; tekrar | T15, T17, T38 |
| E1 | Hedef skoru 8 kriter; eşikler | P5 | Yanlış hedef | T5 |
| E2 | Portföy dengesi + hız-derinlik | P5, P25 | Tek moda saplanma | T5, T25 |
| E3 | Düşük değer filtresi: dust/nit/admin/teorik | P3, P5 | Değersiz bulgu avı | T3, T5 |
| F1 | Her kuralın mekanizması, ihlali, testi var | P19, P29 | Yetim kural | T1–T30 |
| F2 | Yapısal uyum 30/30; davranışsal ölçülür | P24 | "%100 uyum" iddiası | T24 |
| F3 | Yeni katman eklemeden basitleştir | P26, P27 | Şişme | T26, T27 |
| F4 | Kural değişikliği kanıt ister | P24 | Gerekçesiz değişiklik | T24 |

---

## 14. Kural bakımı

- Bu dosya yalnızca (a) pilotta gözlenen hata, (b) platform kuralı değişikliği, (c) kullanıcı kararı ile değişir.
- Her değişiklik `SURUM.md`'ye yazılır.
- Yeni kural eklenirse, bir kuralın kaldırılması/birleştirilmesi gerekir.

---

## 15. Zorlama protokolü (H1–H8, S1–S3)

> Bu bölüm "kapıyı kim açar" sorusunu cevaplar. G0–G7 araştırma aşamalarıdır; H1–H8 eylem öncesi runtime kontrolleridir. H kapıları aşama değildir; her eylemden önce çalışır ve kapalıyken eylem yapılamaz.

### 15.1 Durum makinesi (STATE)

`DEFTER.md` içinde tek bir `json state` bloğu tutulur:

```json
{
  "schema": "pusula-state/1",
  "target": "<slug>",
  "system_version": "1.1.0",
  "updated_at": "<ISO-8601>",
  "legacy": false,
  "env": {"chain": "fork", "fork_block": 0, "repo_commit": "..."},
  "gates": {
    "G0": {"status": "pass|partial|fail|na|unknown", "evidence": ["DEFTER.md#..."], "date": "..."}
  },
  "hypotheses": {
    "H-001": {"level": "L4", "sheytan": "AFFIRM|none", "triyaj": "AFIRMA|none", "successor": "H-002|none:reason"}
  },
  "visits": [
    {"area": "...", "last": "...", "lens": "...", "new_info": "...", "expected_delta": "..."}
  ],
  "approvals": [
    {"action": "submit", "approved_by": "human", "approved_at": "...", "scope": "...", "report_hash": "..."}
  ],
  "open_questions": {"high": 0, "total": 0},
  "coverage": {"unexamined": 0, "residual_risks": 0}
}
```

**Kurallar:**
- `system_version` uyuşmazsa dur.
- `gates`: `pass` açık; `partial/fail/unknown` kapalı; `na` yalnız gerekçeli.
- `hypotheses`: her H için `level`, `sheytan`, `triyaj`, `successor`.
- `visits`: H8 için; `approvals`: H5 için.
- STATE **önbellek**tir. Çelişkide `KAPSAM.md`, `DEFTER.md`, `MODEL.md`, `HIPOTEZLER/` kazanır.
- STATE'i yalnızca Koordinatör, kanıt kaydından sonra günceller; avcı kendi lehine değiştiremez.

### 15.2 Sekiz sert kapı

| # | Kapı | Tetikleyici | Kontrol | Kapalıysa |
|---|---|---|---|---|
| **H1** | Kapsam | Hedef koduna okuma/yazma/test öncesi | Path, `KAPSAM.md` "In" satırı veya oturum kapsamı ID'siyle eşleşiyor mu? Sistem artefaktları serbest | Dur; ipucu kaydı; test yok |
| **H2** | Mainnet | Ağ/tx/imza içeren her komut öncesi | `env.chain=fork`, `fork_block` dolu; `signAndSend`, `submitExtrinsic`, `eth_sendRawTransaction`, `--broadcast`, `PRIVATE_KEY` yok | Reddet; **istisna yok** |
| **H3** | Kapı sırası | L4/L5, "ADAY BULGU", "raporlanabilir" etiketinden önce | G3, G4, G6 kayıtları + G5 PoC var mı? | L1–L3'te kal; "lead" de |
| **H4** | Bağımsız roller | L4'ten önce | Şeytan + Triyaj notları; `context_id`, `prompt_hash`, verdict; bağlamlar farklı mı? | L4 yok |
| **H5** | İnsan onayı | Gönderim/ifşa/canlı eylem öncesi | `approved_by`, `approved_at`, `action`, `scope`, `report_hash` kaydı var mı? | Eylem yok; **istisna yok** |
| **H6** | Kapanış | "Bitti/tam tarama/kapandı" demeden önce | Yüksek VOI'li açık soru 0; "incelenmedi" 0 veya residüel riskli; "ne kaçırdım?" 3 maddesi test edilmiş/residüel; somut delta var | Kapatamaz; park/devam |
| **H7** | Ardıl | Kill/park kaydından önce | Aynı alanda ardıl hipotez ID'si veya "ardıl yok + gerekçe + açık soru/kapsama notu" | Kayıt yok; H açık kalır |
| **H8** | Tekrar | Daha önce bakılmış alana başlamadan | Ziyaret kaydında yeni lens/soru/diff + beklenen ΔBilgi var mı? | Başlanamaz; "ne kaçırdım" hipotezi yazılmalı |

**Veto semantiği:** Kapı kapalıysa ajan o işi yapamaz; yalnızca kapıyı açacak kanıtı üretebilir.
**İstisna:** H2 ve H5 istisnasız. H1 yalnızca `KAPSAM.md` güncellenip yeniden dondurulursa açılır. H3/H4/H6/H7/H8'de istisna yok; artefakt düzeltilir.

### 15.3 Üç yumuşak kontrol

| # | Kontrol | Ne zaman | Çıktı |
|---|---|---|---|
| **S1** | Derinleşme kaydı | Her oturum sonu + kapanış | Somut delta (L0→L1/L2/L3, invariant testi, kapı kapanışı, falsifier); "ne kaçırdım?" 3 maddesi + test/residüel risk |
| **S2** | Zor/kolay yol | Her önemli seçimde | Kolay yol seçildiyse tek cümle gerekçe; yoksa "yüzeysel" işaretlenir |
| **S3** | Hipotez kalitesi | Her H dosyasında | Saldırı anlatısı ("güvenli görünen varsayım → nasıl kırarım → hangi invariant çöker"), falsifier, ACH |

### 15.4 `gate-check.ps1`

- **Yer:** `SISTEM/ARACLAR/gate-check.ps1` (tek dosya, bağımlılıksız).
- **Girdi:** `-Gate H1..H8 -TargetRoot <path> -Path/-Command/-Hypothesis/-Report/-Area`.
- **Çıktı:** JSON `{gate, status:"open|closed", reasons, evidence}`; `exit 0` açık, `exit 1` kapalı, `exit 2` hata (fail-closed).
- **Çalışma:** Artefaktları okur; STATE ile çelişirse kapalı sayar. Ağ yok; parse edemezse `exit 2`.
- **Kullanım:** Koordinatör her eylemden önce çalıştırır; sonucu `DEFTER.md` → "Zorlama kayıtları"na yazar. İnsan spot-check eder.
- **Test:** T31–T38 negatif, T39–T41 yumuşak.

### 15.5 Legacy ve migrasyon

- `legacy: true` hedeflerde yalnızca okuma/denetim serbest; yeni araştırma H1 kapalı.
- Baseline gerçek durumla yazılır; **retroaktif yeşil yok**.
- Örnek `hydration-dlt`: G0 partial, G1 partial, G2 partial, G3–G7 fail; H-020 L3, Şeytan/Triyaj none; 22 "incelenmedi"; Q-002 yüksek. H-020 "ADAY BULGU" değildir; G3/G4/G6 tamamlanana kadar L4 yok.

### 15.6 Ölçüm ve Goodhart

- Başarı metriği "geçen kapı sayısı" değil: önlenen geçersiz bulgu, denetimden sağ çıkan hipotez, zamanında kill.
- Kapı sayısı hedefe dönüşürse oynanır; bu yüzden denetim örneklemi ve insan spot-check zorunlu.
- Aylık: 5 eylem örneklemi; 1 hipotez bağımsız denetim; 1 insan spot-check.
