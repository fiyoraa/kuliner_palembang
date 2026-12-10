import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Tampilan kondisi kosong yang dipakai ulang di beberapa layar.
///
/// Ikon besar di dalam lingkaran tonal, judul singkat, penjelasan ramah,
/// dan aksi opsional.
class KondisiKosong extends StatelessWidget {
  const KondisiKosong({
    super.key,
    required this.ikon,
    required this.judul,
    required this.pesan,
    this.labelAksi,
    this.onAksi,
    this.ikonAksi = Icons.arrow_forward,
  });

  final IconData ikon;
  final String judul;
  final String pesan;
  final String? labelAksi;
  final VoidCallback? onAksi;
  final IconData ikonAksi;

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
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: skema.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(ikon, size: 44, color: skema.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            Text(judul, textAlign: TextAlign.center, style: teks.titleMedium),
            const SizedBox(height: 8),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
            if (labelAksi != null && onAksi != null) ...[
              const SizedBox(height: 20),
              FilledButton.tonalIcon(
                onPressed: onAksi,
                icon: Icon(ikonAksi, size: 20),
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
