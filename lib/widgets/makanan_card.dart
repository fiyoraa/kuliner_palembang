import 'package:flutter/material.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';

/// Kartu untuk GridView layar utama.
class MakananCard extends StatelessWidget {
  const MakananCard({
    super.key,
    required this.makanan,
    required this.onTap,
  });

  final Makanan makanan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: MakananGambar(
                gambar: makanan.gambar,
                height: double.infinity,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    makanan.nama,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  RatingTampilan(rating: makanan.rating, iconSize: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
