import 'package:flutter_test/flutter_test.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/data/makanan_hari_ini.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/providers/tema_provider.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/services/peta_service.dart';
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

  group('bagikan', () {
    test('teks bagikan memuat data asli tiap hidangan', () {
      for (final makanan in daftarMakanan) {
        final teks = BagikanService.teks(makanan);
        expect(teks, contains(makanan.nama));
        expect(teks, contains(makanan.deskripsi));
        expect(teks, contains(makanan.kisaranHarga));
        expect(teks, contains(makanan.rekomendasiTempat));
        expect(teks, contains('google.com/maps'));
      }
    });

    test('tautan peta mengarah ke pencarian Maps', () {
      final makanan = daftarMakanan.first;
      final uri = PetaService.tautanPeta(makanan);
      expect(uri.host, 'www.google.com');
      expect(uri.path, '/maps/search/');
      expect(uri.queryParameters['api'], '1');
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
    late TemaProvider tema;

    Future<void> siapkan() async {
      SharedPreferences.setMockInitialValues({
        'favorit_nama_makanan': <String>[],
      });
      final storage = StorageService();
      await storage.init();
      favorit = FavoritProvider(storage);
      profil = ProfilProvider(storage);
      tema = TemaProvider(storage);
      await favorit.muat();
      await profil.muat();
      await tema.muat();
    }

    Widget bungkus() {
      return MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: favorit),
          ChangeNotifierProvider.value(value: profil),
          ChangeNotifierProvider.value(value: tema),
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
      // Form "Data diri" letaknya di bawah statistik & pemilih tema, jadi
      // pada layar pendek ia berada di luar lipatan.
      await tester.scrollUntilVisible(
        find.text('Data diri'),
        300,
        scrollable: find
            .descendant(
              of: find.byKey(const Key('daftar-profil')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('Data diri'), findsOneWidget);

      await tester.tap(find.text('Cari'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Cari Kuliner'), findsWidgets);
    });

    testWidgets('favorit tersinkron dari detail ke layar favorit', (
      tester,
    ) async {
      await siapkan();
      await tester.pumpWidget(bungkus());

      await favorit.tambahFavorit('Pempek');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Favorit'));
      await tester.pumpAndSettle();
      expect(find.text('Pempek'), findsOneWidget);
    });

    testWidgets('pemilih tema di Profil mengubah mode aplikasi', (
      tester,
    ) async {
      await siapkan();
      await tester.pumpWidget(bungkus());

      await tester.tap(find.text('Profil'));
      await tester.pump(const Duration(milliseconds: 400));

      // Bawaan: ikut pengaturan HP.
      expect(tema.mode, ThemeMode.system);

      // Pemilih tema ada di bawah daftar, jadi perlu digulir dulu. Tiap
      // TextField juga punya Scrollable sendiri, karena itu ambil yang
      // pertama (milik ListView).
      await tester.scrollUntilVisible(
        find.text('Gelap'),
        300,
        scrollable: find
            .descendant(
              of: find.byKey(const Key('daftar-profil')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pump(const Duration(milliseconds: 200));

      await tester.tap(find.text('Gelap'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tema.mode, ThemeMode.dark);

      await tester.tap(find.text('Terang'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tema.mode, ThemeMode.light);

      await tester.tap(find.text('Sistem'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tema.mode, ThemeMode.system);
    });

    testWidgets('pemilih tema tidak meluber di layar sempit', (tester) async {
      await siapkan();

      // Ukuran ponsel kecil (320dp) sekaligus teks sistem diperbesar 130%.
      tester.view.physicalSize = const Size(320, 800) * 3;
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(bungkus());
      await tester.tap(find.text('Profil'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.scrollUntilVisible(
        find.text('Gelap'),
        300,
        scrollable: find
            .descendant(
              of: find.byKey(const Key('daftar-profil')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pump(const Duration(milliseconds: 200));

      // Dulu ubin statistik dan tombol tema meluber beberapa piksel di sini.
      expect(tester.takeException(), isNull);
      expect(find.text('Sistem'), findsOneWidget);
      expect(find.text('Terang'), findsOneWidget);
      expect(find.text('Gelap'), findsOneWidget);
    });

    testWidgets('pilihan tema bertahan setelah aplikasi dibuka ulang', (
      tester,
    ) async {
      await siapkan();
      await tema.ubah(ThemeMode.dark);

      // Provider baru membaca dari penyimpanan yang sama, seperti saat
      // aplikasi dijalankan ulang.
      final storageBaru = StorageService();
      await storageBaru.init();
      final temaBaru = TemaProvider(storageBaru);
      await temaBaru.muat();
      expect(temaBaru.mode, ThemeMode.dark);
    });
  });
}
