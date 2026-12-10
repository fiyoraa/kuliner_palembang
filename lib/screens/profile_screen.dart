import 'package:flutter/material.dart';
import 'package:kuliner_palembang/providers/profil_provider.dart';
import 'package:kuliner_palembang/theme/app_theme.dart';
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
    final profil = context.read<ProfilProvider>();
    _nama.text = profil.nama;
    _email.text = profil.email;
    _telepon.text = profil.telepon;
    _controllerSudahDiisi = true;
  }

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _telepon.dispose();
    super.dispose();
  }

  void _mulaiEdit() {
    final profil = context.read<ProfilProvider>();
    _nama.text = profil.nama;
    _email.text = profil.email;
    _telepon.text = profil.telepon;
    setState(() => _sedangEdit = true);
  }

  void _batalEdit() {
    final profil = context.read<ProfilProvider>();
    _nama.text = profil.nama;
    _email.text = profil.email;
    _telepon.text = profil.telepon;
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
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil disimpan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profil = context.watch<ProfilProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.navy.withValues(alpha: 0.12),
              child: const Icon(Icons.person, size: 48, color: AppColors.navy),
            ),
          ),
          const SizedBox(height: 24),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nama,
                  readOnly: !_sedangEdit,
                  decoration: const InputDecoration(labelText: 'Nama'),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Nama wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _email,
                  readOnly: !_sedangEdit,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!v.contains('@')) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _telepon,
                  readOnly: !_sedangEdit,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'No. HP'),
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
              if (_sedangEdit)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _batalEdit,
                    child: const Text('Batal'),
                  ),
                ),
              if (_sedangEdit) const SizedBox(width: 12),
              Expanded(
                flex: _sedangEdit ? 1 : 1,
                child: FilledButton(
                  onPressed: _sedangEdit ? _simpan : _mulaiEdit,
                  child: Text(_sedangEdit ? 'Simpan' : 'Edit Profil'),
                ),
              ),
            ],
          ),
          if (!_sedangEdit) ...[
            const SizedBox(height: 12),
            Text(
              'Tersimpan: ${profil.nama}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
