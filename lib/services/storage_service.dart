import 'package:kuliner_palembang/models/profil_bawaan.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan favorit & profil ke memori perangkat (shared_preferences).
class StorageService {
  static const _kunciFavorit = 'favorit_nama_makanan';
  static const _kunciNama = 'profil_nama';
  static const _kunciEmail = 'profil_email';
  static const _kunciTelepon = 'profil_telepon';
  static const _kunciModeTema = 'tema_mode';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    final p = _prefs;
    if (p == null) {
      throw StateError('StorageService belum di-init');
    }
    return p;
  }

  List<String> bacaFavorit() {
    return prefs.getStringList(_kunciFavorit) ?? [];
  }

  Future<void> tulisFavorit(List<String> namaMakanan) async {
    await prefs.setStringList(_kunciFavorit, namaMakanan);
  }

  String bacaNama() => prefs.getString(_kunciNama) ?? ProfilBawaan.nama;
  String bacaEmail() => prefs.getString(_kunciEmail) ?? ProfilBawaan.email;
  String bacaTelepon() =>
      prefs.getString(_kunciTelepon) ?? ProfilBawaan.telepon;

  Future<void> tulisProfil({
    required String nama,
    required String email,
    required String telepon,
  }) async {
    await prefs.setString(_kunciNama, nama);
    await prefs.setString(_kunciEmail, email);
    await prefs.setString(_kunciTelepon, telepon);
  }

  /// Mengembalikan `null` bila pengguna belum pernah memilih mode tema.
  ///
  /// Nilainya teks (`system`/`light`/`dark`) agar lapisan penyimpanan tidak
  /// bergantung pada tipe UI.
  String? bacaModeTema() => prefs.getString(_kunciModeTema);

  Future<void> tulisModeTema(String mode) async {
    await prefs.setString(_kunciModeTema, mode);
  }
}
