import 'package:flutter/services.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/data/makanan_hari_ini.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/app_brand.dart';
import 'package:kuliner_palembang/widgets/item_muncul.dart';
import 'package:kuliner_palembang/widgets/kartu_songket.dart';
import 'package:kuliner_palembang/widgets/makanan_card.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
import 'package:kuliner_palembang/widgets/ornamen.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _semua = 'Semua';

  late String _kategoriAktif = _semua;

  static final _kategori = <String>[
    _semua,
    ...{for (final item in daftarMakanan) item.kategori},
  ];

  List<Makanan> get _daftar {
    if (_kategoriAktif == _semua) return daftarMakanan;
    return daftarMakanan
        .where((m) => m.kategori == _kategoriAktif)
        .toList(growable: false);
  }

  /// Sapaan mengikuti jam perangkat, bukan selalu "sore".
  String get _sapaan {
    final jam = DateTime.now().hour;
    if (jam < 11) return 'Selamat pagi';
    if (jam < 15) return 'Selamat siang';
    if (jam < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;
    final daftar = _daftar;
    final hariIni = makananHariIni();

    return Scaffold(
      appBar: AppBar(
        title: const AppBrand(),
        actions: [
          IconButton(
            tooltip: 'Buka pencarian',
            onPressed: () => TabNavigasi.of(context).pindahKe(TabMenu.cari),
            icon: const Icon(Icons.search),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _sapaan.toUpperCase(),
                    style: AppTheme.eyebrow(context, warna: skema.primary),
                  ),
                  const SizedBox(height: 10),
                  Text('Mau cari kuliner apa?', style: teks.headlineLarge),
                  const SizedBox(height: 6),
                  Text(
                    '${daftarMakanan.length} hidangan khas, dari pempek sampai '
                    'kue warisan.',
                    style: teks.bodyMedium?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 22),
                  _BilahPencarian(
                    onTap: () => TabNavigasi.of(context).pindahKe(TabMenu.cari),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, AppJarak.blok, 20, 0),
              child: _KartuHariIni(makanan: hariIni),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, AppJarak.blok, 20, 0),
              child: JudulSeksi(
                eyebrow: 'Jelajahi katalog',
                judul: 'Telusuri menurut jenis',
                jarakBawah: 0,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: AppJarak.sedang),
              child: SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _kategori.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final label = _kategori[index];
                    return ChoiceChip(
                      label: Text(label),
                      selected: label == _kategoriAktif,
                      onSelected: (_) {
                        HapticFeedback.selectionClick();
                        setState(() => _kategoriAktif = label);
                      },
                    );
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, AppJarak.besar, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _kategoriAktif == _semua
                          ? 'Semua hidangan'
                          : _kategoriAktif,
                      style: teks.titleMedium,
                    ),
                  ),
                  Text(
                    '${daftar.length} hidangan',
                    style: teks.labelMedium?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, AppJarak.blok),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.69,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = daftar[index];
                return ItemMuncul(
                  // Kunci per kategori agar animasi ulang saat filter ganti.
                  key: ValueKey('$_kategoriAktif-${item.nama}'),
                  indeks: index,
                  child: MakananCard(
                    makanan: item,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      DetailScreen.buka(context, item);
                    },
                  ),
                );
              }, childCount: daftar.length),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kolom pencarian yang membuka tab Cari.
///
/// Sengaja berbentuk bidang datar bergaris tipis, bukan pil penuh: mengikuti
/// bahasa kartu di aplikasi ini, dan terlihat seperti kolom katalog, bukan
/// tombol.
class _BilahPencarian extends StatelessWidget {
  const _BilahPencarian({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: 'Cari kuliner',
      child: Material(
        color: skema.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.sedangBulat,
          side: Permukaan.tepi(skema),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(
              children: [
                Icon(Icons.search, size: 21, color: skema.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Cari pempek, tekwan, kue…',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: teks.bodyMedium?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: skema.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: skema.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Kartu besar "Makanan Hari Ini", berganti setiap hari menurut tanggal.
class _KartuHariIni extends StatelessWidget {
  const _KartuHariIni({required this.makanan});

  final Makanan makanan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    const tagHero = 'gambar-hari-ini';

    // Ukuran teks sistem bisa naik sampai 200%. Tinggi kartu ikut naik agar
    // judul serif dua baris + label tetap muat.
    final skalaTeks = MediaQuery.textScalerOf(context).scale(14) / 14;
    final tinggi = 232 + (skalaTeks.clamp(1.0, 2.0) - 1) * 100;

    return KartuSongket(
      radius: AppRadius.panel,
      padding: 7,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.panel - 7),
        child: Material(
          color: AppColors.marunGelap,
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              DetailScreen.buka(context, makanan, heroTag: tagHero);
            },
            child: SizedBox(
              height: tinggi,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  MakananGambar(
                    gambar: makanan.gambar,
                    heroTag: tagHero,
                    cacheWidth: 900,
                  ),
                  // Dua lapis gelap: bawah untuk teks, kiri untuk menjaga
                  // foto tetap terang di sisi kanan.
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x66000000),
                          Color(0x00000000),
                          Color(0x99000000),
                          Color(0xE6000000),
                        ],
                        stops: [0, 0.3, 0.68, 1],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            // Expanded + Align: label tetap selebar isinya,
                            // tapi boleh menyusut saat ukuran teks sistem
                            // diperbesar. Tanpa itu tombol panah terdorong
                            // keluar kartu di layar 320dp.
                            const Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Lencana(
                                  'Sorotan hari ini',
                                  gaya: GayaLencana.emas,
                                  ikon: Icons.auto_awesome,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _TandaPanahBulat(
                              onTap: () => DetailScreen.buka(
                                context,
                                makanan,
                                heroTag: tagHero,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              makanan.kategori.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.eyebrow(
                                context,
                                warna: AppColors.emasTerang,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              makanan.nama,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.serif(
                                teks.headlineLarge,
                                ukuran: 30,
                                berat: FontWeight.w500,
                                tinggi: 1.12,
                                spasi: -0.4,
                                warna: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Icon(
                                  Icons.payments_outlined,
                                  size: 15,
                                  color: Color(0xD9FFFFFF),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    makanan.hargaRingkas,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: teks.labelMedium?.copyWith(
                                      color: Colors.white.withValues(alpha: 0.92),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TandaPanahBulat extends StatelessWidget {
  const _TandaPanahBulat({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.16),
      shape: const CircleBorder(
        side: BorderSide(color: Color(0x66FFFFFF), width: 0.8),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 36,
          height: 36,
          child: Icon(Icons.arrow_outward, size: 17, color: Colors.white),
        ),
      ),
    );
  }
}
