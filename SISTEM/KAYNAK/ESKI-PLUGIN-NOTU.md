# Eski Plugin Notu — Kullanılmayacak

**Tarih:** 2026-12-06
**Durum:** Arşiv; yeni sistemde kullanılmıyor.

## Kayıt

`C:\Users\Dell\.dsh\profiles\desktop\package.json` içinde şu bağımlılık görünüyor:

```
"@local/immunife-research-stop": "link:C:/Users/Dell/OneDrive/Masaüstü/immunife new/araclar/deepseek-durma-kapisi"
```

İlgili durum dosyası:

`C:\Users\Dell\OneDrive\Masaüstü\immunife new\cache\deepseek-durma-kapisi-durum.json`

Özet:

- Plugin: `@local/immunife-research-stop`
- Sürüm: `3.1.8`
- Durum: `active: false`, `disposed_at: 2026-12-05T22:34:56.745Z`
- `root`: `C:\Users\Dell\OneDrive\Masaüstü\immunife new`
- `workflow`: reviewer/watchdog/decision_checks alanları içeriyordu.
- Bağlantılı klasör (`.../araclar/deepseek-durma-kapisi`) mevcut değil; bağlantı stale.

## Karar

- Eski plugin **kullanılmayacak**; yeni sistem dosya tabanlı ve pluginsiz.
- Profil `package.json` **değiştirilmeyecek** (bu oturumda). Temizlik istenirse ayrı, onaylı bir adımda yapılır.
- Eski `cache` ve `state` dosyaları silinmeyecek; yalnızca bu notla arşivlenir.
