import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Membungkus kartu yang bisa ditekan dengan respons halus: mengecil
/// sedikit saat jari menyentuh, kembali dengan pegas lembut saat dilepas.
///
/// Gerak sekecil ini yang membuat sentuhan terasa "padat" pada aplikasi
/// mahal, tanpa bayangan tebal atau animasi yang mencolok.
class TekanHalus extends StatefulWidget {
  const TekanHalus({
    super.key,
    required this.child,
    required this.onTap,
    this.skala = 0.975,
    this.onTapDown,
  });

  final Widget child;
  final VoidCallback onTap;
  final double skala;

  /// Dipanggil di awal sentuhan; berguna untuk getaran halus.
  final VoidCallback? onTapDown;

  @override
  State<TekanHalus> createState() => _TekanHalusState();
}

class _TekanHalusState extends State<TekanHalus> {
  bool _ditekan = false;

  void _atur(bool nilai) {
    if (_ditekan == nilai) return;
    setState(() => _ditekan = nilai);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        onTapDown: (_) {
          _atur(true);
          widget.onTapDown?.call();
        },
        onTapUp: (_) => _atur(false),
        onTapCancel: () => _atur(false),
        onTap: widget.onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: _ditekan ? widget.skala : 1),
          duration: _ditekan ? AppGerak.cepat : AppGerak.sedang,
          curve: Curves.easeOut,
          builder: (context, nilai, anak) {
            return Transform.scale(scale: nilai, child: anak);
          },
          child: widget.child,
        ),
      ),
    );
  }
}
