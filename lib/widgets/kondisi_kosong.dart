import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Tampilan kondisi kosong yang dipakai ulang di beberapa layar.
///
/// Ikon di dalam lingkaran bergaris emas tipis, eyebrow kecil, judul serif,
/// pesan ramah, dan aksi opsional.
class KondisiKosong extends StatelessWidget {
  const KondisiKosong({
    super.key,
    required this.ikon,
    required this.judul,
    required this.pesan,
    this.labelAksi,
    this.onAksi,
    this.ikonAksi = Icons.arrow_forward,
    this.eyebrow = 'Catatan katalog',
  });

  final IconData ikon;
  final String judul;
  final String pesan;
  final String? labelAksi;
  final VoidCallback? onAksi;
  final IconData ikonAksi;

  /// Label kapital kecil di atas judul. Bukan "kosong": layar yang belum
  /// berisi bukan kegagalan, hanya keadaan awal.
  final String eyebrow;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 108,
              height: 108,
              decoration: BoxDecoration(
                color: skema.surfaceContainerLow,
                shape: BoxShape.circle,
                border: Border.all(
                  color: skema.tertiary.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: Center(
                child: Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: skema.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(ikon, size: 32, color: skema.onSurfaceVariant),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(eyebrow.toUpperCase(), style: AppTheme.eyebrow(context)),
            const SizedBox(height: 8),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: teks.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
            if (labelAksi != null && onAksi != null) ...[
              const SizedBox(height: 22),
              FilledButton.tonalIcon(
                onPressed: onAksi,
                icon: Icon(ikonAksi, size: 19),
                label: Text(labelAksi!),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.panelBulat,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
