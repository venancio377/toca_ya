// ============================================================
// LÓGICA DE NEGOCIO · RONDA 5 · racha de días completos
// ============================================================
import 'modelos.dart';
import 'registro.dart';

int tomasEsperadasPorDia(Recordatorio r) {
  final porIntervalo = 24 ~/ r.intervaloHoras;
  return porIntervalo < r.maxPorDia ? porIntervalo : r.maxPorDia;
}

bool _diaCompleto(Recordatorio r, List<DateTime> tomas, DateTime dia) =>
    tomasDelDia(tomas, dia).length >= tomasEsperadasPorDia(r);

/// Días seguidos con todas las tomas. Si hoy aún no se completa,
/// no rompe la racha: se cuenta desde ayer.
int racha(Recordatorio r, List<DateTime> tomas, DateTime hoy) {
  var dia = DateTime(hoy.year, hoy.month, hoy.day);
  if (!_diaCompleto(r, tomas, dia)) {
    dia = DateTime(dia.year, dia.month, dia.day - 1);
  }
  var cuenta = 0;
  while (_diaCompleto(r, tomas, dia)) {
    cuenta++;
    dia = DateTime(dia.year, dia.month, dia.day - 1);
  }
  return cuenta;
}
