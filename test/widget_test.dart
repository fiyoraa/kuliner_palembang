import 'package:flutter_test/flutter_test.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/data/makanan_hari_ini.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/services/storage_service.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('data', () {
    test('minimal 15 item dengan path gambar unik', () {
      expect(daftarMakanan.length, greaterThanOrEqualTo(15));
      final gambar = daftarMakanan.map((m) => m.gambar).toSet();
      expect(gambar.length, daftarMakanan.length);
    });

    test('setiap item mengisi seluruh field', () {
      for (final m in daftarMakanan) {
        expect(m.nama.trim(), isNotEmpty);
        expect(m.deskripsi.trim(), isNotEmpty);
        expect(m.kategori.trim(), isNotEmpty);
        expect(m.bahanUtama.trim(), isNotEmpty);
        expect(m.kisaranHarga.trim(), isNotEmpty);
        expect(m.rekomendasiTempat.trim(), isNotEmpty);
      }
    });

    test('makanan hari ini stabil sepanjang hari', () {
      final pagi = makananHariIni(DateTime(2026, 12, 10, 7));
      final malam = makananHariIni(DateTime(2026, 12, 10, 21));
      expect(pagi.nama, malam.nama);
    });
  });

  group('tema', () {
    test('mode terang & gelap konsisten Material 3', () {
      expect(AppTheme.light.useMaterial3, isTrue);
      expect(AppTheme.dark.useMaterial3, isTrue);
      expect(AppTheme.light.colorScheme.brightness, Brightness.light);
      expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    });
  });

  group('aplikasi', () {
    late FavoritProvider favorit;
    late ProfilProvider profil;

    Future<void> siapkan() async {
      SharedPreferences.setMockInitialValues({'favorit_nama_makanan': <String>[]});
      final storage = StorageService();
      await storage.init();
      favorit = FavoritProvider(storage);
      profil = ProfilProvider(storage);
      await favorit.muat();
      await profil.muat();
    }

    Widget bungkus() {
      return MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: favorit),
          ChangeNotifierProvider.value(value: profil),
        ],
        child: MaterialApp(theme: AppTheme.light, home: const MainScreen()),
      );
    }

    testWidgets('navigasi bawah membuka tiap tab', (tester) async {
      await siapkan();
      await tester.pumpWidget(bungkus());

      expect(find.text('Mau cari kuliner apa?'), findsOneWidget);

      await tester.tap(find.text('Favorit'));
      // Tanpa bundle aset, gambar memuat lewat indikator progres yang
      // berputar terus, sehingga pumpAndSettle tidak pernah selesai.
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Favoritmu masih kosong'), findsOneWidget);

      await tester.tap(find.text('Profil'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Data diri'), findsOneWidget);

      await tester.tap(find.text('Cari'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Cari Kuliner'), findsWidgets);
    });

    testWidgets('favorit tersinkron dari detail ke layar favorit',
        (tester) async {
      await siapkan();
      await tester.pumpWidget(bungkus());

      await favorit.tambahFavorit('Pempek');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Favorit'));
      await tester.pumpAndSettle();
      expect(find.text('Pempek'), findsOneWidget);
    });
  });
}
