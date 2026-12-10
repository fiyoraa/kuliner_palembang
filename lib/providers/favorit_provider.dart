import 'package:flutter/foundation.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/services/storage_service.dart';

/// State daftar favorit — disimpan sebagai nama makanan.
class FavoritProvider extends ChangeNotifier {
  FavoritProvider(this._storage);

  final StorageService _storage;
  final Set<String> _namaFavorit = {};

  Future<void> muat() async {
    _namaFavorit
      ..clear()
      ..addAll(_storage.bacaFavorit());
    notifyListeners();
  }

  bool apakahFavorit(String nama) => _namaFavorit.contains(nama);

  List<Makanan> get daftarFavorit {
    return daftarMakanan.where((m) => _namaFavorit.contains(m.nama)).toList();
  }

  Future<void> tambahFavorit(String nama) async {
    if (_namaFavorit.add(nama)) {
      await _simpan();
    }
  }

  Future<void> hapusFavorit(String nama) async {
    if (_namaFavorit.remove(nama)) {
      await _simpan();
    }
  }

  Future<void> toggleFavorit(String nama) async {
    if (_namaFavorit.contains(nama)) {
      await hapusFavorit(nama);
    } else {
      await tambahFavorit(nama);
    }
  }

  Future<void> _simpan() async {
    await _storage.tulisFavorit(_namaFavorit.toList());
    notifyListeners();
  }
}
