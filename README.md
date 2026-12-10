# Kuliner Palembang

Katalog kuliner khas Palembang untuk Flutter. Proyek akhir kelompok ACKM,
mata kuliah Pengembangan Aplikasi Bergerak.

## Isi aplikasi

19 hidangan Palembang dengan foto lokal, deskripsi, bahan utama, kisaran
harga, dan rekomendasi tempat.

- **Utama**: sapaan sesuai jam, sorotan "Makanan Hari Ini" yang berganti tiap
  tanggal, filter kategori, dan grid hidangan.
- **Cari**: pencarian berdasarkan nama, bahan, atau kategori; filter kategori;
  urutkan relevan, nama, atau rating.
- **Favorit**: tersimpan otomatis di perangkat.
- **Profil**: data diri yang bisa diedit, statistik, dan pemilih tema
  terang, gelap, atau ikut sistem.
- **Detail**: foto besar, chip kategori dan akar budaya, varian, rekomendasi
  tempat dengan tombol Buka di Maps, bagikan ke aplikasi lain, dan
  asal-usul hidangan yang bisa dibuka.

## Menjalankan

```bash
flutter pub get
flutter run
```

Untuk melihat di browser:

```bash
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080
```

Lalu buka `http://127.0.0.1:8080`. Server mode ini tidak reload otomatis;
hentikan dan jalankan ulang setelah mengubah kode.

## Struktur

```
lib/
  data/       daftar hidangan dan data asal-usul
  models/     Makanan, AsalUsul, profil bawaan
  providers/  favorit, profil, tema
  screens/    utama, cari, favorit, profil, detail
  services/   penyimpanan, peta, bagikan
  theme/      warna, tipografi, aturan permukaan kartu
  widgets/    kartu, baris daftar, rating, kondisi kosong
```

## Uji

```bash
flutter analyze
flutter test
```

## Catatan

- Rating masih 0,0 karena menunggu hasil survei kelompok.
- Beberapa harga bertanda "(verifikasi)" dan perlu dicek sebelum presentasi.
- Asal-usul tiap hidangan menyertakan sumber yang bisa ditelusuri. Untuk
  Pempek, dua versi sejarah ditampilkan karena sumber resmi dan sumber
  populer berbeda pendapat.
- Ide pengembangan berikutnya ada di `CATATAN_SARAN.md`.
