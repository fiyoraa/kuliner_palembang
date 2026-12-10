import 'package:kuliner_palembang/models/asal_usul.dart';

/// Model satu item kuliner khas Palembang (8 field sesuai aturan proyek).
class Makanan {
  final String nama;

  /// Path gambar di folder assets, contoh: assets/images/pempek.jpg
  final String gambar;

  /// Skala 1.0–5.0 dari survei kelompok; 0.0 = belum diisi.
  final double rating;
  final String deskripsi;

  /// Contoh: Makanan utama, Camilan, Kue
  final String kategori;
  final String bahanUtama;
  final String kisaranHarga;
  final String rekomendasiTempat;

  /// Jejak sejarah dan akar budaya; lihat [AsalUsul].
  final AsalUsul asalUsul;

  /// Nama varian atau jenis hidangan ini, mis. kapal selam dan lenjer pada
  /// pempek. Kosong bila hidangan tidak punya varian yang lazim dikenal.
  final List<String> varian;

  const Makanan({
    required this.nama,
    required this.gambar,
    required this.rating,
    required this.deskripsi,
    required this.kategori,
    required this.bahanUtama,
    required this.kisaranHarga,
    required this.rekomendasiTempat,
    required this.asalUsul,
    this.varian = const [],
  });

  /// Harga dalam bentuk pendek untuk label kartu, mis. "Rp16.000–Rp22.000".
  ///
  /// [kisaranHarga] ditulis untuk dibaca di halaman detail, jadi terlalu
  /// panjang untuk kartu. Getter ini hanya mengambil angka Rp-nya; teks
  /// aslinya tetap dipakai apa adanya di layar detail.
  String get hargaRingkas {
    final cocok = RegExp(r'Rp\s?[\d.]+').allMatches(kisaranHarga).toList();
    if (cocok.isEmpty) return kisaranHarga;
    if (cocok.length == 1) return cocok.first.group(0)!;
    return '${cocok.first.group(0)}–${cocok.last.group(0)}';
  }
}
