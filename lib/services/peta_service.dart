import 'package:kuliner_palembang/models/makanan.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka Google Maps untuk mencari [Makanan.rekomendasiTempat].
///
/// Memakai URI pencarian Google Maps (bukan alamat koordinat), karena data
/// kelompok berupa nama tempat, bukan titik peta.
class PetaService {
  PetaService._();

  /// Mengembalikan `true` bila aplikasi peta berhasil dibuka.
  static Future<bool> bukaDiMaps(Makanan makanan) async {
    final kataKunci = Uri.encodeComponent(
      '${makanan.rekomendasiTempat} Palembang',
    );
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$kataKunci',
    );

    if (await canLaunchUrl(uri)) {
      return launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return false;
  }
}
