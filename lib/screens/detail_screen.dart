import 'package:flutter/material.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.makanan});

  final Makanan makanan;

  static void buka(BuildContext context, Makanan makanan) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(makanan: makanan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final disukai = favorit.apakahFavorit(makanan.nama);

    return Scaffold(
      appBar: AppBar(
        title: Text(makanan.nama),
        actions: [
          IconButton(
            tooltip: disukai ? 'Hapus dari favorit' : 'Tambah ke favorit',
            onPressed: () => favorit.toggleFavorit(makanan.nama),
            icon: Icon(disukai ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          MakananGambar(
            gambar: makanan.gambar,
            height: 220,
            width: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  makanan.nama,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                ),
                const SizedBox(height: 8),
                RatingTampilan(rating: makanan.rating, iconSize: 22),
                const SizedBox(height: 8),
                Chip(
                  label: Text(makanan.kategori),
                  backgroundColor: AppColors.kuning.withValues(alpha: 0.25),
                ),
                const SizedBox(height: 16),
                _bagianJudul('Deskripsi'),
                Text(makanan.deskripsi),
                const SizedBox(height: 12),
                _bagianJudul('Bahan utama'),
                Text(makanan.bahanUtama),
                const SizedBox(height: 12),
                _bagianJudul('Kisaran harga'),
                Text(makanan.kisaranHarga),
                const SizedBox(height: 12),
                _bagianJudul('Rekomendasi tempat'),
                Text(makanan.rekomendasiTempat),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bagianJudul(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        teks,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.merahTua,
        ),
      ),
    );
  }
}
