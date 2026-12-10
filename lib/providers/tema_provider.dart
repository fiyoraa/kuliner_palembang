import 'package:kuliner_palembang/services/storage_service.dart';
import 'package:material_ui/material_ui.dart';

/// Pilihan tampilan terang/gelap yang dikendalikan pengguna.
///
/// Awalnya [ThemeMode.system] supaya aplikasi ikut pengaturan HP; setelah
/// pengguna memilih sendiri, pilihannya disimpan dan dipakai terus.
class TemaProvider extends ChangeNotifier {
  TemaProvider(this._storage);

  final StorageService _storage;

  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  Future<void> muat() async {
    final tersimpan = _storage.bacaModeTema();
    _mode = ThemeMode.values.firstWhere(
      (m) => m.name == tersimpan,
      orElse: () => ThemeMode.system,
    );
    notifyListeners();
  }

  Future<void> ubah(ThemeMode mode) async {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
    await _storage.tulisModeTema(mode.name);
  }
}
