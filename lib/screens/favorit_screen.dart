import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/widgets/kondisi_kosong.dart';
import 'package:kuliner_palembang/widgets/item_muncul.dart';
import 'package:kuliner_palembang/widgets/makanan_list_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final daftar = favorit.daftarFavorit;
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorit'),
        actions: [
          if (daftar.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: skema.primaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${daftar.length}',
                    style: teks.labelMedium?.copyWith(
                      color: skema.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: daftar.isEmpty
          ? KondisiKosong(
              ikon: Icons.favorite_border,
              judul: 'Favoritmu masih kosong',
              eyebrow: 'Belum ada simpanan',
              pesan:
                  'Ketuk ikon hati di halaman detail untuk menyimpan '
                  'kuliner yang ingin kamu coba nanti.',
              labelAksi: 'Jelajahi kuliner',
              ikonAksi: Icons.explore_outlined,
              onAksi: () => TabNavigasi.of(context).pindahKe(TabMenu.utama),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(0, 10, 0, 24),
              itemCount: daftar.length,
              itemBuilder: (context, index) {
                final item = daftar[index];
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
    );
  }
}
