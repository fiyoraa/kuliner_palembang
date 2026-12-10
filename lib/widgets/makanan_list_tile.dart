import 'package:flutter/material.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';

/// Baris untuk ListView layar pencarian (memakai ulang gambar & rating).
class MakananListTile extends StatelessWidget {
  const MakananListTile({
    super.key,
    required this.makanan,
    required this.onTap,
  });

  final Makanan makanan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: MakananGambar(
            gambar: makanan.gambar,
            height: 56,
            width: 56,
            cacheWidth: 120,
          ),
        ),
        title: Text(makanan.nama),
        subtitle: RatingTampilan(
          rating: makanan.rating,
          iconSize: 14,
          tampilkanAngka: false,
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
