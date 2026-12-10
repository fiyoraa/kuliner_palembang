import 'package:flutter/foundation.dart';
import 'package:kuliner_palembang/services/storage_service.dart';

class ProfilProvider extends ChangeNotifier {
  ProfilProvider(this._storage);

  final StorageService _storage;

  String nama = 'Mahasiswa ACKM';
  String email = 'ackm@email.com';
  String telepon = '08123456789';

  Future<void> muat() async {
    nama = _storage.bacaNama();
    email = _storage.bacaEmail();
    telepon = _storage.bacaTelepon();
    notifyListeners();
  }

  Future<void> simpan({
    required String nama,
    required String email,
    required String telepon,
  }) async {
    this.nama = nama;
    this.email = email;
    this.telepon = telepon;
    await _storage.tulisProfil(
      nama: nama,
      email: email,
      telepon: telepon,
    );
    notifyListeners();
  }
}
