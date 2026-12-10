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
        title: Text(makanan.nama, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            tooltip: disukai ? 'Hapus dari favorit' : 'Tambah ke favorit',
            onPressed: () => favorit.toggleFavorit(makanan.nama),
            icon: Icon(
              disukai ? Icons.favorite : Icons.favorite_border,
              color: disukai ? AppColors.merahTua : AppColors.krem,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          MakananGambar(
            gambar: makanan.gambar,
            height: 240,
            width: double.infinity,
            heroTag: 'gambar-${makanan.nama}',
            cacheWidth: 900,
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
                _infoCard(
                  context,
                  'Deskripsi',
                  makanan.deskripsi,
                ),
                const SizedBox(height: 10),
                _infoCard(
                  context,
                  'Bahan utama',
                  makanan.bahanUtama,
                ),
                const SizedBox(height: 10),
                _infoCard(
                  context,
                  'Kisaran harga',
                  makanan.kisaranHarga,
                ),
                const SizedBox(height: 10),
                _infoCard(
                  context,
                  'Rekomendasi tempat',
                  makanan.rekomendasiTempat,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(BuildContext context, String judul, String isi) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              judul,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.merahTua,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isi,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
