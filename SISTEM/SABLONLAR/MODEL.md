# MODEL — <Proje / Alan>

> Hangi kararı değiştirir: Nereye bakmalıyım, hangi varsayım test edilmeli, neresi incelenmedi?

## 1. Üç soru

- **Bu sistem ne?** <DEX / lending / bridge / staking ...>
- **Hangi mekanik problemi çözüyor?** <tek cümle>
- **Aktörler kim?** <kullanıcı, LP, admin, oracle, keeper, governance ...>

## 2. Aktörler ve yetkiler

| Aktör | Yapabildiği | Güven düzeyi | Anahtar tipi |
|---|---|---|---|
| | | | |

## 3. Varlıklar ve değer akışları

| Varlık | Nereden girer | Nerede durur | Nereden çıkar | Kim taşır |
|---|---|---|---|---|
| | | | | |

## 4. Güven sınırları

| Sınır | İki taraf | Hangi kontrol kapılıyor | Varsayım |
|---|---|---|---|
| | | | |

## 5. Dış bağımlılıklar

| Bağımlılık | Varsayılan sözleşme | Hata modu | Kontrol kimde | Test var mı |
|---|---|---|---|---|
| ERC-20 | Transfer tam miktarı teslim eder | Fee-on-transfer, rebasing, blacklist | Token | |
| Oracle | Fiyat doğru ve güncel | Spot manipülasyon, stale | Oracle/governance | |
| Bridge | Mesaj atomik gelir | Gecikme, replay | Bridge | |
| Keeper | İşlem zamanında gelir | Sansür, gas | Keeper | |

## 6. Invariant'lar

| ID | İfade | Kaynak | İhlal edilirse etki | Test durumu |
|---|---|---|---|---|
| INV-1 | | | | test edildi / incelenmedi / engelli |

## 7. Durum makinesi

- Deploy → initialize → aktif → pause → upgrade → migration
- <Her geçişin koşulu ve yetkisi>

## 8. Giriş noktaları

| Fonksiyon | Kim çağırır | Ne yapar | Dış çağrı var mı |
|---|---|---|---|
| | | | |

## 9. Doküman–kod uyuşmazlık defteri

| Doküman iddiası | Kaynak | Kodda doğrulandı mı | Not |
|---|---|---|---|
| | | evet / hayır / kısmi | |

## 10. Tuhaflık günlüğü

| # | Gözlem | Neden tuhaf | Durum |
|---|---|---|---|
| W-1 | | | hipotez / elendi / kapsam dışı |

## 11. Kapsama haritası

| Bileşen | Durum | Bağlı test / risk | Residüel risk | Son ziyaret |
|---|---|---|---|---|
| | test edildi / incelenmedi / engelli | | var / yok — açıklama | |

> **Kapanış (H6):** "İncelenmedi" sayısı sıfır değilse her satır için residüel risk kaydı gerekir; yoksa "tam tarama" veya "bitti" denemez.
