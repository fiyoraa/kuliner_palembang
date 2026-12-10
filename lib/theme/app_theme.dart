import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Warna merek yang tetap dipakai di seluruh aplikasi.
///
/// Skema Material 3 di bawah diturunkan dari [merahTua] sebagai *seed*, lalu
/// peran warnanya ditata ulang: merah hanya untuk aksen (tombol, hati, item
/// aktif), navy untuk teks & elemen pendukung, emas untuk rating.
class AppColors {
  AppColors._();

  /// Merah bata, aksen utama (tombol, hati favorit, chip aktif).
  static const merahTua = Color(0xFFA94442);

  /// Navy, identitas merek di logo dan elemen pendukung.
  static const navy = Color(0xFF1E3A5F);

  /// Tinta navy gelap untuk teks utama: navy tapi lebih terbaca di atas putih.
  static const tinta = Color(0xFF1B2733);

  /// Emas terang, bintang rating di atas latar gelap/gambar.
  static const kuning = Color(0xFFE8B923);

  /// Emas tua, bintang rating di atas latar terang (kontras memadai).
  static const kuningTua = Color(0xFF9A7100);

  /// Putih hangat tipis, latar layar, bukan putih polos.
  static const putihHangat = Color(0xFFFFFBF9);
}

/// Permukaan kartu: aturan kapan memakai warna latar yang mana.
///
/// Aplikasi ini sengaja memakai satu bahasa visual, bukan empat gaya kartu
/// yang bercampur. Aturannya sederhana:
///
/// * **Jelajah**, kartu bergambar penuh. Dipakai untuk menjelajah isi
///   katalog: grid beranda dan sorotan "Makanan Hari Ini". Di sini foto yang
///   bicara, UI hanya memberi bingkai.
/// * **Baca** ([baca]), latar tonal `surfaceContainerLow` tanpa bayangan.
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
}

/// Ukuran sudut yang dipakai konsisten di seluruh aplikasi.
class AppRadius {
  AppRadius._();

  static const kecil = 8.0;
  static const sedang = 12.0;
  static const kartu = 20.0;
  static const panel = 28.0;

  static final kecilBulat = BorderRadius.circular(kecil);
  static final sedangBulat = BorderRadius.circular(sedang);
  static final kartuBulat = BorderRadius.circular(kartu);
  static final panelBulat = BorderRadius.circular(panel);
}

class AppTheme {
  AppTheme._();

  static TextTheme _tipografi(TextTheme dasar, ColorScheme skema) {
    // Poppins versi lokal (assets/fonts) dipakai sebagai fallback, sehingga
    // aplikasi tetap tampil benar saat demo tanpa internet.
    final teks = GoogleFonts.poppinsTextTheme(dasar)
        .apply(bodyColor: skema.onSurface, displayColor: skema.onSurface);

    return teks.copyWith(
      headlineLarge: teks.headlineLarge?.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.6,
        height: 1.2,
      ),
      headlineMedium: teks.headlineMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.4,
        height: 1.25,
      ),
      headlineSmall: teks.headlineSmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        height: 1.3,
      ),
      titleLarge: teks.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      titleMedium: teks.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      titleSmall: teks.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      bodyLarge: teks.bodyLarge?.copyWith(fontSize: 15, height: 1.65),
      bodyMedium: teks.bodyMedium?.copyWith(fontSize: 14, height: 1.65),
      bodySmall: teks.bodySmall?.copyWith(fontSize: 12.5, height: 1.55),
      labelLarge: teks.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: teks.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      ),
      labelSmall: teks.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
    );
  }

  static ColorScheme _skema(Brightness kecerahan) {
    final terang = kecerahan == Brightness.light;

    // Seed: merah bata. Varian fidelity membuat merah tetap pekat, // tidak pudar menjadi cokelat muda.
    return ColorScheme.fromSeed(
      seedColor: AppColors.merahTua,
      brightness: kecerahan,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ).copyWith(
      // Aksen utama: merah bata yang dipakai apa adanya (kontras 5,9:1
      // terhadap putih, lolos AA untuk tombol & teks).
      primary: terang ? AppColors.merahTua : const Color(0xFFFFB3AF),
      onPrimary: terang ? Colors.white : const Color(0xFF571D1D),
      primaryContainer: terang
          ? const Color(0xFFFFDAD6)
          : const Color(0xFF7F2A24),
      onPrimaryContainer: terang
          ? const Color(0xFF6B1A16)
          : const Color(0xFFFFDAD6), // Navy sebagai peran pendukung (ikon, penanda lokasi, tombol sekunder).
      secondary: terang ? AppColors.navy : const Color(0xFFA6C8FF),
      onSecondary: terang ? Colors.white : const Color(0xFF0D2A4A),
      secondaryContainer: terang
          ? const Color(0xFFDCE7F5)
          : const Color(0xFF2A4363),
      onSecondaryContainer: terang
          ? const Color(0xFF10263D)
          : const Color(
              0xFFDCE7F5,
            ), // Emas sebagai warna rating & penanda kecil.
      tertiary: terang ? AppColors.kuningTua : const Color(0xFFE9C46A),
      onTertiary: terang ? Colors.white : const Color(0xFF2A1C00),
      tertiaryContainer: terang
          ? const Color(0xFFFFE8B0)
          : const Color(0xFF5C4300),
      onTertiaryContainer: terang
          ? const Color(0xFF2A1C00)
          : const Color(0xFFFFE8B0), // Latar: putih hangat tipis, bukan putih polos, agar foto makanan
      // tidak terasa "menempel" di kertas digital.
      surface: terang ? AppColors.putihHangat : const Color(0xFF161110),
      onSurface: terang ? AppColors.tinta : const Color(0xFFF3E7E4),
      onSurfaceVariant: terang
          ? const Color(0xFF5A6470)
          : const Color(0xFFD5C2BF),
      surfaceContainerLowest: terang ? Colors.white : const Color(0xFF100C0C),
      surfaceContainerLow: terang
          ? const Color(0xFFFFF5F2)
          : const Color(0xFF1E1918),
      surfaceContainer: terang
          ? const Color(0xFFFAEDEA)
          : const Color(0xFF231E1D),
      surfaceContainerHigh: terang
          ? const Color(0xFFF5E5E2)
          : const Color(0xFF2E2827),
      surfaceContainerHighest: terang
          ? const Color(0xFFF0DEDA)
          : const Color(0xFF3A3332),
      outline: terang ? const Color(0xFF8A7B78) : const Color(0xFFA6908D),
      outlineVariant: terang
          ? const Color(0xFFE6DAD7)
          : const Color(0xFF4E4240),
    );
  }

  static ThemeData get light => _tema(_skema(Brightness.light));

  static ThemeData get dark => _tema(_skema(Brightness.dark));

  static ThemeData _tema(ColorScheme skema) {
    final dasar = ThemeData(
      useMaterial3: true,
      colorScheme: skema,
      splashFactory: InkSparkle.splashFactory,
    );
    final teks = _tipografi(dasar.textTheme, skema);

    return dasar.copyWith(
      textTheme: teks,
      scaffoldBackgroundColor: skema.surface, // AppBar menyatu dengan latar: tanpa bayangan, judul rata kiri.
      appBarTheme: AppBarTheme(
        backgroundColor: skema.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: skema.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: teks.titleLarge?.copyWith(
          color: skema.onSurface,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: skema.onSurface, size: 22),
      ), // Kartu mengandalkan warna permukaan + sudut besar, bukan bayangan tebal.
      cardTheme: CardThemeData(
        color: skema.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.kartuBulat),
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
          foregroundColor: skema.secondary,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          textStyle: teks.labelLarge,
          side: BorderSide(color: skema.outlineVariant, width: 1.2),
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
      ), // Navigasi bawah: indikator pil tonal, ikon outlined → filled.
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: skema.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: skema.primaryContainer,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final aktif = states.contains(WidgetState.selected);
          return teks.labelMedium?.copyWith(
            fontWeight: aktif ? FontWeight.w600 : FontWeight.w500,
            color: aktif ? skema.onPrimaryContainer : skema.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final aktif = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: aktif ? skema.onPrimaryContainer : skema.onSurfaceVariant,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        // Nonaktif: tonal tipis. Aktif: merah bata pekat dengan teks putih, // pilihan kategori langsung terlihat, bukan sekadar warna pastel
        // yang mirip dengan yang tidak dipilih.
        backgroundColor: skema.surfaceContainerLow,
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
          );
        }),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        showCheckmark: false,
      ), // Tombol pilihan bersegmen: bawaan Material memakai secondaryContainer
      // (biru muda) yang bertabrakan dengan palet hangat, jadi segmen aktif
      // memakai merah bata tonal seperti chip.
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
      ), // Kolom isian: permukaan tonal, garis tipis, fokus merah.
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
          StadiumBorder(side: BorderSide(color: skema.outlineVariant)),
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        textStyle: WidgetStatePropertyAll(teks.bodyMedium),
        hintStyle: WidgetStatePropertyAll(
          teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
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
      iconTheme: IconThemeData(color: skema.onSurfaceVariant, size: 22),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
