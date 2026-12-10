import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:material_ui/material_ui.dart';

/// Baris untuk ListView layar pencarian dan favorit.
///
/// Kategori dan harga ditampilkan di bawah nama supaya pengguna bisa
/// membandingkan tanpa harus membuka tiap detail; rating pindah ke kanan
/// agar tidak berdesakan dengan nama yang panjang.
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
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      color: Permukaan.pilih(skema),
      // Garis tepi menandai "baris yang bisa dibuka menuju layar lain"
      // menurut aturan permukaan kartu di app_theme.dart.
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.kartuBulat,
        side: BorderSide(color: skema.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.kecilBulat,
                child: MakananGambar(
                  gambar: makanan.gambar,
                  height: 64,
                  width: 64,
                  cacheWidth: 128,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      makanan.nama,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: teks.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      makanan.kategori,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: teks.bodySmall?.copyWith(
                        color: skema.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 5),
                    // Satu baris sendiri: bila digabung dengan kategori,
                    // "Rp4.500–Rp110.000" terpotong di layar 360dp.
                    if (makanan.rating > 0)
                      RatingTampilan(rating: makanan.rating, iconSize: 13)
                    else
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.payments_outlined,
                            size: 13,
                            color: skema.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              makanan.hargaRingkas,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: teks.labelSmall?.copyWith(
                                color: skema.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: skema.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
