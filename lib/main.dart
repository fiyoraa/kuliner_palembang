import 'package:material_ui/material_ui.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/providers/tema_provider.dart';
import 'package:kuliner_palembang/screens/main_screen.dart';
import 'package:kuliner_palembang/services/storage_service.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = StorageService();
  await storage.init();

  final favoritProvider = FavoritProvider(storage);
  final profilProvider = ProfilProvider(storage);
  final temaProvider = TemaProvider(storage);
  await favoritProvider.muat();
  await profilProvider.muat();
  await temaProvider.muat();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: favoritProvider),
        ChangeNotifierProvider.value(value: profilProvider),
        ChangeNotifierProvider.value(value: temaProvider),
      ],
      child: const KulinerPalembangApp(),
    ),
  );
}

class KulinerPalembangApp extends StatelessWidget {
  const KulinerPalembangApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = context.watch<TemaProvider>();

    return MaterialApp(
      title: 'Kuliner Palembang',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: tema.mode,
      home: const MainScreen(),
    );
  }
}
