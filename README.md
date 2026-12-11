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

## Tampilan

Bahasa visualnya diambil dari songket Palembang, bukan dari tema template.

- **Palet**: marun kain tenun (`#7E2A27`) sebagai aksen utama, navy sebagai
  pendukung, emas benang songket untuk ornamen dan rating, latar ivory hangat
  (`#FBF7F1`) alih-alih putih polos. Mode gelap memakai cokelat hampir hitam.
- **Tipografi**: dua keluarga huruf, Lora (serif) untuk judul dan angka besar,
  Poppins untuk teks badan. Keduanya dibundel di `assets/fonts/`, jadi tampilan
  tetap benar saat demo tanpa internet.
- **Ornamen**: garis berbelah ketupat, bingkai ganda beraksen emas di sudut
  (`KartuSongket`), lencana kapital, dan judul seksi bergaya editorial.

Aturan warna, radius, jarak, dan durasi ada di satu tempat:
`lib/theme/app_theme.dart`. Semua warna permukaan diambil dari `ColorScheme`,
sehingga otomatis ikut mode terang dan gelap.

## Struktur

```
lib/
  data/       daftar hidangan dan data asal-usul
  models/     Makanan, AsalUsul, profil bawaan
  providers/  favorit, profil, tema
  screens/    utama, cari, favorit, profil, detail
  services/   penyimpanan, peta, bagikan
  theme/      palet, tipografi, radius/jarak, aturan permukaan kartu
  widgets/    kartu, baris daftar, ornamen, rating, kondisi kosong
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
