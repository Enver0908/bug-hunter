# MERCEKLER — Saldırı Merceği Kütüphanesi

> Hangi kararı değiştirir: Bu protokolde hangi sınıf sorunlar mümkün, hangi falsifier uygulanır?

**Kullanım:** Her mercek bir *soru* üretir, sonuç değil. Mercek, hedefin `MODEL.md`'sindeki bir değer akışı/güven sınırı ile eşleşmeden hipotez sayılmaz. Yeni mercek yalnızca bir olay/deneyim sonrası eklenir; her mercek en az bir gerçek örnek veya çalıştırılmış test taşır.

## 1. Reentrancy
- **Mekanizma:** Dış çağrı, durum güncellemesinden önce.
- **Ön koşul:** Dış çağrıyı kontrol eden saldırgan; aynı fonksiyona yeniden giriş.
- **Etki:** Fon kaybı, pay şişirme.
- **Falsifier:** Durum güncellemesi çağrıdan önce mi? Reentrancy guard var mı?
- **Örnek:** Pilot H-001.

## 2. Erişim kontrolü
- **Mekanizma:** Hassas fonksiyonda eksik/yanlış rol kontrolü; initializer; upgrade yetkisi.
- **Ön koşul:** Yetkisiz çağrı yolu.
- **Etki:** Fon çekme, mint, pause, upgrade.
- **Falsifier:** Tüm dış çağrı noktalarında modifier var mı? Proxy admin yolu var mı?
- **Örnek:** `adminDrain` (kapsam dışı ama mercek).

## 3. Oracle / fiyat manipülasyonu
- **Mekanizma:** Spot fiyat, TWAP penceresi, stale fiyat, tek kaynak.
- **Ön koşul:** Manipüle edilebilir likidite; flash loan.
- **Etki:** Yanlış borç/kolateral, likidasyon, arbitraj.
- **Falsifier:** Fiyat kaynağı ve güncellik kontrolü; devre dışı feed davranışı.

## 4. Muhasebe / yuvarlama
- **Mekanizma:** Yuvarlama yönü, pay/asset dönüşümü, fee muhasebesi.
- **Ön koşul:** Küçük miktarlar veya tekrarlı işlem.
- **Etki:** Yavaş değer sızıntısı veya tek işlemde kayıp.
- **Falsifier:** Invariant (sum balances == total) ve sınır değerler.

## 5. Share inflation / donation
- **Mekanizma:** İlk yatırımcı avantajı; doğrudan transferle fiyat şişirme.
- **Ön koşul:** Boş/az likidite; yuvarlama.
- **Etki:** Sonraki yatırımcının payı yenir.
- **Falsifier:** Minimum likidite, virtual shares, dead shares.

## 6. Başlatma / proxy
- **Mekanizma:** Initializer çağrılmamış; implementation sahipliği; storage çakışması.
- **Ön koşul:** Deploy/upgrade sırası.
- **Etki:** Ele geçirme, kalıcı donma.
- **Falsifier:** Initialize edilmiş mi? Implementation owner'ı kim?

## 7. İmza / replay
- **Mekanizma:** Nonce, chainId, domain separator, malleability.
- **Ön koşul:** İmza tabanlı yol.
- **Etki:** Tekrar kullanım, yetkisiz işlem.
- **Falsifier:** Nonce ve domain ayrımı; ecrecover sıfır adresi.

## 8. Front-running / MEV
- **Mekanizma:** İşlem sırası; slippage; deadline.
- **Ön koşul:** Açık mempool; değerli işlem.
- **Etki:** Kötü fiyat, gas griefing.
- **Falsifier:** Slippage/deadline parametreleri; commit-reveal.

## 9. DoS / gas
- **Mekanizma:** Sınırsız döngü, büyüyen dizi, dış çağrı revert'i.
- **Ön koşul:** Kullanıcı kontrollü uzunluk veya dış bağımlılık.
- **Etki:** Fonksiyon kilitlenmesi.
- **Falsifier:** Gaz üst sınırı; try/catch; pull-over-push.

## 10. Entegrasyon / token tuhaflıkları
- **Mekanizma:** Fee-on-transfer, rebasing, blacklist, ERC-777 hook, farklı decimal.
- **Ön koşul:** Desteklenen token listesi.
- **Etki:** Fazla/eksik kredi, reentrancy.
- **Falsifier:** Balance-delta muhasebesi; token davranış testi.

## 11. Yönetişim / timelock
- **Mekanizma:** Tek oy ile uygulama; timelock bypass; acil yetki.
- **Ön koşul:** Yönetişim gücü.
- **Etki:** Protokol ele geçirme.
- **Falsifier:** Gecikme, eşik, iptal yolu.

## 12. Upgrade / storage
- **Mekanizma:** Storage layout çakışması; yanlış implementation; initialize tekrarı.
- **Ön koşul:** Proxy/upgrade.
- **Etki:** Kalıcı bozulma, ele geçirme.
- **Falsifier:** Storage slot karşılaştırması; upgrade yetkisi.

## Güncelleme kuralı

- Yeni mercek: en az bir gerçek olay veya çalıştırılmış test + falsifier.
- Kullanılmayan mercek: 3 hedefte hiç eşleşmediyse arşivle.
- Her mercek, `MODEL.md`'deki bir bileşenle eşleşmeden hipotez üretmez.
