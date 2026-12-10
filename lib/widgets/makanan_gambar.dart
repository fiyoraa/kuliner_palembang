import 'package:flutter/material.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';

/// Gambar makanan dari assets; diperkecil di memori untuk performa grid.
class MakananGambar extends StatelessWidget {
  const MakananGambar({
    super.key,
    required this.gambar,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.heroTag,
    this.cacheWidth,
  });

  final String gambar;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Object? heroTag;

  /// Batas lebar decode (px); ~2x untuk layar retina pada thumbnail.
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final resolvedCache = cacheWidth ??
        ((width ?? height ?? 200) * dpr).round().clamp(120, 900);

    Widget image = Image.asset(
      gambar,
      height: height,
      width: width,
      fit: fit,
      cacheWidth: resolvedCache,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
      frameBuilder: (context, child, frame, wasSyncLoaded) {
        if (wasSyncLoaded || frame != null) return child;
        return _placeholder(showProgress: true);
      },
    );

    if (borderRadius != null) {
      image = ClipRRect(borderRadius: borderRadius!, child: image);
    }

    if (heroTag != null) {
      image = Hero(tag: heroTag!, child: image);
    }

    return image;
  }

  Widget _placeholder({bool showProgress = false}) {
    return Container(
      height: height,
      width: width,
      color: AppColors.abuTerang,
      alignment: Alignment.center,
      child: showProgress
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(
              Icons.restaurant,
              size: (height ?? 80) * 0.35,
              color: AppColors.teksSekunder,
            ),
    );
  }
}
