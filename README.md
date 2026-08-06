![preview1](https://r2.fivemanage.com/WX5Hv6yMgODTgG2WF6rml/images/backgroundgithub.png)

# Convert QBCore Items → ox_inventory

Script Python untuk mengonversi data item bawaan **QBCore** (`QBCore.Shared.Items`) ke format **ox_inventory**. Cocok saat kamu migrasi server FiveM dari QBCore ke ox_inventory dan tidak ingin menyalin ratusan item satu per satu secara manual.

## Fungsi

Script membaca file `qbcore/items.lua`, mem-parsing setiap entri item, lalu memisahkannya menjadi dua output:

- **Senjata** (`type == 'weapon'`) → ditulis ke `output/weapons.lua` dengan format `Weapons` milik ox_inventory.
- **Item lainnya** → ditulis ke `output/items.lua` dengan format items ox_inventory.

Detail konversi:

| QBCore | ox_inventory | Keterangan |
| --- | --- | --- |
| `label` | `label` | Disalin apa adanya |
| `weight` | `weight` | Disalin apa adanya |
| `unique = true` | `stack = false` | Item unik jadi tidak bisa ditumpuk |
| `shouldClose` | `close` | Menutup inventory saat dipakai |
| `description` | `description` | Disalin apa adanya |
| `ammotype` (senjata) | `ammoname` | Dipetakan lewat tabel `AMMO_MAP` |
| — | `durability` | Senjata ber-amunisi diberi durability default `0.2` |

> Catatan: field yang tidak ada padanannya di ox_inventory (misalnya `image`, `useable`) sengaja diabaikan.

## Struktur Folder

```
convert-data-qbcore-to-ox-inventory-item/
├── convert.py          # Script konversi
├── qbcore/
│   └── items.lua        # INPUT: data item QBCore
├── ox/                  # Contoh referensi format ox_inventory
│   ├── items.lua
│   └── weapons.lua
└── output/              # OUTPUT hasil konversi (dibuat otomatis)
    ├── items.lua
    └── weapons.lua
```

## Persyaratan

- **Python 3.6+** (tidak butuh dependency tambahan, hanya modul standar `os` dan `re`).

Cek versi Python:

```powershell
python --version
```

## Cara Instal

1. Pastikan Python sudah terpasang (lihat [python.org](https://www.python.org/downloads/)).
2. Download atau clone repository ini.
3. Tidak ada instalasi paket tambahan yang diperlukan.

## Cara Penggunaan

1. Salin file `qbcore/shared/items.lua` dari server QBCore-mu ke dalam folder `qbcore/items.lua` pada project ini (timpa file yang ada).
2. Jalankan script dari root folder project:

   ```powershell
   python convert.py
   ```

3. Setelah selesai, script menampilkan ringkasan, contoh:

   ```
   Weapons converted: 87
   Items converted:   214
   ```

4. Ambil hasilnya di folder `output/`:
   - `output/items.lua` → salin isinya ke `ox_inventory/data/items.lua`.
   - `output/weapons.lua` → salin isinya ke `ox_inventory/data/weapons.lua`.

## Tips

- Selalu **backup** file `items.lua` dan `weapons.lua` milik ox_inventory sebelum menimpa.
- Periksa kembali hasil konversi, terutama pemetaan amunisi. Jika ada `ammotype` khusus yang belum ada di tabel `AMMO_MAP` pada [convert.py](convert.py), tambahkan sendiri agar amunisi terpetakan dengan benar.
- Nilai `durability` default untuk senjata bisa diubah lewat konstanta `DEFAULT_DURABILITY` di [convert.py](convert.py).
