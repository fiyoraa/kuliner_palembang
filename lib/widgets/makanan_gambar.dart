import 'package:material_ui/material_ui.dart';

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
    final dasar = width ?? height ?? 200;
    final resolvedCache =
        cacheWidth ??
        ((dasar.isFinite ? dasar : 200) * dpr).round().clamp(120, 900);

    Widget image = Image.asset(
      gambar,
      height: height,
      width: width,
      fit: fit,
      cacheWidth: resolvedCache,
      errorBuilder: (context, error, stackTrace) => _placeholder(context),
      frameBuilder: (context, child, frame, wasSyncLoaded) {
        if (wasSyncLoaded || frame != null) return child;
        return _placeholder(context, showProgress: true);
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

  Widget _placeholder(BuildContext context, {bool showProgress = false}) {
    final warna = Theme.of(context).colorScheme;

    // Saat height/width berupa double.infinity (mis. di dalam GridView),
    // ikon memakai ukuran tetap supaya tidak menghasilkan ukuran tak hingga.
    final acuan = height ?? width ?? 200;
    final ukuranIkon = (acuan.isFinite ? acuan : 200) * 0.28;

    return Container(
      height: height,
      width: width,
      color: warna.surfaceContainerHigh,
      alignment: Alignment.center,
      child: showProgress
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: warna.primary,
              ),
            )
          : Icon(
              Icons.restaurant,
              size: ukuranIkon.clamp(20, 64),
              color: warna.onSurfaceVariant.withValues(alpha: 0.6),
            ),
    );
  }
}
