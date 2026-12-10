import 'package:kuliner_palembang/data/daftar_makanan.dart';
import 'package:kuliner_palembang/providers/favorit_provider.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/providers/tema_provider.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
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
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil berhasil disimpan')),
    );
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
              child: TextButton(
                onPressed: _mulaiEdit,
                child: const Text('Edit'),
              ),
            ),
        ],
      ),
      body: ListView(
        key: const Key('daftar-profil'),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: skema.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    inisial,
                    style: teks.headlineMedium?.copyWith(
                      color: skema.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  profil.nama,
                  textAlign: TextAlign.center,
                  style: teks.titleLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  profil.email,
                  textAlign: TextAlign.center,
                  style: teks.bodySmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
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
          const SizedBox(height: 28),
          Text(
            _sedangEdit ? 'Ubah data diri' : 'Data diri',
            style: teks.titleMedium,
          ),
          const SizedBox(height: 12),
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
        color: skema.surfaceContainerLow,
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.brightness_6_outlined, size: 22, color: skema.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tampilan', style: teks.titleMedium),
                    Text(
                      'Pilih terang, gelap, atau ikuti pengaturan HP.',
                      style: teks.bodySmall?.copyWith(
                        color: skema.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                icon: Icon(Icons.brightness_auto_outlined, size: 18),
                label: Text('Sistem'),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: Icon(Icons.light_mode_outlined, size: 18),
                label: Text('Terang'),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: Icon(Icons.dark_mode_outlined, size: 18),
                label: Text('Gelap'),
              ),
            ],
            selected: {tema.mode},
            onSelectionChanged: (pilihan) => tema.ubah(pilihan.first),
          ),
        ],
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
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      decoration: BoxDecoration(
        color: skema.surfaceContainerLow,
        borderRadius: AppRadius.kartuBulat,
      ),
      child: Row(
        children: [
          Icon(ikon, size: 22, color: skema.primary),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(nilai, style: teks.titleLarge),
              Text(
                label,
                style: teks.bodySmall?.copyWith(
                  color: skema.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
