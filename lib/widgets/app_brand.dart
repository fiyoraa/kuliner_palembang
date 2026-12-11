import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/ornamen.dart';
import 'package:material_ui/material_ui.dart';

/// Wordmark aplikasi: monogram di dalam bingkai marun bergaris emas,
/// nama dalam huruf serif, dan garis emas tipis sebagai penutup.
///
/// Tidak memakai ikon Material apa pun supaya merek tidak terlihat seperti
/// aplikasi pada umumnya.
class AppBrand extends StatelessWidget {
  const AppBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Monogram(),
        const SizedBox(width: 11),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Kuliner Palembang',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.serif(
                  teks.titleMedium,
                  ukuran: 15,
                  berat: FontWeight.w600,
                  spasi: 0.1,
                ),
              ),
              const SizedBox(height: 2),
              const GarisPendek(lebar: 22),
            ],
          ),
        ),
      ],
    );
  }
}

/// Kotak marun bergaris emas berisi huruf "KP" dalam serif.
class _Monogram extends StatelessWidget {
  const _Monogram();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.marun, AppColors.marunGelap],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.emasTerang.withValues(alpha: 0.55),
          width: 0.9,
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        'KP',
        style: TextStyle(
          fontFamily: 'Lora',
          fontSize: 14,
          height: 1,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
          color: AppColors.emasTerang,
        ),
      ),
    );
  }
}

/// Monogram besar untuk halaman profil.
class MonogramBesar extends StatelessWidget {
  const MonogramBesar({super.key, required this.inisial});

  final String inisial;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [skema.primary, skema.primaryContainer.withValues(alpha: 0.9)],
        ),
        shape: BoxShape.circle,
        border: Border.all(
          color: skema.tertiary.withValues(alpha: 0.65),
          width: 1.2,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        inisial,
        style: AppTheme.serif(
          Theme.of(context).textTheme.headlineMedium,
          ukuran: 32,
          berat: FontWeight.w500,
          warna: skema.onPrimary,
        ),
      ),
    );
  }
}
