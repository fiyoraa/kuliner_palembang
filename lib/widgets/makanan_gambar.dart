import 'package:flutter/material.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';

/// Gambar makanan dari assets; jika file belum ada, tampilkan ikon placeholder.
class MakananGambar extends StatelessWidget {
  const MakananGambar({
    super.key,
    required this.gambar,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String gambar;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      gambar,
      height: height,
      width: width,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _placeholder() {
    return Container(
      height: height,
      width: width,
      color: AppColors.abuTerang,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant,
        size: (height ?? 80) * 0.35,
        color: AppColors.teksSekunder,
      ),
    );
  }
}
