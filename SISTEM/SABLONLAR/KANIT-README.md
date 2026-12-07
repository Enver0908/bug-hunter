# KANIT — Dizin ve Kurallar

> Hangi kararı değiştirir: Bu bulgu gerçekten çalışıyor mu, yeniden üretilebilir mi?

## Dizin düzeni

```
KANIT/
└── H-<id>/
    ├── poc.*          # çalışan PoC (test, script, sözleşme)
    ├── run.log        # tam çıktı
    ├── trace.txt      # varsa trace
    └── meta.json      # commit, blok, komut, ortam, hash
```

## meta.json zorunlu alanları

```json
{
  "hypothesis": "H-001",
  "commit": "<repo commit>",
  "chain": "<chain>",
  "fork_block": 0,
  "command": "<tek komut>",
  "tool_versions": { "forge": "...", "solc": "..." },
  "outputs": { "attacker_gain": "0", "victim_loss": "0" },
  "sha256": { "poc": "...", "run_log": "..." },
  "created_at": "<ISO-8601>"
}
```

## Kurallar

1. PoC, temiz checkout'ta tek komutla çalışmalı.
2. Fork bloğu ve commit sabit olmalı; "latest" yasak.
3. Çıktı, etkiyi sayıyla göstermeli.
4. Log ve hash kaydedilmeli.
5. KANIT/ hiçbir zaman silinmez; yanlış PoC bile "superseded" olarak kalır.
6. Mainnet/public testnet çalıştırması yasak; yalnızca fork/sandbox.
