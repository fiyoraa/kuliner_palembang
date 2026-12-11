import 'package:flutter/services.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/kondisi_kosong.dart';
import 'package:kuliner_palembang/widgets/item_muncul.dart';
import 'package:kuliner_palembang/widgets/makanan_list_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Pilihan pengurutan hasil pencarian.
enum Urutan { relevan, nama, rating }

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _semua = 'Semua';

  final _controller = TextEditingController();
  String _kataKunci = '';
  String _kategori = _semua;
  Urutan _urutan = Urutan.relevan;

  static final _kategoriTersedia = <String>[
    _semua,
    ...{for (final item in daftarMakanan) item.kategori},
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _adaFilter =>
      _kataKunci.trim().isNotEmpty ||
      _kategori != _semua ||
      _urutan != Urutan.relevan;

  List<Makanan> get _hasil {
    final q = _kataKunci.trim().toLowerCase();
    final hasil = daftarMakanan.where((m) {
      final cocokKata =
          q.isEmpty ||
          m.nama.toLowerCase().contains(q) ||
          m.bahanUtama.toLowerCase().contains(q) ||
          m.kategori.toLowerCase().contains(q);
      final cocokKategori = _kategori == _semua || m.kategori == _kategori;
      return cocokKata && cocokKategori;
    }).toList();

    switch (_urutan) {
      case Urutan.relevan:
        break;
      case Urutan.nama:
        hasil.sort((a, b) => a.nama.compareTo(b.nama));
      case Urutan.rating:
        hasil.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return hasil;
  }

  void _kosongkan() {
    _controller.clear();
    setState(() {
      _kataKunci = '';
      _kategori = _semua;
      _urutan = Urutan.relevan;
    });
  }

  /// Hanya menghapus kata kunci; kategori & urutan dibiarkan.
  void _hapusKataKunci() {
    _controller.clear();
    setState(() => _kataKunci = '');
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;
    final hasil = _hasil;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari Kuliner'),
        actions: [
          if (_adaFilter)
            IconButton(
              tooltip: 'Atur ulang filter',
              onPressed: _kosongkan,
              icon: const Icon(Icons.restart_alt),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
            child: SearchBar(
              controller: _controller,
              hintText: 'Cari nama atau bahan…',
              leading: Icon(
                Icons.search,
                size: 21,
                color: skema.onSurfaceVariant,
              ),
              trailing: [
                if (_kataKunci.isNotEmpty)
                  IconButton(
                    tooltip: 'Hapus pencarian',
                    onPressed: _hapusKataKunci,
                    icon: const Icon(Icons.close, size: 19),
                  ),
                _TombolUrut(
                  urutan: _urutan,
                  onPilih: (urutan) => setState(() => _urutan = urutan),
                ),
                const SizedBox(width: 4),
              ],
              onChanged: (value) => setState(() => _kataKunci = value),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _kategoriTersedia.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final label = _kategoriTersedia[index];
                return ChoiceChip(
                  label: Text(label),
                  selected: label == _kategori,
                  onSelected: (_) {
                    HapticFeedback.selectionClick();
                    setState(() => _kategori = label);
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
            child: Row(
              children: [
                Text(
                  'HASIL',
                  style: AppTheme.eyebrow(context, warna: skema.onSurfaceVariant),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(height: 1, color: skema.outlineVariant),
                ),
                const SizedBox(width: 10),
                Text(
                  hasil.isEmpty
                      ? 'Tidak ada'
                      : '${hasil.length} kuliner',
                  style: teks.labelMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? KondisiKosong(
                    ikon: Icons.search_off,
                    judul: 'Belum ketemu',
                    eyebrow: 'Tidak ada hasil',
                    pesan:
                        'Coba kata lain seperti "pempek" atau "pindang", '
                        'atau longgarkan filternya.',
                    labelAksi: 'Atur ulang pencarian',
                    ikonAksi: Icons.restart_alt,
                    onAksi: _kosongkan,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: hasil.length,
                    itemBuilder: (context, index) {
                      final item = hasil[index];
                      return ItemMuncul(
                        key: ValueKey(item.nama),
                        indeks: index,
                        child: MakananListTile(
                          makanan: item,
                          onTap: () => DetailScreen.buka(context, item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// Tombol menu untuk memilih urutan hasil.
class _TombolUrut extends StatelessWidget {
  const _TombolUrut({required this.urutan, required this.onPilih});

  final Urutan urutan;
  final ValueChanged<Urutan> onPilih;

  static const _label = {
    Urutan.relevan: 'Relevan',
    Urutan.nama: 'Nama A-Z',
    Urutan.rating: 'Rating tertinggi',
  };

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return PopupMenuButton<Urutan>(
      tooltip: 'Urutkan hasil',
      initialValue: urutan,
      onSelected: onPilih,
      icon: Icon(
        urutan == Urutan.relevan ? Icons.swap_vert : Icons.swap_vert_circle,
        size: 21,
        color: urutan == Urutan.relevan ? skema.onSurfaceVariant : skema.primary,
      ),
      itemBuilder: (context) => [
        for (final entry in _label.entries)
          CheckedPopupMenuItem<Urutan>(
            value: entry.key,
            checked: entry.key == urutan,
            child: Text(entry.value),
          ),
      ],
    );
  }
}
