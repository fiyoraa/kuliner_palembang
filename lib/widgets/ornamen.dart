import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Garis ornamen tipis dengan belah ketupat di tengah, meniru motif songket
/// yang disederhanakan. Dipakai sebagai pemisah seksi dan di bawah wordmark.
///
/// Belah ketupatnya adalah satu kotak kecil yang diputar 45 derajat, bukan
/// aset gambar, jadi ikut warna tema dan tajam di semua kerapatan layar.
class GarisEmas extends StatelessWidget {
  const GarisEmas({super.key, this.lebar, this.warna});

  /// Lebar garis; `null` berarti selebar induknya.
  final double? lebar;
  final Color? warna;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final emas = warna ?? skema.tertiary;
    final garis = LinearGradient(
      colors: [emas.withValues(alpha: 0), emas.withValues(alpha: 0.7)],
    );

    return SizedBox(
      width: lebar,
      height: 8,
      child: Row(
        mainAxisSize: lebar == null ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(gradient: garis),
            ),
          ),
          const SizedBox(width: 8),
          Transform.rotate(
            angle: 0.785398, // 45 derajat
            child: Container(
              width: 5,
              height: 5,
              color: emas.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(gradient: garis),
            ),
          ),
        ],
      ),
    );
  }
}

/// Garis emas pendek rata kiri, penanda di bawah eyebrow atau judul.
class GarisPendek extends StatelessWidget {
  const GarisPendek({super.key, this.lebar = 28, this.warna});

  final double lebar;
  final Color? warna;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Container(
      width: lebar,
      height: 1.6,
      decoration: BoxDecoration(
        color: warna ?? skema.tertiary,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

/// Lencana kecil di atas foto: label kapital dengan huruf berjarak.
///
/// [GayaLencana.emas] untuk label sorotan di atas foto gelap,
/// [GayaLencana.ivory] untuk label kategori di kartu.
enum GayaLencana { emas, ivory }

class Lencana extends StatelessWidget {
  const Lencana(this.teks, {super.key, this.gaya = GayaLencana.ivory, this.ikon});

  final String teks;
  final GayaLencana gaya;
  final IconData? ikon;

  @override
  Widget build(BuildContext context) {
    final (latar, tinta) = switch (gaya) {
      GayaLencana.emas => (AppColors.emasTerang, AppColors.tinta),
      GayaLencana.ivory => (Colors.white.withValues(alpha: 0.95), AppColors.tinta),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 11, color: tinta),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              teks.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
                height: 1.1,
                color: tinta,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Judul seksi bergaya editorial: eyebrow kapital emas di atas judul serif.
class JudulSeksi extends StatelessWidget {
  const JudulSeksi({
    super.key,
    required this.judul,
    this.eyebrow,
    this.jarakBawah = AppJarak.sedang,
  });

  final String judul;
  final String? eyebrow;
  final double jarakBawah;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(bottom: jarakBawah),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (eyebrow != null) ...[
            Text(eyebrow!.toUpperCase(), style: AppTheme.eyebrow(context)),
            const SizedBox(height: 6),
          ],
          Text(
            judul,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: teks.headlineSmall,
          ),
        ],
      ),
    );
  }
}
