# MODEL — PILOT

> Hangi kararı değiştirir: Nereye bakmalıyım, hangi varsayım test edilmeli, neresi incelenmedi?

## 1. Üç soru

- **Bu sistem ne?** Basit bir kasa; kullanıcılar yatırır/çeker.
- **Hangi mekanik problemi çözüyor?** Kullanıcı bakiyelerini ve toplam fonu tutar.
- **Aktörler kim?** Kullanıcı, owner, dış çağrı (hook).

## 2. Aktörler ve yetkiler

| Aktör | Yapabildiği | Güven düzeyi | Anahtar tipi |
|---|---|---|---|
| Kullanıcı | deposit, withdraw | Kendi bakiyesi kadar | yok |
| Owner | adminDrain | Yüksek (kapsam dışı) | yok |
| Hook | withdraw sırasında çağrılır | Dış; güvenilmez | yok |

## 3. Varlıklar ve değer akışları

| Varlık | Nereden girer | Nerede durur | Nereden çıkar | Kim taşır |
|---|---|---|---|---|
| Fon | deposit | `balances` / `total` | withdraw | Kullanıcı |

## 4. Güven sınırları

| Sınır | İki taraf | Hangi kontrol kapılıyor | Varsayım |
|---|---|---|---|
| Kullanıcı → Vault | Kullanıcı / sözleşme | Bakiye kontrolü | Kullanıcı kendi bakiyesinden fazlasını çekemez |
| Vault → Hook | Sözleşme / dış çağrı | Yok | Hook yeniden giriş yapmaz |
| Owner → Vault | Owner / sözleşme | `caller === "owner"` | Owner kötü niyetli değil (kapsam dışı) |

## 5. Dış bağımlılıklar

| Bağımlılık | Varsayılan sözleşme | Hata modu | Kontrol kimde | Test var mı |
|---|---|---|---|---|
| Token | Transfer tam miktarı teslim eder | Fee-on-transfer | Token | Bilinçli sınırlama (K-01) |
| Hook | Yeniden giriş yapmaz | Reentrancy | Dış çağrı | **Yok** (H-001) |

## 6. Invariant'lar

| ID | İfade | Kaynak | İhlal edilirse etki | Test durumu |
|---|---|---|---|---|
| INV-1 | `sum(balances) == total` | README | Kasa açığı | test edildi (H-001) |
| INV-2 | Kullanıcı bakiyesinden fazlasını çekemez | README | Fon kaybı | test edildi (H-001) |
| INV-3 | `total`, tüm bakiyeleri karşılar | README | Kasa iflası | test edildi (H-001) |

## 7. Durum makinesi

- Kurulum → deposit → withdraw → (adminDrain: kapsam dışı)
- `withdraw`: bakiye kontrolü → `total -= amount` → hook → `balances -= amount`

## 8. Giriş noktaları

| Fonksiyon | Kim çağırır | Ne yapar | Dış çağrı var mı |
|---|---|---|---|
| `deposit` | Kullanıcı | Bakiye ve total artırır | Hayır |
| `withdraw` | Kullanıcı | Bakiye ve total azaltır | **Evet** (hook) |
| `adminDrain` | Owner | Tümünü siler | Hayır (kapsam dışı) |

## 9. Doküman–kod uyuşmazlık defteri

| Doküman iddiası | Kaynak | Kodda doğrulandı mı | Not |
|---|---|---|---|
| Fee-on-transfer desteklenmez | `target/README.md` | Evet | Bilinçli sınırlama |
| Kullanıcı bakiyesinden fazlasını çekemez | `target/README.md` | **Kısmi** | Reentrancy ile ihlal edilebiliyor (H-001) |

## 10. Tuhaflık günlüğü

| # | Gözlem | Neden tuhaf | Durum |
|---|---|---|---|
| W-1 | `withdraw` hook'u bakiye güncellemesinden önce çağırıyor | Reentrancy riski | hipotez (H-001) |
| W-2 | `adminDrain` owner'a sınırsız yetki | Merkezileşme | kapsam dışı |

## 11. Kapsama haritası

| Bileşen | Durum | Bağlı test / risk |
|---|---|---|
| `deposit` | test edildi | H-001 |
| `withdraw` | test edildi | H-001 |
| `adminDrain` | incelenmedi | kapsam dışı; residüel risk |
| Hook | test edildi | H-001 |
