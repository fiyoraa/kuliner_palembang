import 'package:material_ui/material_ui.dart';

/// Animasi masuk sederhana untuk item daftar/grid.
///
/// Item muncul dengan fade dan naik sedikit, bertahap menurut [indeks].
/// Memakai [TweenAnimationBuilder] bawaan Flutter, jadi tidak ada
/// package animasi tambahan.
class ItemMuncul extends StatelessWidget {
  const ItemMuncul({
    super.key,
    required this.indeks,
    required this.child,
  });

  final int indeks;
  final Widget child;

  /// Jeda antaritem dibatasi agar daftar panjang tidak terasa lambat.
  static const _durasi = Duration(milliseconds: 340);
  static const _langkah = Duration(milliseconds: 45);
  static const _maksItemBerurutan = 8;

  @override
  Widget build(BuildContext context) {
    final urutan = indeks.clamp(0, _maksItemBerurutan);
    final jeda = _langkah * urutan;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: _durasi + jeda,
      curve: Interval(
        // Sisipkan jeda di awal; sisanya dipakai untuk gerak.
        jeda.inMilliseconds / (_durasi + jeda).inMilliseconds,
        1,
        curve: Curves.easeOutCubic,
      ),
      builder: (context, nilai, anak) {
        return Opacity(
          opacity: nilai,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - nilai)),
            child: anak,
          ),
        );
      },
      child: child,
    );
  }
}
