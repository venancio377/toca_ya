// ============================================================
// LÓGICA DE NEGOCIO · RONDA 4 · textos de "cuánto falta"
// ============================================================
import 'estado.dart';

String _duracion(Duration d) {
  final h = d.inMinutes ~/ 60;
  final m = d.inMinutes % 60;
  if (h > 0 && m > 0) return '$h h $m min';
  if (h > 0) return '$h h';
  return '$m min';
}

String textoRestante(DateTime? proxima, DateTime ahora) {
  if (proxima == null) return '¡Ya toca!';
  if (ahora.isBefore(proxima)) {
    return 'Falta ${_duracion(proxima.difference(ahora))}';
  }
  final tarde = ahora.difference(proxima);
  if (tarde.inMinutes <= toleranciaMinutos) return '¡Ya toca!';
  return 'Atrasado por ${_duracion(tarde)}';
}
