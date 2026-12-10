import 'package:flutter/material.dart';
import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/screens/detail_screen.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/app_brand.dart';
import 'package:kuliner_palembang/widgets/makanan_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppBrand(),
        centerTitle: false,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                '${daftarMakanan.length} hidangan khas untukmu jelajahi',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.teksSekunder,
                    ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = daftarMakanan[index];
                  return MakananCard(
                    makanan: item,
                    onTap: () => DetailScreen.buka(context, item),
                  );
                },
                childCount: daftarMakanan.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
