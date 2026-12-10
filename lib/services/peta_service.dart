import 'package:kuliner_palembang/models/makanan.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka Google Maps untuk mencari [Makanan.rekomendasiTempat].
///
/// Memakai URI pencarian Google Maps (bukan alamat koordinat), karena data
/// kelompok berupa nama tempat, bukan titik peta.
class PetaService {
  PetaService._();

  /// Tautan pencarian Maps untuk satu hidangan.
  static Uri tautanPeta(Makanan makanan) {
    final kataKunci = Uri.encodeComponent(
      '${makanan.rekomendasiTempat} Palembang',
    );
    return Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$kataKunci',
    );
  }

  /// Mengembalikan `true` bila aplikasi peta berhasil dibuka.
  static Future<bool> bukaDiMaps(Makanan makanan) async {
    final uri = tautanPeta(makanan);

    if (await canLaunchUrl(uri)) {
      return launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return false;
  }
}

/// Membagikan satu hidangan lewat lembar bagikan sistem.
///
/// Di Android dan iOS ini membuka daftar aplikasi, jadi pengguna bisa memilih
/// WhatsApp, Telegram, atau aplikasi lain yang memang terpasang. Di web
/// (Chrome) lembar bagikan bawaan browser dipakai bila tersedia.
class BagikanService {
  BagikanService._();

  /// Teks yang dibagikan: cukup untuk dibaca langsung di WhatsApp tanpa
  /// harus membuka tautan, dan tetap menyertakan alamat tempatnya.
  static String teks(Makanan makanan) {
    return '${makanan.nama}, kuliner khas Palembang.\n\n'
        '${makanan.deskripsi}\n\n'
        'Kisaran harga: ${makanan.kisaranHarga}\n'
        'Tempat: ${makanan.rekomendasiTempat}\n'
        'Peta: ${PetaService.tautanPeta(makanan)}';
  }

  /// `true` bila lembar bagikan berhasil dibuka.
  static Future<bool> bagikan(Makanan makanan) async {
    final hasil = await SharePlus.instance.share(
      ShareParams(
        text: teks(makanan),
        subject: makanan.nama,
        title: makanan.nama,
      ),
    );
    return hasil.status != ShareResultStatus.unavailable;
  }
}
