import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/ornamen.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:kuliner_palembang/widgets/tekan_halus.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu untuk grid layar utama: foto penuh, nama serif, dan harga.
///
/// Dibuat seperti "pelat" katalog, bukan kartu aplikasi umum: sudut besar,
/// garis tepi tipis, foto tanpa padding, dan satu label kapital di atas.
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

    return TekanHalus(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppRadius.kartuBulat,
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
            width: 0.8,
          ),
          // Bayangan sangat lembut: hanya untuk memisahkan kartu dari latar
          // ivory, bukan untuk memberi "kedalaman" palsu.
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: AppRadius.kartuBulat,
          child: Stack(
            fit: StackFit.expand,
            children: [
              MakananGambar(
                gambar: makanan.gambar,
                heroTag: heroTag ?? 'gambar-${makanan.nama}',
                cacheWidth: 400,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x59000000),
                      Color(0x00000000),
                      Color(0x14000000),
                      Color(0xE0000000),
                    ],
                    stops: [0, 0.26, 0.5, 1],
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                right: 10,
                child: Row(
                  children: [
                    Flexible(
                      child: Lencana(
                        makanan.kategori,
                        gaya: GayaLencana.ivory,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      makanan.nama,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.serif(
                        teks.titleLarge,
                        ukuran: 18,
                        berat: FontWeight.w500,
                        tinggi: 1.2,
                        spasi: -0.2,
                        warna: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Garis emas tipis sebagai pemisah, motif kecil yang
                    // mengulang bahasa ornamen di seluruh aplikasi.
                    Container(
                      width: 18,
                      height: 1.2,
                      color: AppColors.emasTerang.withValues(alpha: 0.85),
                    ),
                    const SizedBox(height: 8),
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
                            size: 12.5,
                            color: Color(0xD9FFFFFF),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              makanan.hargaRingkas,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: teks.labelSmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.94),
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.1,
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
      ),
    );
  }
}
