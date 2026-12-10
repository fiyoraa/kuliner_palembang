import 'package:flutter/material.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/widgets/makanan_list_tile.dart';
import 'package:provider/provider.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final daftar = favorit.daftarFavorit;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: daftar.isEmpty
          ? const Center(
              child: Text('Belum ada favorit.\nTekan ikon hati di layar detail.'),
            )
          : ListView.builder(
              itemCount: daftar.length,
              itemBuilder: (context, index) {
                final item = daftar[index];
                return MakananListTile(
                  makanan: item,
                  onTap: () => DetailScreen.buka(context, item),
                );
              },
            ),
    );
  }
}
