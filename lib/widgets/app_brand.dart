import 'package:flutter/material.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';

/// Logo teks + ikon untuk AppBar (ringan, tanpa asset ekstra).
class AppBrand extends StatelessWidget {
  const AppBrand({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.krem,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.krem.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.kuning.withValues(alpha: 0.45),
            ),
          ),
          child: const Icon(
            Icons.rice_bowl,
            size: 18,
            color: AppColors.kuning,
          ),
        ),
        if (!compact) ...[
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              'Kuliner Palembang',
              style: style,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
