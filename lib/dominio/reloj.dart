// ============================================================
// RELOJ · lo que hace que la app se pueda probar
// En vez de llamar DateTime.now() por todos lados, la app le
// pregunta la hora a un Reloj. En producción es el real; en las
// pruebas usamos uno falso (test/ayudas.dart) para "viajar" en el tiempo.
// ============================================================

abstract class Reloj {
  DateTime ahora();
}

class RelojReal implements Reloj {
  @override
  DateTime ahora() => DateTime.now();
}
