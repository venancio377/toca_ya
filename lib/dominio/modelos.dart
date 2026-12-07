// ============================================================
// MODELO · Recordatorio
// ============================================================

class Recordatorio {
  const Recordatorio({
    required this.nombre,
    required this.intervaloHoras,
    this.maxPorDia = 24,
    this.conComida = false,
  });

  final String nombre;
  final int intervaloHoras; // cada cuántas horas toca
  final int maxPorDia; // tope de tomas en un día
  final bool conComida; // solo informativo
}
