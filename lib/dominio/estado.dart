// ============================================================
// LÓGICA DE NEGOCIO · RONDA 2 · estado de la toma
// ============================================================
import 'horarios.dart';
import 'modelos.dart';

enum EstadoToma { faltaTiempo, yaToca, atrasado }

/// Minutos de tolerancia después de la hora para seguir en "ya toca".
const int toleranciaMinutos = 30;

EstadoToma estadoDe(Recordatorio r, List<DateTime> tomas, DateTime ahora) {
  if (tomas.isEmpty) return EstadoToma.yaToca;
  final ultima = tomas.reduce((a, b) => a.isAfter(b) ? a : b);
  final proxima = proximaToma(ultima, r.intervaloHoras)!;
  if (ahora.isBefore(proxima)) return EstadoToma.faltaTiempo;
  final limite = proxima.add(const Duration(minutes: toleranciaMinutos));
  if (!ahora.isAfter(limite)) return EstadoToma.yaToca;
  return EstadoToma.atrasado;
}
