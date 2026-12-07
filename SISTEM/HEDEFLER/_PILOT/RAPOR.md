# RAPOR — Reentrancy in `withdraw` lets an attacker drain other depositors' funds

> Hangi kararı değiştirir: Bu rapor gönderilebilir mi?

**Durum:** Taslak — insan onayı bekliyor. Sentetik pilot; gerçek programa gönderilmez.

## 1. Başlık

Reentrancy in `withdraw` lets an attacker drain other depositors' funds

## 2. Özet

`Vault.withdraw`, dış çağrıyı (hook) kullanıcı bakiyesi güncellenmeden önce yapıyor. Saldırgan hook içinden `withdraw`'ı yeniden çağırarak bakiyesinden fazlasını çekiyor; kasa diğer yatırımcıların fonlarından açık veriyor.

## 3. Detaylar

`target/vault.js:20-31`:

```js
withdraw(user, amount) {
  const bal = this.balances.get(user) || 0n;
  if (bal < amount) throw new Error("insufficient");
  if (this.total < amount) throw new Error("insolvent");
  this.total -= amount;
  if (this.hook) this.hook(user, amount); // external call before state update
  this.balances.set(user, bal - amount);
  return amount;
}
```

Hook, ikinci `withdraw` çağrısında `bal` değerini hâlâ eski (10) görür; ikinci çekim de geçer. Dış çağrı dönünce bakiye iki kez sıfırlanır.

## 4. Etki

- **Varlık:** Kasa fonları
- **Miktar:** Saldırgan 10 yatırır, 20 alır; kasa 10 birim açık verir (pilot ölçeği)
- **Kim etkilenir:** Diğer yatırımcılar (mağdur 100 alacak, kasada 90 var)
- **Koşul:** Hook'un saldırgan tarafından kontrol edilmesi
- **Saldırgan maliyeti:** ~0 (tek çağrı)

## 5. Risk kırılımı

- Ön koşullar: hook kontrolü; 10 birim deposit
- Ayrıcalık: hayır
- Kullanıcı etkileşimi: hayır
- Olasılık: yüksek (kod yolu net)
- Ciddiyet: Critical — kullanıcı fonlarının doğrudan kaybı (`KAPSAM.md`)

## 6. Öneri

Durumu dış çağrıdan **önce** güncelle (checks-effects-interactions):

```js
this.balances.set(user, bal - amount);
this.total -= amount;
if (this.hook) this.hook(user, amount);
```

Alternatif: reentrancy guard.

## 7. Referanslar

- Kod: `target/vault.js:20-31`
- Kapsam: `KAPSAM.md` P-01

## 8. PoC

```bash
node KANIT/H-001/poc.js
```

- Fork bloğu: yok (yerel)
- Commit: `local-synthetic-v1`
- Çıktı: `attacker gain: 10`, `victim shortfall: 10`
- Log: `KANIT/H-001/run.log`

## 9. Kontrol listesi

- [x] Başlık zafiyet sınıfı + etki
- [x] Etki nicel
- [x] Kapsam satırına atıf
- [x] Özgünlük taraması (sentetik)
- [x] Ciddiyet satırına atıf
- [x] PoC tek komutla çalışıyor
- [x] Her iddia kanıt işaretçili
- [x] Aşırı iddia yok
- [ ] İnsan onayı

## 10. İnsan onayı

- **Onaylayan:** —
- **Tarih:** —
- **Not:** Sentetik pilot; gerçek gönderim yok.
