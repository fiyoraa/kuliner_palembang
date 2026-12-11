import 'package:material_ui/material_ui.dart';

/// Warna merek yang tetap dipakai di seluruh aplikasi.
///
/// Paletnya diambil dari songket Palembang: marun tua kain tenun, emas benang
/// songket, dan ivory hangat sebagai latar. Merah hanya untuk aksen utama,
/// navy untuk pendukung, emas untuk ornamen dan rating.
class AppColors {
  AppColors._();

  /// Marun songket, aksen utama (tombol, hati favorit, chip aktif).
  static const marun = Color(0xFF7E2A27);

  /// Marun paling tua, ujung gradien monogram dan avatar.
  static const marunGelap = Color(0xFF4E1513);

  /// Navy, identitas pendukung di logo dan elemen informasi.
  static const navy = Color(0xFF24384F);

  /// Tinta hangat untuk teks utama: bukan hitam pekat, sedikit kecokelatan.
  static const tinta = Color(0xFF241B17);

  /// Emas benang songket, dipakai di atas latar gelap/gambar.
  static const emasTerang = Color(0xFFE6C381);

  /// Emas tua, untuk teks dan garis di atas latar terang (kontras memadai).
  static const emasTua = Color(0xFF8A6A28);

  /// Ivory hangat, latar layar. Bukan putih polos agar foto makanan tidak
  /// terasa "menempel" di kertas digital.
  static const ivory = Color(0xFFFBF7F1);
}

/// Permukaan kartu: aturan kapan memakai warna latar yang mana.
///
/// Aplikasi ini sengaja memakai satu bahasa visual, bukan empat gaya kartu
/// yang bercampur. Aturannya sederhana:
///
/// * **Jelajah**, kartu bergambar penuh. Dipakai untuk menjelajah isi
///   katalog: grid beranda dan sorotan "Makanan Hari Ini". Di sini foto yang
///   bicara, UI hanya memberi bingkai.
/// * **Baca** ([baca]), latar tonal `surfaceContainerLow` bergaris tipis.
///   Dipakai untuk semua blok yang isinya harus dibaca: seksi di layar
///   detail, kartu statistik, dan kartu pengaturan di profil.
/// * **Pilih** ([pilih]), latar `surfaceContainerLowest` dengan garis tipis.
///   Dipakai untuk baris yang bisa diketuk menuju layar lain: hasil
///   pencarian dan daftar favorit. Garis tepi menandakan "ini satu objek
///   yang bisa dibuka", bukan sekadar wadah.
///
/// Semua warna diambil dari [ColorScheme], jadi otomatis ikut mode terang
/// dan gelap tanpa nilai warna terpisah.
class Permukaan {
  Permukaan._();

  /// Latar blok yang isinya dibaca.
  static Color baca(ColorScheme s) => s.surfaceContainerLow;

  /// Latar baris yang bisa diketuk menuju layar lain.
  static Color pilih(ColorScheme s) => s.surfaceContainerLowest;

  /// Garis tepi tipis untuk semua blok.
  static BorderSide tepi(ColorScheme s) => BorderSide(
    color: s.outlineVariant.withValues(alpha: 0.75),
    width: 0.8,
  );
}

/// Ukuran sudut yang dipakai konsisten di seluruh aplikasi.
class AppRadius {
  AppRadius._();

  static const sedang = 14.0;
  static const kartu = 22.0;
  static const panel = 32.0;

  static final sedangBulat = BorderRadius.circular(sedang);
  static final kartuBulat = BorderRadius.circular(kartu);
  static final panelBulat = BorderRadius.circular(panel);
}

/// Jarak antarunsur. Kelipatan 8 dengan satu setengah-langkah, supaya ritme
/// halaman terasa disusun, bukan ditumpuk.
class AppJarak {
  AppJarak._();

  static const sedang = 16.0;
  static const besar = 24.0;
  static const blok = 32.0;
}

/// Durasi animasi yang dipakai bersama.
class AppGerak {
  AppGerak._();

  static const cepat = Duration(milliseconds: 160);
  static const sedang = Duration(milliseconds: 240);
}

class AppTheme {
  AppTheme._();

  /// Gaya "eyebrow": label kecil huruf kapital ber-tracking lebar, di atas
  /// judul atau sebagai penanda seksi. Ini yang memberi rasa editorial.
  static TextStyle? eyebrow(BuildContext context, {Color? warna}) {
    final skema = Theme.of(context).colorScheme;
    return Theme.of(context).textTheme.labelSmall?.copyWith(
      fontSize: 10.5,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.7,
      height: 1.2,
      color: warna ?? skema.tertiary,
    );
  }

  /// Gaya serif (Lora) untuk judul dan angka besar.
  static TextStyle? serif(
    TextStyle? dasar, {
    double? ukuran,
    FontWeight? berat,
    double? tinggi,
    double? spasi,
    Color? warna,
  }) {
    return dasar?.copyWith(
      fontFamily: 'Lora',
      fontSize: ukuran,
      fontWeight: berat,
      height: tinggi,
      letterSpacing: spasi,
      color: warna,
    );
  }

  static TextTheme _tipografi(TextTheme dasar, ColorScheme skema) {
    // Dua keluarga huruf: Lora (serif) untuk judul dan angka besar, Poppins
    // untuk teks badan dan label. Keduanya dipasang dari assets/fonts
    // sehingga tampilan benar saat demo tanpa internet.
    final poppins = dasar.apply(
      fontFamily: 'Poppins',
      bodyColor: skema.onSurface,
      displayColor: skema.onSurface,
    );

    return poppins.copyWith(
      displayLarge: serif(
        poppins.displayLarge,
        ukuran: 46,
        berat: FontWeight.w500,
        tinggi: 1.1,
        spasi: -1.2,
      ),
      displayMedium: serif(
        poppins.displayMedium,
        ukuran: 38,
        berat: FontWeight.w500,
        tinggi: 1.12,
        spasi: -1,
      ),
      displaySmall: serif(
        poppins.displaySmall,
        ukuran: 32,
        berat: FontWeight.w500,
        tinggi: 1.15,
        spasi: -0.8,
      ),
      headlineLarge: serif(
        poppins.headlineLarge,
        ukuran: 32,
        berat: FontWeight.w500,
        tinggi: 1.18,
        spasi: -0.6,
      ),
      headlineMedium: serif(
        poppins.headlineMedium,
        ukuran: 27,
        berat: FontWeight.w500,
        tinggi: 1.22,
        spasi: -0.4,
      ),
      headlineSmall: serif(
        poppins.headlineSmall,
        ukuran: 23,
        berat: FontWeight.w500,
        tinggi: 1.28,
        spasi: -0.2,
      ),
      titleLarge: serif(
        poppins.titleLarge,
        ukuran: 20,
        berat: FontWeight.w500,
        tinggi: 1.3,
        spasi: -0.1,
      ),
      titleMedium: poppins.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      titleSmall: poppins.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      bodyLarge: poppins.bodyLarge?.copyWith(fontSize: 15, height: 1.7),
      bodyMedium: poppins.bodyMedium?.copyWith(fontSize: 14, height: 1.65),
      bodySmall: poppins.bodySmall?.copyWith(fontSize: 12.5, height: 1.55),
      labelLarge: poppins.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: poppins.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      ),
      labelSmall: poppins.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
    );
  }

  static ColorScheme _skema(Brightness kecerahan) {
    final terang = kecerahan == Brightness.light;

    // Seed: marun songket. Varian fidelity membuat marun tetap pekat dan
    // tidak pudar menjadi cokelat muda; peran warna lalu ditata ulang di
    // bawah agar permukaan tetap hangat seperti ivory, bukan kelabu.
    return ColorScheme.fromSeed(
      seedColor: AppColors.marun,
      brightness: kecerahan,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ).copyWith(
      primary: terang ? AppColors.marun : const Color(0xFFF0B4AE),
      onPrimary: terang ? Colors.white : const Color(0xFF4C1310),
      primaryContainer: terang
          ? const Color(0xFFF6DDD9)
          : const Color(0xFF6E2421),
      onPrimaryContainer: terang
          ? const Color(0xFF5C1A18)
          : const Color(0xFFFFD6D1),
      // Navy sebagai peran pendukung (ikon informasi, tombol sekunder).
      secondary: terang ? AppColors.navy : const Color(0xFFA9C4DE),
      onSecondary: terang ? Colors.white : const Color(0xFF102437),
      secondaryContainer: terang
          ? const Color(0xFFDDE7F2)
          : const Color(0xFF2A4057),
      onSecondaryContainer: terang
          ? const Color(0xFF16283B)
          : const Color(0xFFD6E4F2),
      // Emas sebagai warna rating, ornamen, dan penanda seksi.
      tertiary: terang ? AppColors.emasTua : AppColors.emasTerang,
      onTertiary: terang ? Colors.white : const Color(0xFF3B2A00),
      tertiaryContainer: terang
          ? const Color(0xFFF6E8C8)
          : const Color(0xFF58431A),
      onTertiaryContainer: terang
          ? const Color(0xFF3A2B06)
          : const Color(0xFFFFE3AF),
      // Latar: ivory hangat (terang) dan cokelat hampir hitam (gelap).
      surface: terang ? AppColors.ivory : const Color(0xFF17110F),
      onSurface: terang ? AppColors.tinta : const Color(0xFFF4E9E1),
      onSurfaceVariant: terang
          ? const Color(0xFF6A5A50)
          : const Color(0xFFD0BDB0),
      surfaceContainerLowest: terang
          ? Colors.white
          : const Color(0xFF110C0B),
      surfaceContainerLow: terang
          ? const Color(0xFFF7F0E7)
          : const Color(0xFF1E1714),
      surfaceContainer: terang
          ? const Color(0xFFF2E9DE)
          : const Color(0xFF241C19),
      surfaceContainerHigh: terang
          ? const Color(0xFFECE2D4)
          : const Color(0xFF2E241F),
      surfaceContainerHighest: terang
          ? const Color(0xFFE6DAC9)
          : const Color(0xFF3A2D27),
      outline: terang ? const Color(0xFF9C887A) : const Color(0xFF9F8B7D),
      outlineVariant: terang
          ? const Color(0xFFE5D9C9)
          : const Color(0xFF4B3C35),
    );
  }

  static ThemeData get light => _tema(_skema(Brightness.light));

  static ThemeData get dark => _tema(_skema(Brightness.dark));

  static ThemeData _tema(ColorScheme skema) {
    final dasar = ThemeData(
      useMaterial3: true,
      colorScheme: skema,
      splashFactory: InkSparkle.splashFactory,
      fontFamily: 'Poppins',
    );
    final teks = _tipografi(dasar.textTheme, skema);
    final tepiKartu = Permukaan.tepi(skema);

    return dasar.copyWith(
      textTheme: teks,
      scaffoldBackgroundColor: skema.surface,
      // AppBar menyatu dengan latar: tanpa bayangan, judul rata kiri, serif.
      appBarTheme: AppBarTheme(
        backgroundColor: skema.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: skema.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTheme.serif(
          teks.titleLarge,
          ukuran: 20,
          berat: FontWeight.w500,
          warna: skema.onSurface,
        ),
        iconTheme: IconThemeData(color: skema.onSurface, size: 22),
      ),
      // Kartu mengandalkan warna permukaan, sudut besar, dan garis tipis.
      // Tanpa bayangan: kedalaman datang dari perbedaan tonal, bukan kabut.
      cardTheme: CardThemeData(
        color: skema.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.kartuBulat,
          side: tepiKartu,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: skema.primary,
          foregroundColor: skema.onPrimary,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          textStyle: teks.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.sedangBulat),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: skema.onSurface,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          textStyle: teks.labelLarge,
          side: BorderSide(color: skema.outlineVariant, width: 1),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.sedangBulat),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: skema.primary,
          textStyle: teks.labelLarge,
          minimumSize: const Size(0, 44),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: skema.primary,
        foregroundColor: skema.onPrimary,
        elevation: 2,
      ),
      // Navigasi bawah: indikator pil tonal, ikon outlined → filled.
      navigationBarTheme: NavigationBarThemeData(
        height: 76,
        backgroundColor: skema.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: skema.primaryContainer,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final aktif = states.contains(WidgetState.selected);
          return teks.labelMedium?.copyWith(
            fontSize: 11.5,
            letterSpacing: 0.2,
            fontWeight: aktif ? FontWeight.w600 : FontWeight.w500,
            color: aktif ? skema.onPrimaryContainer : skema.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final aktif = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 23,
            color: aktif ? skema.onPrimaryContainer : skema.onSurfaceVariant,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        // Nonaktif: latar transparan bergaris tipis. Aktif: marun pekat
        // dengan teks putih, pilihan langsung terlihat.
        backgroundColor: Colors.transparent,
        selectedColor: skema.primary,
        labelStyle: teks.labelMedium!.copyWith(color: skema.onSurfaceVariant),
        secondaryLabelStyle: teks.labelMedium!.copyWith(
          color: skema.onPrimary,
          fontWeight: FontWeight.w600,
        ),
        side: WidgetStateBorderSide.resolveWith((states) {
          return BorderSide(
            color: states.contains(WidgetState.selected)
                ? skema.primary
                : skema.outlineVariant,
            width: 1,
          );
        }),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        showCheckmark: false,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.selected)
                ? skema.primaryContainer
                : Colors.transparent;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.selected)
                ? skema.onPrimaryContainer
                : skema.onSurfaceVariant;
          }),
          side: WidgetStatePropertyAll(BorderSide(color: skema.outlineVariant)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: skema.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        labelStyle: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        prefixIconColor: skema.onSurfaceVariant,
        suffixIconColor: skema.onSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: AppRadius.sedangBulat,
          borderSide: BorderSide(color: skema.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.sedangBulat,
          borderSide: BorderSide(color: skema.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.sedangBulat,
          borderSide: BorderSide(color: skema.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.sedangBulat,
          borderSide: BorderSide(color: skema.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.sedangBulat,
          borderSide: BorderSide(color: skema.error, width: 1.6),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(skema.surfaceContainerLow),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shadowColor: const WidgetStatePropertyAll(Colors.transparent),
        side: WidgetStatePropertyAll(BorderSide(color: skema.outlineVariant)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sedang + 4),
            side: BorderSide(color: skema.outlineVariant),
          ),
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
        textStyle: WidgetStatePropertyAll(teks.bodyMedium),
        hintStyle: WidgetStatePropertyAll(
          teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: skema.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.sedangBulat,
          side: Permukaan.tepi(skema),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: skema.inverseSurface,
        contentTextStyle: teks.bodyMedium?.copyWith(
          color: skema.onInverseSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.sedangBulat),
      ),
      dividerTheme: DividerThemeData(
        color: skema.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: skema.primary,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: skema.primary,
        selectionColor: skema.primaryContainer,
        selectionHandleColor: skema.primary,
      ),
      iconTheme: IconThemeData(color: skema.onSurfaceVariant, size: 22),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
