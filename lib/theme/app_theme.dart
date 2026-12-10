import 'package:flutter/material.dart';

/// Palet "warung & kayu": navy dominan, merah & kuning sebagai aksen.
/// Tetap memenuhi warna tugas (merah tua, navy, kuning, abu terang).
class AppColors {
  AppColors._();

  /// Navy — warna utama (AppBar, navigasi).
  static const navy = Color(0xFF1E3A5F);

  /// Merah tua / bata — aksen (tombol, highlight), bukan header penuh.
  static const merahTua = Color(0xFFA94442);

  /// Kuning emas — rating & badge kecil.
  static const kuning = Color(0xFFE8B923);

  /// Abu terang kekrem — latar belakang layar.
  static const abuTerang = Color(0xFFF4F1EC);

  /// Putih hangat — kartu & area konten (bukan putih polos).
  static const krem = Color(0xFFFFFBF7);

  /// Teks sekunder — abu kecoklatan.
  static const teksSekunder = Color(0xFF5C5A54);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.light(
      primary: AppColors.navy,
      onPrimary: AppColors.krem,
      secondary: AppColors.merahTua,
      onSecondary: AppColors.krem,
      tertiary: AppColors.kuning,
      onTertiary: AppColors.navy,
      surface: AppColors.krem,
      onSurface: AppColors.navy,
      onSurfaceVariant: AppColors.teksSekunder,
      surfaceContainerHighest: AppColors.abuTerang,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.abuTerang,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.krem,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      cardTheme: CardThemeData(
        color: AppColors.krem,
        elevation: 1,
        shadowColor: AppColors.navy.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.merahTua,
          foregroundColor: AppColors.krem,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.merahTua,
        foregroundColor: AppColors.krem,
        elevation: 2,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.krem,
        indicatorColor: AppColors.kuning.withValues(alpha: 0.35),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? AppColors.navy : AppColors.teksSekunder,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.merahTua : AppColors.teksSekunder,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.krem,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.navy.withValues(alpha: 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.merahTua, width: 1.5),
        ),
      ),
    );
  }
}
