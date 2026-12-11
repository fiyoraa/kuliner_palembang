import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Bingkai bergaya kartu songket: garis ganda tipis di dalam tepi, dengan
/// potongan aksen emas di sudut kiri atas. Dipakai membungkus foto besar
/// (sorotan beranda dan kepala layar detail).
///
/// Bingkainya adalah [CustomPainter], bukan gambar, sehingga ketebalan dan
/// warnanya tetap tajam di semua kerapatan layar dan ikut tema terang/gelap.
class KartuSongket extends StatelessWidget {
  const KartuSongket({
    super.key,
    required this.child,
    this.radius = AppRadius.kartu,
    this.tinta = Colors.white,
    this.emas,
    this.padding = 6,
  });

  final Widget child;
  final double radius;

  /// Warna garis dalam; putih di atas foto.
  final Color tinta;
  final Color? emas;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return CustomPaint(
      // foregroundPainter, bukan painter: garis harus berada DI ATAS foto,
      // bukan tertimbun olehnya.
      foregroundPainter: _LukisSongket(
        radius: radius,
        tinta: tinta,
        emas: emas ?? skema.tertiary,
        padding: padding,
      ),
      child: child,
    );
  }
}

class _LukisSongket extends CustomPainter {
  _LukisSongket({
    required this.radius,
    required this.tinta,
    required this.emas,
    required this.padding,
  });

  final double radius;
  final Color tinta;
  final Color emas;
  final double padding;

  @override
  void paint(Canvas canvas, Size size) {
    final garis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = tinta.withValues(alpha: 0.38);

    final luar = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    canvas.drawRRect(luar.deflate(padding), garis);

    // Aksen emas: potongan garis di sudut kiri atas, seperti sulam benang
    // songket yang tidak pernah mengelilingi seluruh tepi.
    final aksen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..color = emas.withValues(alpha: 0.85);

    final r = radius * 0.62;
    final inset = padding + 5;
    final kiri = inset;
    final atas = inset;
    final path = Path()
      ..moveTo(kiri, atas + r * 2.4)
      ..lineTo(kiri, atas + r)
      ..arcToPoint(
        Offset(kiri + r, atas),
        radius: Radius.circular(r),
        clockwise: true,
      )
      ..lineTo(kiri + r * 3.4, atas);
    canvas.drawPath(path, aksen);

    // Kembaran di sudut kanan bawah, lebih pendek, supaya bingkai terasa
    // seimbang tanpa menjadi simetris kaku.
    final kanan = size.width - inset;
    final bawah = size.height - inset;
    final path2 = Path()
      ..moveTo(kanan - r * 2.6, bawah)
      ..lineTo(kanan - r, bawah)
      ..arcToPoint(
        Offset(kanan, bawah - r),
        radius: Radius.circular(r),
        clockwise: false,
      )
      ..lineTo(kanan, bawah - r * 2.2);
    canvas.drawPath(path2, aksen);

    // Belah ketupat kecil di tengah tepi atas: satu motif songket yang
    // dibiarkan terbaca sebagai ornamen, bukan hiasan acak.
    final tengah = size.width / 2;
    final ketupat = Path()
      ..moveTo(tengah, atas - 2.6)
      ..lineTo(tengah + 2.6, atas)
      ..lineTo(tengah, atas + 2.6)
      ..lineTo(tengah - 2.6, atas)
      ..close();
    canvas.drawPath(
      ketupat,
      Paint()..color = emas.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(_LukisSongket old) =>
      old.radius != radius ||
      old.tinta != tinta ||
      old.emas != emas ||
      old.padding != padding;
}
