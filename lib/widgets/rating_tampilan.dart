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
    final teks = Theme.of(context).textTheme;

    if (rating <= 0) {
      return Text(
        'Belum ada rating',
        style: teks.bodySmall?.copyWith(
          color: warnaTeks ?? skema.onSurfaceVariant,
        ),
      );
    }

    final bintangPenuh = rating.floor().clamp(0, 5);
    final setengah = (rating - bintangPenuh) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(bintangPenuh, (_) => _ikon(Icons.star, skema)),
        if (setengah && bintangPenuh < 5) _ikon(Icons.star_half, skema),
        ...List.generate(
          5 - bintangPenuh - (setengah ? 1 : 0),
          (_) => _ikon(Icons.star_border, skema),
        ),
        if (tampilkanAngka) ...[
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: teks.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: warnaTeks ?? skema.onSurface,
                ),
          ),
        ],
      ],
    );
  }

  /// Emas pekat hanya aman di atas foto gelap. Di latar terang, emas terang
  /// (#E8B923) hanya 1,8:1 sehingga bintang nyaris tak terlihat; di situ
  /// dipakai peran `tertiary` yang sudah dibuat lebih tua untuk kontras.
  Widget _ikon(IconData icon, ColorScheme skema) {
    final diAtasGambar = warnaTeks == Colors.white;
    return Icon(
      icon,
      size: iconSize,
      color: diAtasGambar ? AppColors.kuning : skema.tertiary,
    );
  }
}
