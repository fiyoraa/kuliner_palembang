import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/data/makanan_hari_ini.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/app_brand.dart';
import 'package:kuliner_palembang/widgets/item_muncul.dart';
import 'package:kuliner_palembang/widgets/makanan_card.dart';
import 'package:kuliner_palembang/widgets/makanan_gambar.dart';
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
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_sapaan, selamat makan',
                    style: teks.bodyMedium?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text('Mau cari kuliner apa?', style: teks.headlineSmall),
                  const SizedBox(height: 16),
                  _BilahPencarian(
                    onTap: () =>
                        TabNavigasi.of(context).pindahKe(TabMenu.cari),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
              child: _KartuHariIni(makanan: hariIni),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 22, 0, 4),
              child: SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _kategori.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final label = _kategori[index];
                    return ChoiceChip(
                      label: Text(label),
                      selected: label == _kategoriAktif,
                      onSelected: (_) =>
                          setState(() => _kategoriAktif = label),
                    );
                  },
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
                    style: teks.bodySmall?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = daftar[index];
                  return ItemMuncul(
                    // Kunci per kategori agar animasi ulang saat filter ganti.
                    key: ValueKey('$_kategoriAktif-${item.nama}'),
                    indeks: index,
                    child: MakananCard(
                      makanan: item,
                      onTap: () => DetailScreen.buka(context, item),
                    ),
                  );
                },
                childCount: daftar.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kolom pencarian bentuk pil yang membuka tab Cari.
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
        color: skema.surfaceContainerHigh,
        borderRadius: AppRadius.panelBulat,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.panelBulat,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            child: Row(
              children: [
                Icon(Icons.search, size: 22, color: skema.onSurfaceVariant),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Kartu besar "Makanan Hari Ini" — berganti setiap hari menurut tanggal.
class _KartuHariIni extends StatelessWidget {
  const _KartuHariIni({required this.makanan});

  final Makanan makanan;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    const tagHero = 'gambar-hari-ini';

    // Ukuran teks sistem bisa naik sampai 200%. Tanpa tambahan tinggi,
    // judul dua baris + label kategori akan melampaui kartu 190dp.
    final skalaTeks = MediaQuery.textScalerOf(context).scale(14) / 14;
    final tinggi = 190 + (skalaTeks.clamp(1.0, 2.0) - 1) * 80;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => DetailScreen.buka(
          context,
          makanan,
          heroTag: tagHero,
        ),
        child: SizedBox(
          height: tinggi,
          child: Stack(
            fit: StackFit.expand,
            children: [
              MakananGambar(
                gambar: makanan.gambar,
                // Tag berbeda dari kartu di grid agar Hero tetap unik,
                // DetailScreen memakai 'gambar-<nama>' untuk kartu grid.
                heroTag: tagHero,
                cacheWidth: 800,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Color(0x00000000), Color(0xD9000000)],
                    stops: [0.15, 1],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.kuning,
                          borderRadius: AppRadius.kecilBulat,
                        ),
                        child: Text(
                          'MAKANAN HARI INI',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: teks.labelSmall?.copyWith(
                            color: AppColors.tinta,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ),
                    // Lebar mengikuti layar (maks 260) alih-alih 200 tetap,
                    // supaya judul panjang tidak terpotong di layar sempit.
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth:
                            (MediaQuery.sizeOf(context).width * 0.62)
                                .clamp(160, 260),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            makanan.nama,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: teks.headlineSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            makanan.kategori,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: teks.labelMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.95),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
