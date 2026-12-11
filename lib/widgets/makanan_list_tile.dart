import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:kuliner_palembang/widgets/tekan_halus.dart';
import 'package:material_ui/material_ui.dart';

/// Baris untuk ListView layar pencarian dan favorit.
///
/// Foto persegi bersudut sedang di kiri, nama serif, lalu kategori & harga di
/// bawahnya. Rating pindah ke kanan agar tidak berdesakan dengan nama panjang.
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

    return TekanHalus(
      onTap: onTap,
      skala: 0.985,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        decoration: BoxDecoration(
          color: Permukaan.pilih(skema),
          borderRadius: AppRadius.kartuBulat,
          border: Border.fromBorderSide(Permukaan.tepi(skema)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.sedangBulat,
                child: MakananGambar(
                  gambar: makanan.gambar,
                  height: 76,
                  width: 76,
                  cacheWidth: 160,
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
                      style: AppTheme.serif(
                        teks.titleMedium,
                        ukuran: 16.5,
                        berat: FontWeight.w600,
                        spasi: -0.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      makanan.kategori,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: teks.bodySmall?.copyWith(
                        color: skema.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 7),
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
                            color: skema.tertiary,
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
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: skema.onSurfaceVariant.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
