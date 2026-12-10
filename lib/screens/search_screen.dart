import 'package:flutter/material.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/models/makanan.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/widgets/makanan_list_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _kataKunci = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Makanan> get _hasil {
    if (_kataKunci.trim().isEmpty) {
      return daftarMakanan;
    }
    final q = _kataKunci.toLowerCase();
    return daftarMakanan
        .where((m) => m.nama.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasil;
    final sedangCari = _kataKunci.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Cari Kuliner')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Cari berdasarkan nama...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => _kataKunci = value),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                sedangCari
                    ? '${hasil.length} hasil ditemukan'
                    : 'Menampilkan ${hasil.length} kuliner',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? Center(
                    child: Text(
                      'Tidak ditemukan',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  )
                : ListView.builder(
                    itemCount: hasil.length,
                    itemBuilder: (context, index) {
                      final item = hasil[index];
                      return MakananListTile(
                        makanan: item,
                        onTap: () => DetailScreen.buka(context, item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
