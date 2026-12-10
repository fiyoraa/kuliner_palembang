import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/models/makanan.dart';

/// Memilih satu hidangan untuk ditampilkan hari ini.
///
/// Pilihannya hanya bergantung pada tanggal (bukan jam), sehingga hidangan
/// yang sama bertahan sepanjang hari dan berganti esok harinya.
Makanan makananHariIni([DateTime? sekarang]) {
  final acuan = sekarang ?? DateTime.now();
  final hari = DateTime(acuan.year, acuan.month, acuan.day);
  // Selisih hari sejak tanggal tetap; modulo menjaga hasil selalu valid.
  final indeks =
      hari.difference(DateTime(2026, 1, 1)).inDays.abs() % daftarMakanan.length;
  return daftarMakanan[indeks];
}
