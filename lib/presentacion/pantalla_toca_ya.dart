// ============================================================
// PANTALLA (UI) · RONDA 6 · solo dibuja, la lógica está en el ViewModel
// ============================================================
import 'package:flutter/material.dart';

import '../dominio/estado.dart';
import '../dominio/modelos.dart';
import 'toca_ya_viewmodel.dart';

class PantallaTocaYa extends StatefulWidget {
  const PantallaTocaYa({super.key, required this.vm});
  final TocaYaViewModel vm;

  @override
  State<PantallaTocaYa> createState() => _PantallaTocaYaState();
}

class _PantallaTocaYaState extends State<PantallaTocaYa> {
  final _nombre = TextEditingController();
  final _horas = TextEditingController();

  String _icono(EstadoToma e) => switch (e) {
        EstadoToma.faltaTiempo => '🟢',
        EstadoToma.yaToca => '🟡',
        EstadoToma.atrasado => '🔴',
      };

  void _agregar() {
    final nombre = _nombre.text.trim();
    final horas = int.tryParse(_horas.text.trim());
    if (nombre.isEmpty || horas == null || horas <= 0) return;
    widget.vm.agregar(Recordatorio(
      nombre: nombre,
      intervaloHoras: horas,
      maxPorDia: 24 ~/ horas < 1 ? 1 : 24 ~/ horas,
    ));
    _nombre.clear();
    _horas.clear();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    return Scaffold(
      appBar: AppBar(title: const Text('Toca Ya')),
      body: ListenableBuilder(
        listenable: vm,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  key: const Key('campo_nombre'),
                  controller: _nombre,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 90,
                child: TextField(
                  key: const Key('campo_horas'),
                  controller: _horas,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Cada (h)'),
                ),
              ),
              IconButton(
                key: const Key('boton_agregar'),
                icon: const Icon(Icons.add_circle),
                onPressed: _agregar,
              ),
            ]),
            if (vm.aviso != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(vm.aviso!,
                    style: const TextStyle(color: Colors.deepOrange)),
              ),
            const SizedBox(height: 12),
            if (vm.recordatorios.isEmpty) const Text('Aún no hay recordatorios'),
            for (final r in vm.recordatorios)
              Card(
                child: ListTile(
                  title: Text('${_icono(vm.estado(r))} ${r.nombre}'),
                  subtitle: Text(
                      '${vm.textoDe(r)} · racha: ${vm.rachaDe(r)} días'),
                  trailing: FilledButton(
                    key: Key('tome_${r.nombre}'),
                    onPressed: () => vm.registrarToma(r),
                    child: const Text('Ya la tomé'),
                  ),
                ),
              ),
            const SizedBox(height: 24),
            const Center(
              child: Text('Autor: Jonathan Venancio Aguilar Hernandez',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}
