import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Menampilkan rating dengan ikon bintang (emas tema).
class RatingTampilan extends StatelessWidget {
  const RatingTampilan({
    super.key,
    required this.rating,
    this.iconSize = 18,
    this.tampilkanAngka = true,
    this.warnaTeks,
  });

  final double rating;
  final double iconSize;
  final bool tampilkanAngka;

  /// Warna angka rating; berguna saat diletakkan di atas gambar.
  final Color? warnaTeks;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    if (rating <= 0) {
      return Text(
        'Belum ada rating',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: warnaTeks ?? skema.onSurfaceVariant,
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
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: warnaTeks ?? skema.onSurface,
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
