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

  const Makanan({
    required this.nama,
    required this.gambar,
    required this.rating,
    required this.deskripsi,
    required this.kategori,
    required this.bahanUtama,
    required this.kisaranHarga,
    required this.rekomendasiTempat,
  });
}
