# Nano Syntax Highlighting (Termux)

Repositori ini menyediakan kumpulan file `.nanorc` terbaru dari GNU nano, disesuaikan untuk Termux, plus tambahan bahasa/format populer saat ini.

## Instalasi (Termux)

1. Clone repo:

```sh
git clone https://github.com/rdhoni/nanorc-termux.git ~/.nano/nanorc-termux
```

2. Jalankan installer lokal:

```sh
cd ~/.nano/nanorc-termux
./install.sh
```

Opsi prioritas rendah (aturan sistem tetap diutamakan):

```sh
./install.sh --lite
```

Installer akan menyalin semua file `.nanorc` ke `~/.nano/` dan memastikan `~/.nanorc` meng‑include definisi tersebut.

## Bahasa/Format Populer Tambahan

Selain definisi resmi GNU nano, repositori ini menambahkan file khusus untuk:
- `TypeScript` (`.ts`), `TSX` (`.tsx`), dan `JSX` (`.jsx`)
- `Dockerfile`
- `TOML` (`.toml`)
- `Kotlin` (`.kt`, `.kts`)
- `Swift` (`.swift`)
- `C#` (`.cs`)
- `Dart` (`.dart`)

## Konfigurasi Manual (Opsional)

Jika ingin mengatur manual, pastikan baris ini ada di `~/.nanorc`:

```sh
include "~/.nano/*.nanorc"
```

## Catatan

- Urutan rule di nano berpengaruh; repositori ini menjaga definisi tiap bahasa tetap mandiri.
- File syntax resmi GNU nano tetap dipertahankan sebagai basis stabil.
