// ============================================================
// PUNTO DE ENTRADA · arranca la app y refresca la pantalla cada minuto
// ============================================================
import 'dart:async';

import 'package:flutter/material.dart';

import 'dominio/reloj.dart';
import 'presentacion/pantalla_toca_ya.dart';
import 'presentacion/toca_ya_viewmodel.dart';

void main() => runApp(const TocaYaApp());

class TocaYaApp extends StatefulWidget {
  const TocaYaApp({super.key});

  @override
  State<TocaYaApp> createState() => _TocaYaAppState();
}

class _TocaYaAppState extends State<TocaYaApp> {
  final _vm = TocaYaViewModel(RelojReal());
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _vm.refrescar());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Toca Ya',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: PantallaTocaYa(vm: _vm),
      );
}
