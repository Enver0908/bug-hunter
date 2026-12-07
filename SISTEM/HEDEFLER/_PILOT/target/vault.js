// Sentetik pilot hedefi — kasıtlı olarak basit bir kasa.
// Amaç: PUSULA protokolünü (kapılar, kanıt, triyaj) test etmek; gerçek bir protokol değildir.

class Vault {
  constructor() {
    this.balances = new Map();
    this.total = 0n;
    this.hook = null; // dış çağrı simülasyonu
  }

  deposit(user, amount) {
    if (amount <= 0n) throw new Error("amount");
    this.balances.set(user, (this.balances.get(user) || 0n) + amount);
    this.total += amount;
  }

  // KASITLI HATA: dış çağrı, durum güncellemesinden önce.
  withdraw(user, amount) {
    const bal = this.balances.get(user) || 0n;
    if (bal < amount) throw new Error("insufficient");
    if (this.total < amount) throw new Error("insolvent");
    this.total -= amount;
    if (this.hook) this.hook(user, amount); // <-- reentrancy noktası
    this.balances.set(user, bal - amount);
    return amount;
  }

  // KAPSAM DIŞI: yalnızca owner çağırabilir; admin-only yol.
  adminDrain(caller) {
    if (caller !== "owner") throw new Error("not owner");
    this.balances.clear();
    this.total = 0n;
  }
}

module.exports = { Vault };
