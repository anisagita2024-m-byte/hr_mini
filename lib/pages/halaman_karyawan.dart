import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/gaji.dart';
import '../logic/karyawan_notifier.dart';
import '../services/auth_service.dart';

class HalamanKaryawan extends StatelessWidget {
  const HalamanKaryawan({super.key});

  Future<void> _keluar(BuildContext context) async {
    await context.read<AuthService>().keluar();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacementNamed('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karyawan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.timer),
            onPressed: () => Navigator.pushNamed(context, '/jam'),
          ),
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () => _keluar(context),
          ),
        ],
      ),
      body: const Column(
        children: [
          _KolomCari(),
          Expanded(child: _DaftarKaryawan()),
        ],
      ),
    );
  }
}

class _KolomCari extends StatelessWidget {
  const _KolomCari();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        onChanged: (q) => context.read<KaryawanNotifier>().setSearch(q),
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: 'Cari nama karyawan',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

class _DaftarKaryawan extends StatelessWidget {
  const _DaftarKaryawan();

  @override
  Widget build(BuildContext context) {
    final daftar = context.watch<KaryawanNotifier>().daftarTerfilter;
    return ListView.builder(
      itemCount: daftar.length,
      itemExtent: 72,
      itemBuilder: (context, i) {
        final k = daftar[i];
        return ListTile(
          key: ValueKey(k.nik),
          leading: ClipOval(
            child: CachedNetworkImage(
              imageUrl: k.fotoUrl,
              width: 48,
              height: 48,
              memCacheWidth: 144,
              fit: BoxFit.cover,
              placeholder: (_, _) => const Icon(Icons.person),
              errorWidget: (_, _, _) => const Icon(Icons.person),
            ),
          ),
          title: Text(k.nama),
          subtitle: Text('${k.nik} · ${k.divisi}'),
          trailing: Text(formatRupiah(k.gajiPokok)),
        );
      },
    );
  }
}