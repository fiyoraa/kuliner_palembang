import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:material_ui/material_ui.dart';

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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: ClipRRect(
          borderRadius: AppRadius.kecilBulat,
          child: MakananGambar(
            gambar: makanan.gambar,
            height: 56,
            width: 56,
            cacheWidth: 120,
          ),
        ),
        title: Text(
          makanan.nama,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        subtitle: RatingTampilan(
          rating: makanan.rating,
          iconSize: 14,
          tampilkanAngka: false,
        ),
        trailing: const Icon(Icons.chevron_right, size: 20),
      ),
    );
  }
}
