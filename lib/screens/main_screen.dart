import 'package:kuliner_palembang/screens/favorit_screen.dart';
import 'package:kuliner_palembang/screens/home_screen.dart';
import 'package:kuliner_palembang/screens/profile_screen.dart';
import 'package:kuliner_palembang/screens/search_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Tab yang tersedia di navigasi bawah.
enum TabMenu { utama, cari, favorit, profil }

/// Kontrol perpindahan tab dari layar mana pun di bawah [MainScreen].
///
/// Dipakai agar widget seperti kolom pencarian di Home bisa berpindah ke
/// tab Cari tanpa harus menyalin state navigasi.
class TabNavigasi extends InheritedWidget {
  const TabNavigasi({
    super.key,
    required this.tabAktif,
    required this.pindahKe,
    required super.child,
  });

  final TabMenu tabAktif;
  final void Function(TabMenu tab) pindahKe;

  static TabNavigasi of(BuildContext context) {
    final navigasi = context.dependOnInheritedWidgetOfExactType<TabNavigasi>();
    assert(navigasi != null, 'TabNavigasi tidak ditemukan di atas widget ini');
    return navigasi!;
  }

  @override
  bool updateShouldNotify(TabNavigasi oldWidget) =>
      tabAktif != oldWidget.tabAktif;
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  TabMenu _tabAktif = TabMenu.utama;

  static const _layar = <Widget>[
    HomeScreen(),
    SearchScreen(),
    FavoritScreen(),
    ProfileScreen(),
  ];

  void _pindahKe(TabMenu tab) {
    if (_tabAktif == tab) return;
    setState(() => _tabAktif = tab);
  }

  @override
  Widget build(BuildContext context) {
    return TabNavigasi(
      tabAktif: _tabAktif,
      pindahKe: _pindahKe,
      child: Scaffold(
        body: IndexedStack(
          index: _tabAktif.index,
          children: _layar,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tabAktif.index,
          onDestinationSelected: (index) => _pindahKe(TabMenu.values[index]),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu_outlined),
              selectedIcon: Icon(Icons.restaurant_menu),
              label: 'Utama',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search),
              label: 'Cari',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_outline),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favorit',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
