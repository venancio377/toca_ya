// ============================================================
// LÓGICA DE NEGOCIO · RONDA 1 · próxima toma
// (aquí vive "el API" de horarios: función pura, sin pantalla)
// ============================================================

/// Si nunca se ha tomado, no hay próxima (null).
/// Si ya se tomó, la próxima es la última + el intervalo.
DateTime? proximaToma(DateTime? ultima, int intervaloHoras) {
  if (ultima == null) return null;
  return ultima.add(Duration(hours: intervaloHoras));
}
