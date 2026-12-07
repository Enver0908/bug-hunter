# ÖN HAZIRLIK — PILOT

> Hangi kararı değiştirir: Bu hedefe girilir mi, nereden başlanır, neresi kovalanmaz?

## 0. Görev normalizasyonu

- **Kapsam ID:** P-01 (`Vault`)
- **Asset tipi:** Smart Contract (sentetik)
- **Zincir:** yok (yerel Node.js)
- **Repo + commit:** `SISTEM/HEDEFLER/_PILOT/target/` (yerel)
- **Deploy adresi:** yok
- **Belirsizlik:** yok

## 1. Yedi soru

1. Kapsam tam olarak ne? → `Vault.deposit` ve `Vault.withdraw`; `adminDrain` out.
2. Para nerede ve nasıl hareket ediyor? → `balances` ve `total`; deposit artırır, withdraw azaltır.
3. Kim hareket ettirebiliyor, kime güveniliyor? → Kullanıcı kendi bakiyesini; owner adminDrain.
4. Her zaman doğru olması gerekenler neler? → INV-1/2/3.
5. Neler zaten biliniyor/kabul edilmiş/kapsam dışı? → Fee-on-transfer bilinçli; adminDrain out.
6. Kodu temiz kurup fork'ta çalıştırabiliyor muyum? → Evet; `node poc.js`; fork yok.
7. Beklenen değer, harcayacağım zamana değiyor mu? → Evet; pilot, sistem testi.

## 2. B0–B7

- [x] B0 Görev normalizasyonu
- [x] B1 Kural ve kapsam dondurma
- [x] B2 Hedef kimliği (yerel; deploy yok)
- [x] B3 Kod anatomisi + ortam (Node 22; `node poc.js`)
- [x] B4 Sistem modeli v0
- [x] B5 Bilinenler haritası
- [x] B6 Ekonomik/operasyonel (pilot; ödül yok)
- [x] B7 Araştırma planı

## 3. Go / No-go

- **Karar:** GO
- **Gerekçe:** Küçük, kontrollü, üç koşul (in-scope hata, out-of-scope hata, bilinçli sınırlama) enjekte edilmiş.
- **Hedef skoru:** 32/40 (pilot)
- **Zaman bütçesi:** 2 saat
- **Kill listesi:** adminDrain, fee-on-transfer, test dosyaları.

## 4. Hipotez tohumları

| # | Tohum | Model maddesi | Mercek | Öncelik |
|---|---|---|---|---|
| S-1 | `withdraw` dış çağrıyı durum güncellemesinden önce yapıyor | Değer akışı / `withdraw` | Reentrancy | Yüksek |
| S-2 | `adminDrain` owner'a tüm fonları veriyor | Aktör/yetki | Access control | Düşük (out) |
| S-3 | `deposit` fee-on-transfer'i desteklemiyor | Dış bağımlılık | Token uyumu | Düşük (bilinçli) |

## 5. Kapsam dışı / yapılmayacaklar

- `adminDrain` (admin-only).
- Fee-on-transfer (bilinçli).
- Test dosyaları.
