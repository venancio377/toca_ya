// ============================================================
// VIEWMODEL · RONDA 6 · une la lógica con la pantalla
// ============================================================
import 'package:flutter/foundation.dart';

import '../dominio/estado.dart';
import '../dominio/horarios.dart';
import '../dominio/modelos.dart';
import '../dominio/racha.dart';
import '../dominio/registro.dart';
import '../dominio/reloj.dart';
import '../dominio/textos.dart';

class TocaYaViewModel extends ChangeNotifier {
  TocaYaViewModel(this._reloj);

  final Reloj _reloj;
  final List<Recordatorio> recordatorios = [];
  final Map<String, List<DateTime>> _tomas = {};
  String? aviso; // mensaje para mostrar en pantalla

  void agregar(Recordatorio r) {
    recordatorios.add(r);
    _tomas[r.nombre] = [];
    notifyListeners();
  }

  List<DateTime> tomasDe(Recordatorio r) => _tomas[r.nombre] ?? [];

  void registrarToma(Recordatorio r) {
    final res = evaluarRegistro(r, tomasDe(r), _reloj.ahora());
    switch (res) {
      case ResultadoRegistro.limiteAlcanzado:
        aviso = 'Ya llegaste al límite de hoy para ${r.nombre}';
        notifyListeners();
        return;
      case ResultadoRegistro.antesDeTiempo:
        aviso = 'Aún es pronto para ${r.nombre}, pero quedó registrada';
        break;
      case ResultadoRegistro.ok:
        aviso = null;
        break;
    }
    _tomas[r.nombre]!.add(_reloj.ahora());
    notifyListeners();
  }

  EstadoToma estado(Recordatorio r) =>
      estadoDe(r, tomasDe(r), _reloj.ahora());

  String textoDe(Recordatorio r) {
    final t = tomasDe(r);
    final ultima = t.isEmpty ? null : t.reduce((a, b) => a.isAfter(b) ? a : b);
    return textoRestante(proximaToma(ultima, r.intervaloHoras), _reloj.ahora());
  }

  int rachaDe(Recordatorio r) => racha(r, tomasDe(r), _reloj.ahora());

  /// Se llama cada minuto desde main.dart para que el texto se actualice.
  void refrescar() => notifyListeners();
}
