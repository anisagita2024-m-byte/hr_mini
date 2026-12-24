import 'dart:async';
import 'package:flutter/material.dart';

class HalamanJam extends StatefulWidget {
  const HalamanJam({super.key});

  @override
  State<HalamanJam> createState() => _HalamanJamState();
}

class _HalamanJamState extends State<HalamanJam> {
  late final Timer _timer;
  DateTime _sekarang = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _sekarang = DateTime.now());
    });
    // BUG: dispose() tidak membatalkan _timer.
  }

   @override
   void dispose() {
     _timer.cancel();
    super.dispose();
 }

  @override
  Widget build(BuildContext context) {
    final t = _sekarang;
    final jam = '${t.hour}'.padLeft(2, '0');
    final menit = '${t.minute}'.padLeft(2, '0');
    final detik = '${t.second}'.padLeft(2, '0');
    return Scaffold(
      appBar: AppBar(title: const Text('Jam')),
      body: Center(
        child: RepaintBoundary(
          child: Text(
            '$jam:$menit:$detik',
            style: const TextStyle(fontSize: 48),
          ),
        ),
      ),
    );
  }
}