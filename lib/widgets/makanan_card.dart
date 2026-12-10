import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu untuk GridView layar utama.
///
/// Gambar memenuhi seluruh kartu, dengan gradien gelap di bawah agar nama
/// dan rating tetap terbaca.
class MakananCard extends StatelessWidget {
  const MakananCard({
    super.key,
    required this.makanan,
    required this.onTap,
    this.heroTag,
  });

  final Makanan makanan;
  final VoidCallback onTap;

  /// Tag Hero gambar. Wajib unik per layar; isi berbeda bila kartu yang sama
  /// tampil lebih dari sekali (mis. sorotan "Makanan Hari Ini").
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            MakananGambar(
              gambar: makanan.gambar,
              heroTag: heroTag ?? 'gambar-${makanan.nama}',
              cacheWidth: 400,
            ),
            // Scrim: transparan di tengah, gelap pekat di bawah.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x66000000),
                    Color(0x00000000),
                    Color(0x1A000000),
                    Color(0xD9000000),
                  ],
                  stops: [0, 0.28, 0.52, 1],
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              right: 10,
              // Perataan kiri di dalam Positioned yang direntangkan wajib
              // memakai Row; bila tidak, kotak label ikut melebar penuh dan
              // gradien pita gelapnya memotong separuh foto.
              child: Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        // Tetap terang di mode gelap karena diletakkan di atas foto.
                        color: Colors.white.withValues(alpha: 0.94),
                        borderRadius: AppRadius.kecilBulat,
                      ),
                      child: Text(
                        makanan.kategori,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: teks.labelSmall?.copyWith(
                          color: AppColors.tinta,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    makanan.nama,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: teks.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Semua rating masih 0 (belum ada survei), jadi baris ini
                  // menampilkan harga — informasi yang lebih berguna di grid.
                  if (makanan.rating > 0)
                    RatingTampilan(
                      rating: makanan.rating,
                      iconSize: 13,
                      tampilkanAngka: false,
                      warnaTeks: Colors.white,
                    )
                  else
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.payments_outlined,
                          size: 13,
                          color: Color(0xE6FFFFFF),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            makanan.hargaRingkas,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: teks.labelSmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.95),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
