import 'package:flutter/material.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_list_tile.dart';
import 'package:provider/provider.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final daftar = favorit.daftarFavorit;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: daftar.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 52,
                      color: AppColors.teksSekunder,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada favorit',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Buka detail makanan, lalu ketuk ikon hati di pojok kanan atas.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: daftar.length,
              itemBuilder: (context, index) {
                final item = daftar[index];
                return MakananListTile(
                  makanan: item,
                  onTap: () => DetailScreen.buka(context, item),
                );
              },
            ),
    );
  }
}
