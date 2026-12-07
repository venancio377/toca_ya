// ============================================================
// LÓGICA DE NEGOCIO · RONDA 3 · registrar una toma
// ============================================================
import 'estado.dart';
import 'modelos.dart';

List<DateTime> tomasDelDia(List<DateTime> tomas, DateTime dia) => tomas
    .where((t) => t.year == dia.year && t.month == dia.month && t.day == dia.day)
    .toList();

enum ResultadoRegistro { ok, antesDeTiempo, limiteAlcanzado }

/// Primero se revisa el límite diario (bloquea); después si es muy pronto
/// (solo avisa, la persona decide).
ResultadoRegistro evaluarRegistro(
    Recordatorio r, List<DateTime> tomas, DateTime ahora) {
  if (tomasDelDia(tomas, ahora).length >= r.maxPorDia) {
    return ResultadoRegistro.limiteAlcanzado;
  }
  if (estadoDe(r, tomas, ahora) == EstadoToma.faltaTiempo) {
    return ResultadoRegistro.antesDeTiempo;
  }
  return ResultadoRegistro.ok;
}
