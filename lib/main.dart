import 'package:flutter/material.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';

void main() {
  runApp(const KulinerPalembangApp());
}

/// Root widget aplikasi — mengatur tema global Material 3.
class KulinerPalembangApp extends StatelessWidget {
  const KulinerPalembangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kuliner Palembang',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const PlaceholderScreen(),
    );
  }
}

/// Layar sementara sampai layar Utama dibuat di commit berikutnya.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kuliner Palembang'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 64,
                    color: scheme.secondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Struktur project siap',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tema warung Palembang aktif.\nLayar utama menyusul di commit berikutnya.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
