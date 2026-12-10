/// Akar budaya dan jejak sejarah satu hidangan.
///
/// Semua isi di sini diambil dari sumber yang disebutkan di [sumber], bukan
/// karangan. Kalau sumber-sumber yang ada saling bertentangan, perbedaan itu
/// ditulis apa adanya di [catatanPerdebatan] alih-alih memilih satu versi.
class AsalUsul {
  const AsalUsul({
    required this.akarBudaya,
    required this.narasi,
    required this.sumber,
    this.catatanPerdebatan,
  });

  /// Akar budaya paling dekat: Melayu, Tionghoa, Arab, India, Belanda, atau
  /// gabungan. Ditulis sebagai label pendek untuk chip di antarmuka.
  final String akarBudaya;

  /// Dua sampai empat kalimat: dari mana hidangan ini datang dan apa yang
  /// membuatnya khas. Ditulis untuk dibaca, bukan untuk dipamerkan.
  final String narasi;

  /// Rujukan yang bisa dicek pembaca sendiri.
  final List<Sumber> sumber;

  /// Diisi hanya bila sumber resmi dan sumber populer berbeda pendapat.
  final String? catatanPerdebatan;
}

/// Satu rujukan: judul singkat dan penerbitnya.
class Sumber {
  const Sumber({required this.judul, required this.penerbit});

  /// Judul yang cukup dikenali, bukan judul lengkap berita.
  final String judul;

  /// Penerbit atau lembaga; dipakai sebagai penanda kredibilitas.
  final String penerbit;
}
