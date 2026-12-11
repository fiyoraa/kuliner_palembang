import 'package:flutter/services.dart';
import 'package:kuliner_palembang/models/asal_usul.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/services/peta_service.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/ornamen.dart';
import 'package:kuliner_palembang/widgets/rating_tampilan.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.makanan, this.heroTag});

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

  Future<void> _bagikan(BuildContext context) async {
    final pembuka = ScaffoldMessenger.of(context);
    try {
      final berhasil = await BagikanService.bagikan(makanan);
      if (berhasil || !context.mounted) return;
      pembuka.showSnackBar(
        SnackBar(
          content: const Text('Bagikan tidak tersedia di perangkat ini.'),
          action: SnackBarAction(
            label: 'Salin teks',
            onPressed: () => _salinTeks(pembuka),
          ),
        ),
      );
    } catch (_) {
      // Lembar bagikan bisa gagal karena alasan platform yang tidak kita
      // kendalikan (mis. tidak ada aplikasi tujuan). Jangan biarkan aplikasi
      // diam saja: tawarkan salinan teks sebagai jalan keluar.
      if (!context.mounted) return;
      pembuka.showSnackBar(
        SnackBar(
          content: const Text('Bagikan gagal dibuka.'),
          action: SnackBarAction(
            label: 'Salin teks',
            onPressed: () => _salinTeks(pembuka),
          ),
        ),
      );
    }
  }

  Future<void> _salinTeks(ScaffoldMessengerState pembuka) async {
    await Clipboard.setData(ClipboardData(text: BagikanService.teks(makanan)));
    pembuka.showSnackBar(
      const SnackBar(content: Text('Teks disalin ke papan klip')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _KepalaGambar(
            makanan: makanan,
            heroTag: heroTag,
            onBagikan: () => _bagikan(context),
          ),
          // Spacer setinggi lekukan panel: isi sliver berikutnya mulai di
          // atas foto dan menutup setengah tepi bawahnya.
          const SliverToBoxAdapter(child: SizedBox(height: 26)),
          SliverToBoxAdapter(
            child: Container(
              // Panel isi naik menumpuk tepi bawah foto. Sudut atas
              // membulat membuat foto terasa bagian dari halaman, bukan
              // header yang ditempel.
              transform: Matrix4.translationValues(0, -26, 0),
              decoration: BoxDecoration(
                color: skema.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppRadius.panel),
                ),
                border: Border(
                  top: BorderSide(
                    color: skema.tertiary.withValues(alpha: 0.28),
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      makanan.kategori.toUpperCase(),
                      style: AppTheme.eyebrow(context),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      makanan.nama,
                      style: AppTheme.serif(
                        teks.displaySmall,
                        ukuran: 34,
                        berat: FontWeight.w500,
                        tinggi: 1.12,
                        spasi: -0.6,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _BarisMeta(makanan: makanan),
                    const SizedBox(height: 26),
                    Text('Tentang hidangan', style: teks.titleMedium),
                    const SizedBox(height: 10),
                    Text(
                      makanan.deskripsi,
                      style: teks.bodyLarge?.copyWith(
                        color: skema.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 26),
                    _KartuBahan(bahan: makanan.bahanUtama),
                    if (makanan.varian.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _SeksiVarian(varian: makanan.varian),
                    ],
                    const SizedBox(height: 14),
                    _SeksiTempat(
                      tempat: makanan.rekomendasiTempat,
                      onBukaMaps: () => _bukaMaps(context),
                    ),
                    const SizedBox(height: 14),
                    // Sejarah sengaja diletakkan paling bawah dan tertutup:
                    // aplikasi ini katalog kuliner, jadi yang pertama terlihat
                    // harus hidangannya.
                    _AsalUsulLipat(asalUsul: makanan.asalUsul),
                    const SizedBox(height: 24),
                    _InfoRating(rating: makanan.rating),
                    const SizedBox(height: 28),
                    Center(
                      child: Column(
                        children: [
                          GarisEmas(warna: skema.outlineVariant, lebar: 140),
                          const SizedBox(height: 14),
                          Text(
                            'Data dikumpulkan kelompok ACKM.\n'
                            'Harga & tempat dapat berubah.',
                            textAlign: TextAlign.center,
                            style: teks.bodySmall?.copyWith(
                              color: skema.onSurfaceVariant,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BilahAksi(makanan: makanan),
    );
  }
}

/// Baris meta: akar budaya dan kisaran harga, dipisah garis tegak tipis.
class _BarisMeta extends StatelessWidget {
  const _BarisMeta({required this.makanan});

  final Makanan makanan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.place_outlined, size: 17, color: skema.tertiary),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            makanan.asalUsul.akarBudaya,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: teks.labelMedium?.copyWith(color: skema.onSurfaceVariant),
          ),
        ),
        Container(
          width: 1,
          height: 28,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          color: skema.outlineVariant,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'KISARAN HARGA',
              style: AppTheme.eyebrow(context, warna: skema.onSurfaceVariant),
            ),
            const SizedBox(height: 3),
            Text(
              makanan.hargaRingkas,
              maxLines: 1,
              style: AppTheme.serif(
                teks.titleMedium,
                ukuran: 16,
                berat: FontWeight.w600,
                warna: skema.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// SliverAppBar dengan gambar besar yang mengecil saat di-scroll.
class _KepalaGambar extends StatelessWidget {
  const _KepalaGambar({
    required this.makanan,
    this.heroTag,
    required this.onBagikan,
  });

  final Makanan makanan;
  final Object? heroTag;
  final VoidCallback onBagikan;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 400,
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
          child: _TombolBulat(
            ikon: Icons.share_outlined,
            tooltip: 'Bagikan hidangan',
            onTap: onBagikan,
          ),
        ),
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
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    skema.scrim.withValues(alpha: 0.32),
                    Colors.transparent,
                    Colors.transparent,
                    skema.scrim.withValues(alpha: 0.5),
                  ],
                  stops: const [0, 0.3, 0.62, 1],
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
      color: skema.surface.withValues(alpha: 0.9),
      shape: CircleBorder(
        side: BorderSide(
          color: skema.outlineVariant.withValues(alpha: 0.8),
          width: 0.8,
        ),
      ),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(ikon, size: 21, color: skema.onSurface),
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
      color: skema.surface.withValues(alpha: 0.9),
      shape: CircleBorder(
        side: BorderSide(
          color: skema.outlineVariant.withValues(alpha: 0.8),
          width: 0.8,
        ),
      ),
      child: IconButton(
        tooltip: disukai ? 'Hapus dari favorit' : 'Simpan ke favorit',
        onPressed: () {
          HapticFeedback.selectionClick();
          favorit.toggleFavorit(nama);
        },
        icon: AnimatedSwitcher(
          duration: AppGerak.sedang,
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
            size: 21,
            color: disukai ? skema.primary : skema.onSurface,
          ),
        ),
      ),
    );
  }
}

/// Seksi jejak sejarah sebuah hidangan.
/// Asal-usul hidangan dalam bentuk lipatan.
///
/// Sengaja dibuat tertutup dan diletakkan paling bawah di layar detail.
/// Aplikasi ini katalog kuliner: yang pertama terlihat harus hidangannya,
/// bukan sejarahnya.
class _AsalUsulLipat extends StatefulWidget {
  const _AsalUsulLipat({required this.asalUsul});

  final AsalUsul asalUsul;

  @override
  State<_AsalUsulLipat> createState() => _AsalUsulLipatState();
}

class _AsalUsulLipatState extends State<_AsalUsulLipat> {
  bool _terbuka = false;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;
    final asalUsul = widget.asalUsul;

    return Material(
      color: Permukaan.baca(skema),
      borderRadius: AppRadius.kartuBulat,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _terbuka = !_terbuka),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: skema.tertiaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.history_edu_outlined,
                      size: 16,
                      color: skema.onTertiaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Asal-usul', style: teks.titleSmall),
                        const SizedBox(height: 1),
                        Text(
                          asalUsul.akarBudaya,
                          style: teks.bodySmall?.copyWith(
                            color: skema.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: _terbuka ? 0.5 : 0,
                    duration: AppGerak.cepat,
                    child: Icon(
                      Icons.expand_more,
                      size: 22,
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              AnimatedSize(
                duration: AppGerak.sedang,
                curve: Curves.easeOut,
                alignment: Alignment.topCenter,
                child: _terbuka
                    ? Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(asalUsul.narasi, style: teks.bodyMedium),
                            if (asalUsul.catatanPerdebatan != null) ...[
                              const SizedBox(height: 14),
                              Container(
                                padding: const EdgeInsets.fromLTRB(
                                  14,
                                  12,
                                  14,
                                  12,
                                ),
                                decoration: BoxDecoration(
                                  color: skema.surface,
                                  borderRadius: AppRadius.sedangBulat,
                                  border: Border(
                                    left: BorderSide(
                                      color: skema.tertiary,
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'ADA DUA VERSI',
                                      style: AppTheme.eyebrow(
                                        context,
                                        warna: skema.tertiary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      asalUsul.catatanPerdebatan!,
                                      style: teks.bodySmall?.copyWith(
                                        color: skema.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),
                            Text(
                              'SUMBER',
                              style: AppTheme.eyebrow(
                                context,
                                warna: skema.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 6),
                            for (final sumber in asalUsul.sumber)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 6,
                                        right: 8,
                                      ),
                                      child: Container(
                                        width: 3,
                                        height: 3,
                                        decoration: BoxDecoration(
                                          color: skema.tertiary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        '${sumber.judul}. ${sumber.penerbit}.',
                                        style: teks.bodySmall?.copyWith(
                                          color: skema.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Daftar varian hidangan, mis. kapal selam dan lenjer pada pempek.
///
/// Ditampilkan sebagai chip yang bisa digulir mendatar: jumlahnya bisa
/// tujuh, sedangkan lebar layar terbatas.
class _SeksiVarian extends StatelessWidget {
  const _SeksiVarian({required this.varian});

  final List<String> varian;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 0, 16),
      decoration: BoxDecoration(
        color: Permukaan.baca(skema),
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Row(
              children: [
                Expanded(
                  child: Text('Varian', style: teks.titleSmall),
                ),
                Text(
                  '${varian.length} jenis',
                  style: teks.labelSmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(right: 18),
            child: Row(
              children: [
                for (var i = 0; i < varian.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: skema.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: skema.outlineVariant, width: 0.9),
                    ),
                    child: Text(
                      varian[i],
                      style: teks.labelMedium?.copyWith(
                        color: skema.onSurface,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu "Bahan utama": ikon, judul kecil, isi.
class _KartuBahan extends StatelessWidget {
  const _KartuBahan({required this.bahan});

  final String bahan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Permukaan.baca(skema),
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: skema.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.grass,
              size: 17,
              color: skema.onSecondaryContainer,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bahan utama', style: teks.titleSmall),
                const SizedBox(height: 4),
                Text(
                  bahan,
                  style: teks.bodyMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu rekomendasi tempat, dengan tombol Buka di Maps.
class _SeksiTempat extends StatelessWidget {
  const _SeksiTempat({required this.tempat, required this.onBukaMaps});

  final String tempat;
  final VoidCallback onBukaMaps;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Permukaan.baca(skema),
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: skema.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.place_outlined,
                  size: 17,
                  color: skema.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text('Rekomendasi tempat', style: teks.titleSmall)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            tempat,
            style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: onBukaMaps,
            icon: const Icon(Icons.map_outlined, size: 18),
            label: const Text('Buka di Maps'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 46),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.panelBulat,
              ),
            ),
          ),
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
        RatingTampilan(rating: rating, iconSize: 19),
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
        onPressed: () {
          HapticFeedback.selectionClick();
          favorit.toggleFavorit(makanan.nama);
        },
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
