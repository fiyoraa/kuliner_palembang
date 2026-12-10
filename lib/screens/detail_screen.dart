import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/services/peta_service.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.makanan,
    this.heroTag,
  });

  final Makanan makanan;

  /// Tag Hero gambar; samakan dengan tag kartu asal agar animasinya tersambung.
  final Object? heroTag;

  static Route<void> rute(Makanan makanan, {Object? heroTag}) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (_, _, _) =>
          DetailScreen(makanan: makanan, heroTag: heroTag),
      transitionsBuilder: (context, animasi, animasiSekunder, child) {
        final lengkung = CurvedAnimation(
          parent: animasi,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: lengkung,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(lengkung),
            child: child,
          ),
        );
      },
    );
  }

  static void buka(BuildContext context, Makanan makanan, {Object? heroTag}) {
    Navigator.of(context).push(rute(makanan, heroTag: heroTag));
  }

  Future<void> _bukaMaps(BuildContext context) async {
    final pembuka = ScaffoldMessenger.of(context);
    final berhasil = await PetaService.bukaDiMaps(makanan);
    if (berhasil) return;
    pembuka.showSnackBar(
      const SnackBar(
        content: Text('Tidak bisa membuka Maps. Coba lagi nanti.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _KepalaGambar(makanan: makanan, heroTag: heroTag),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(makanan.nama, style: teks.headlineSmall),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _ChipInfo(
                        ikon: Icons.restaurant_menu,
                        label: makanan.kategori,
                      ),
                      _ChipInfo(
                        ikon: Icons.payments_outlined,
                        label: makanan.kisaranHarga,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _Seksi(
                    judul: 'Tentang hidangan ini',
                    isi: makanan.deskripsi,
                  ),
                  const SizedBox(height: 12),
                  _Seksi(
                    judul: 'Bahan utama',
                    isi: makanan.bahanUtama,
                    ikon: Icons.grass,
                  ),
                  const SizedBox(height: 12),
                  _Seksi(
                    judul: 'Rekomendasi tempat',
                    isi: makanan.rekomendasiTempat,
                    ikon: Icons.place_outlined,
                    aksi: OutlinedButton.icon(
                      onPressed: () => _bukaMaps(context),
                      icon: const Icon(Icons.map_outlined, size: 18),
                      label: const Text('Buka di Maps'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 44),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.panelBulat,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _InfoRating(rating: makanan.rating),
                  const SizedBox(height: 32),
                  Text(
                    'Data dikumpulkan kelompok ACKM; harga & tempat '
                    'dapat berubah.',
                    style: teks.bodySmall?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BilahAksi(makanan: makanan),
    );
  }
}

/// SliverAppBar dengan gambar besar yang mengecil saat di-scroll.
class _KepalaGambar extends StatelessWidget {
  const _KepalaGambar({required this.makanan, this.heroTag});

  final Makanan makanan;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      stretch: true,
      backgroundColor: skema.surface,
      foregroundColor: skema.onSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leadingWidth: 68,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: _TombolBulat(
          ikon: Icons.arrow_back,
          tooltip: 'Kembali',
          onTap: () => Navigator.of(context).maybePop(),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: _TombolFavorit(nama: makanan.nama),
        ),
        const SizedBox(width: 4),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            MakananGambar(
              gambar: makanan.gambar,
              heroTag: heroTag ?? 'gambar-${makanan.nama}',
              cacheWidth: 1000,
            ),
            // Scrim gelap pelan di bawah agar tombol tetap terbaca.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    skema.scrim.withValues(alpha: 0.28),
                    Colors.transparent,
                    skema.scrim.withValues(alpha: 0.12),
                  ],
                  stops: const [0, 0.35, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tombol bulat semi-transparan untuk diletakkan di atas gambar.
class _TombolBulat extends StatelessWidget {
  const _TombolBulat({
    required this.ikon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData ikon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Material(
      color: skema.surface.withValues(alpha: 0.86),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(ikon, size: 22, color: skema.onSurface),
      ),
    );
  }
}

/// Tombol hati dengan animasi ganti ikon saat status berubah.
class _TombolFavorit extends StatelessWidget {
  const _TombolFavorit({required this.nama});

  final String nama;

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final disukai = favorit.apakahFavorit(nama);
    final skema = Theme.of(context).colorScheme;

    return Material(
      color: skema.surface.withValues(alpha: 0.86),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: disukai ? 'Hapus dari favorit' : 'Simpan ke favorit',
        onPressed: () => favorit.toggleFavorit(nama),
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animasi) {
            return ScaleTransition(
              scale: Tween<double>(begin: 0.6, end: 1).animate(
                CurvedAnimation(parent: animasi, curve: Curves.easeOutBack),
              ),
              child: child,
            );
          },
          child: Icon(
            disukai ? Icons.favorite : Icons.favorite_border,
            key: ValueKey(disukai),
            size: 22,
            color: disukai ? skema.primary : skema.onSurface,
          ),
        ),
      ),
    );
  }
}

class _ChipInfo extends StatelessWidget {
  const _ChipInfo({required this.ikon, required this.label});

  final IconData ikon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: skema.surfaceContainerHigh,
        borderRadius: AppRadius.panelBulat,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 16, color: skema.onSurfaceVariant),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Seksi extends StatelessWidget {
  const _Seksi({
    required this.judul,
    required this.isi,
    this.ikon,
    this.aksi,
  });

  final String judul;
  final String isi;
  final IconData? ikon;

  /// Widget opsional di bawah isi seksi (mis. tombol buka Maps).
  final Widget? aksi;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: skema.surfaceContainerLow,
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (ikon != null) ...[
                Icon(ikon, size: 18, color: skema.primary),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  judul,
                  style: teks.titleSmall?.copyWith(color: skema.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(isi, style: teks.bodyMedium),
          if (aksi != null) ...[
            const SizedBox(height: 12),
            Align(alignment: Alignment.centerLeft, child: aksi),
          ],
        ],
      ),
    );
  }
}

class _InfoRating extends StatelessWidget {
  const _InfoRating({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Row(
      children: [
        RatingTampilan(rating: rating, iconSize: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            rating <= 0
                ? 'Rating menyusul dari hasil survei kelompok.'
                : 'Penilaian rata-rata dari survei kelompok',
            style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

/// Bilah bawah berisi tombol favorit yang selalu terlihat.
class _BilahAksi extends StatelessWidget {
  const _BilahAksi({required this.makanan});

  final Makanan makanan;

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final disukai = favorit.apakahFavorit(makanan.nama);
    final skema = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        12 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: skema.surface,
        border: Border(top: BorderSide(color: skema.outlineVariant)),
      ),
      child: FilledButton.tonalIcon(
        onPressed: () => favorit.toggleFavorit(makanan.nama),
        icon: Icon(disukai ? Icons.favorite : Icons.favorite_border, size: 20),
        label: Text(disukai ? 'Tersimpan di favorit' : 'Simpan ke favorit'),
        style: FilledButton.styleFrom(
          backgroundColor: disukai ? skema.primary : skema.primaryContainer,
          foregroundColor: disukai ? skema.onPrimary : skema.onPrimaryContainer,
          minimumSize: const Size(0, 52),
        ),
      ),
    );
  }
}
