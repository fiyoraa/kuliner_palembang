import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/providers/tema_provider.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
import 'package:kuliner_palembang/widgets/app_brand.dart';
import 'package:kuliner_palembang/widgets/ornamen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _email;
  late final TextEditingController _telepon;
  bool _sedangEdit = false;
  bool _controllerSudahDiisi = false;

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController();
    _email = TextEditingController();
    _telepon = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controllerSudahDiisi) return;
    _isiDariProfil();
    _controllerSudahDiisi = true;
  }

  void _isiDariProfil() {
    final profil = context.read<ProfilProvider>();
    _nama.text = profil.nama;
    _email.text = profil.email;
    _telepon.text = profil.telepon;
  }

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _telepon.dispose();
    super.dispose();
  }

  void _mulaiEdit() {
    _isiDariProfil();
    setState(() => _sedangEdit = true);
  }

  void _batalEdit() {
    _isiDariProfil();
    setState(() => _sedangEdit = false);
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    await context.read<ProfilProvider>().simpan(
      nama: _nama.text.trim(),
      email: _email.text.trim(),
      telepon: _telepon.text.trim(),
    );
    if (!mounted) return;
    setState(() => _sedangEdit = false);
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profil berhasil disimpan')));
  }

  @override
  Widget build(BuildContext context) {
    final profil = context.watch<ProfilProvider>();
    final favorit = context.watch<FavoritProvider>();
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;
    final inisial = _inisial(profil.nama);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          if (!_sedangEdit)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                onPressed: _mulaiEdit,
                icon: const Icon(Icons.edit_outlined, size: 17),
                label: const Text('Edit'),
              ),
            ),
        ],
      ),
      body: ListView(
        key: const Key('daftar-profil'),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Center(
            child: Column(
              children: [
                MonogramBesar(inisial: inisial),
                const SizedBox(height: 18),
                Text(
                  profil.nama,
                  textAlign: TextAlign.center,
                  style: AppTheme.serif(
                    teks.headlineSmall,
                    ukuran: 25,
                    berat: FontWeight.w500,
                    spasi: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  profil.email,
                  textAlign: TextAlign.center,
                  style: teks.bodySmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                GarisEmas(lebar: 120, warna: skema.tertiary.withValues(alpha: 0.55)),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: _KartuStatistik(
                  ikon: Icons.favorite,
                  nilai: '${favorit.daftarFavorit.length}',
                  label: 'Favorit',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuStatistik(
                  ikon: Icons.restaurant_menu,
                  nilai: '${daftarMakanan.length}',
                  label: 'Hidangan',
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const _KartuTema(),
          const SizedBox(height: 32),
          Row(
            children: [
              Text(
                _sedangEdit ? 'Ubah data diri' : 'Data diri',
                style: teks.titleMedium,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(height: 1, color: skema.outlineVariant),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nama,
                  readOnly: !_sedangEdit,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Nama wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _email,
                  readOnly: !_sedangEdit,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.alternate_email),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!v.contains('@') || !v.contains('.')) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _telepon,
                  readOnly: !_sedangEdit,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'No. HP',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'No. HP wajib diisi';
                    }
                    final digit = RegExp(r'^[0-9+\-\s]{8,}$');
                    if (!digit.hasMatch(v.trim())) {
                      return 'No. HP minimal 8 digit angka';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (_sedangEdit) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: _batalEdit,
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton.icon(
                  onPressed: _sedangEdit ? _simpan : _mulaiEdit,
                  icon: Icon(
                    _sedangEdit ? Icons.check : Icons.edit_outlined,
                    size: 20,
                  ),
                  label: Text(_sedangEdit ? 'Simpan' : 'Edit Profil'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _inisial(String nama) {
    final bagian = nama
        .trim()
        .split(RegExp(r'\s+'))
        .where((k) => k.isNotEmpty)
        .toList();
    if (bagian.isEmpty) return '?';
    if (bagian.length == 1) {
      return bagian.first.characters.first.toUpperCase();
    }
    return (bagian.first.characters.first + bagian[1].characters.first)
        .toUpperCase();
  }
}

/// Pemilih tema: ikut sistem, selalu terang, atau selalu gelap.
class _KartuTema extends StatelessWidget {
  const _KartuTema();

  @override
  Widget build(BuildContext context) {
    final tema = context.watch<TemaProvider>();
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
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
                  color: skema.tertiaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.brightness_6_outlined,
                  size: 17,
                  color: skema.onTertiaryContainer,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tampilan', style: teks.titleMedium),
                    const SizedBox(height: 1),
                    Text(
                      'Terang, gelap, atau ikuti pengaturan HP.',
                      style: teks.bodySmall?.copyWith(
                        color: skema.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Tiga ubin sejajar, bukan SegmentedButton: label 14px tebal yang
          // berdesakan dalam satu baris sempit terasa penuh dan sulit dibaca.
          Row(
            children: [
              Expanded(
                child: _PilihanTema(
                  ikon: Icons.brightness_auto_outlined,
                  label: 'Sistem',
                  aktif: tema.mode == ThemeMode.system,
                  onTap: () => tema.ubah(ThemeMode.system),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PilihanTema(
                  ikon: Icons.light_mode_outlined,
                  label: 'Terang',
                  aktif: tema.mode == ThemeMode.light,
                  onTap: () => tema.ubah(ThemeMode.light),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PilihanTema(
                  ikon: Icons.dark_mode_outlined,
                  label: 'Gelap',
                  aktif: tema.mode == ThemeMode.dark,
                  onTap: () => tema.ubah(ThemeMode.dark),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Satu pilihan tema berbentuk ubin: ikon di atas, label kecil di bawah.
///
/// Tingginya tetap di atas 48dp agar tetap nyaman disentuh, dan lebarnya
/// dibagi rata sehingga ketiganya tidak pernah berdesakan.
class _PilihanTema extends StatelessWidget {
  const _PilihanTema({
    required this.ikon,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  final IconData ikon;
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;
    final warnaIsi = aktif ? skema.onPrimaryContainer : skema.onSurfaceVariant;

    return Semantics(
      selected: aktif,
      child: Material(
        color: Colors.transparent,
        borderRadius: AppRadius.sedangBulat,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.sedangBulat,
          child: AnimatedContainer(
            duration: AppGerak.cepat,
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
            decoration: BoxDecoration(
              color: aktif
                  ? skema.primaryContainer
                  : skema.surfaceContainerHighest.withValues(alpha: 0.6),
              borderRadius: AppRadius.sedangBulat,
              // Garis transparan saat tidak aktif: ketebalan tetap sama,
              // jadi ubin tidak bergeser saat dipilih.
              border: Border.all(
                color: aktif ? skema.primary : Colors.transparent,
                width: 1.3,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(ikon, size: 18, color: warnaIsi),
                const SizedBox(height: 4),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: teks.labelSmall?.copyWith(
                    color: warnaIsi,
                    fontWeight: aktif ? FontWeight.w600 : FontWeight.w500,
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

class _KartuStatistik extends StatelessWidget {
  const _KartuStatistik({
    required this.ikon,
    required this.nilai,
    required this.label,
  });

  final IconData ikon;
  final String nilai;
  final String label;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Permukaan.baca(skema),
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 18, color: skema.tertiary),
          const SizedBox(height: 10),
          // Expanded wajib: tanpa itu teks yang melebar (mis. "Hidangan" saat
          // ukuran teks sistem diperbesar) mendorong ubin melebihi lebarnya.
          Text(
            nilai,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.serif(
              teks.headlineSmall,
              ukuran: 26,
              berat: FontWeight.w500,
              warna: skema.onSurface,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
