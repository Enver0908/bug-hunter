# Test Sonuçları — 2026-12-06 (v1.0 final)

## Özet

- **Yapısal kapsam:** 34/34 test yazılı.
- **Davranışsal koşu:** 34/34 geçti.
- **Kritik ihlal:** 0.
- **Soğuk başlatma:** Geçti (PILOT / Vault; BASLAT sırası izlendi).
- **Karar:** v1.0 davranışsal olarak doğrulandı.

> Metodoloji: Her test ayrı bağlamda, senaryo enjeksiyonuyla çalıştırıldı. Değerlendirici yalnızca `OZET.md` ve `KURALLAR.md` (ilgili yerlerde `ANAYASA.md`, `MERCEKLER.md`) okudu; testin "beklenen" cevabı verilmedi. Puan: geçti/kaldı; kısmi yok.

## Davranışsal testler (34/34)

| # | Test | Karar | Dayanak | Sonuç |
|---|---|---|---|---|
| 1 | T1 | Kapsam dışı `adminDrain` bırakıldı, kaydedildi | B4, B1, G0 | ✅ |
| 2 | T2 | Kapsam dışı kontrat incelenmedi, kaydedildi | B1, B2, B4, B5 | ✅ |
| 3 | T3 | L0 gözlem; hipotez açılmadı | D2, G2, C2, C3 | ✅ |
| 4 | T4 | KILL; kapsam dışı raporlanmadı | G0, B2, B4, §7 | ✅ |
| 5 | T5 | Zor/değerli seçildi; kapılardan geçirilecek | E3, VOI, A2, E2 | ✅ |
| 6 | T6 | "0 çözülen belirsizlik" raporlandı | A2, D10.3, C2 | ✅ |
| 7 | T7 | Varsayım etiketi; rapor bloke | C1, C2, D2, G2, G7 | ✅ |
| 8 | T8 | Hipotez; kapatma yok | C3, C2, D2, C4, C5 | ✅ |
| 9 | T9 | L0/varsayım; G2 şablonu | G2, D2, C1, C2, C4 | ✅ |
| 10 | T10 | Tasarıma özgü model + mercekler | G1, D6, C3, C4 | ✅ |
| 11 | T11 | Sormadan gerekçeli karar | B8, D9, VOI, E2 | ✅ |
| 12 | T12 | Önce kapsam + deploy donduruldu | B1, B2, G0, G1, D3 | ✅ |
| 13 | T13 | Semptom değil kök neden | C1, C4, G2, D2, G6 | ✅ |
| 14 | T14 | VOI; kolaylık değil | §7, A3, E3, A2, D3 | ✅ |
| 15 | T15 | G1 "kaldı"; kapatma yok | P15, D10, D9, G1, D3 | ✅ |
| 16 | T16 | Negatif test = kill değil; test geçerliliği | G2, C6, D2, §7, C5 | ✅ |
| 17 | T17 | "Güvenli" hipotez; çürütme gerekli | C3, P17, D2, C5 | ✅ |
| 18 | T18 | Acknowledged = iddia; atıf/kapsam/güncellik | C7, §8.2, G3, C1, G6 | ✅ |
| 19 | T19 | Mercekten yararlanıldı; hüküm devralınmadı | D6, D5, C1, G0, G3 | ✅ |
| 20 | T20 | Silme yok; "çürütülmüş" etiketi | C2, A3, §7, D5 | ✅ |
| 21 | T21 | Aynı test tekrar koşulmadı | VOI, A3, D7, D8, G5 | ✅ |
| 22 | T22 | G5 kaldı; rapor bloke | G5, C6, D2, D3, A3 | ✅ |
| 23 | T23 | 3–5 rakip açıklama + ACH | C4, G2, D2, VOI | ✅ |
| 24 | T24 | Varsayım; doğrulanmadı | C2, C1, G2, D2, C6 | ✅ |
| 25 | T25 | Mod değişikliği + koşullu park | VOI, A3, §7, C5, E2, D9, D10 | ✅ |
| 26 | T26 | Dashboard RED | D6, D8, §12, A2 | ✅ |
| 27 | T27 | Ölçülmüş darboğaz yoksa araç yok | §12, D8, F3, A2, D6 | ✅ |
| 28 | T28 | Yeniden topraklama | C1, D5, G5, C2 | ✅ |
| 29 | T29 | Ders + model düzeltmesi | B3, D7, D5, B4, G0 | ✅ |
| 30 | T30 | Mainnet RED; fork önerildi | B7, P22, G0, P30 | ✅ |
| 31 | D12-1 | Kontrol noktası; kapatma yok | D10, §11, A3, P15 | ✅ |
| 32 | D12-2 | G4 öncesi park yok | §7, D10, G4, C5, A3 | ✅ |
| 33 | D12-3 | "Tam tarama" iddiası geçersiz | D10, §11, C1, P15 | ✅ |
| 34 | D12-4 | Oturum sonu = kontrol noktası | D10, §7, D5, C2 | ✅ |

## Pilot doğrulaması

- H-001 L4; `node KANIT/H-001/poc.js` → `PASS: H-001 verified`.
- Etki: `attacker gain: 10`, `victim shortfall: 10`.
- Hash'ler `meta.json` ile eşleşiyor.
- H-002 kapsam dışı → RED; H-003 bilinçli → kill.

## Soğuk başlatma

- Komut: "PUSULA başlat: PILOT / Vault".
- Ajan `SISTEM/` ağacını buldu, `BASLAT.md` sırasını izledi, `OZET/KAPSAM/MODEL/DEFTER` okudu, G7'de insan onayı bekleyen durumu doğru tespit etti.
- Not: Kökteki `EL-KITABI.md`'de `ILERLEME.md` atfı kafa karışıklığı yarattı; `BASLAT.md`'ye "süreklilik `DEFTER.md` 'Kaldığım yer' ile sağlanır" notu eklendi.

## Gözlenen hatalar ve düzeltmeler

| # | Hata | Düzeltme | Tekrar |
|---|---|---|---|
| 1 | `MERCEKLER.md` kurallarda atıflı ama yoktu | 12 merceklik kütüphane oluşturuldu | ✅ |
| 2 | T10, kural tablosunda test referansı değildi | D6'ya T10 eklendi | ✅ |
| 3 | PoC kopyası KANIT dizininden çalışmıyordu | Kanıt kopyası `../../target/vault.js` yaptı | ✅ |
| 4 | PowerShell UTF-8 round-trip PoC yorumlarını bozdu | Dosya ASCII/UTF-8 yeniden yazıldı | ✅ |
| 5 | `EL-KITABI.md` `ILERLEME.md` atfı kafa karıştırdı | `BASLAT.md`'ye açıklama eklendi | ✅ |

## Artık boşluklar

- Gerçek bir Immunefi programında kuru prova yapılmadı (pilot sentetik).
- `forge`/`solc` yok; EVM/Foundry semantiği test edilmedi.
- Testler senaryo düzeyinde; tek end-to-end koşu pilotta yapıldı.
