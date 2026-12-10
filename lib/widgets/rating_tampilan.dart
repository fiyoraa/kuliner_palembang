import 'package:flutter/material.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';

/// Menampilkan rating dengan ikon bintang (kuning tema).
class RatingTampilan extends StatelessWidget {
  const RatingTampilan({
    super.key,
    required this.rating,
    this.iconSize = 18,
    this.tampilkanAngka = true,
  });

  final double rating;
  final double iconSize;
  final bool tampilkanAngka;

  @override
  Widget build(BuildContext context) {
    if (rating <= 0) {
      return Text(
        'Belum ada rating',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.teksSekunder,
            ),
      );
    }

    final bintangPenuh = rating.floor().clamp(0, 5);
    final setengah = (rating - bintangPenuh) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(bintangPenuh, (_) => _ikon(Icons.star)),
        if (setengah && bintangPenuh < 5) _ikon(Icons.star_half),
        ...List.generate(
          5 - bintangPenuh - (setengah ? 1 : 0),
          (_) => _ikon(Icons.star_border),
        ),
        if (tampilkanAngka) ...[
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
          ),
        ],
      ],
    );
  }

  Widget _ikon(IconData icon) {
    return Icon(icon, size: iconSize, color: AppColors.kuning);
  }
}
