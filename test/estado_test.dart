// RONDA 2 · estado de la toma (semáforo)
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/estado.dart';
import 'package:toca_ya/dominio/modelos.dart';

void main() {
  const r = Recordatorio(nombre: 'Vitamina', intervaloHoras: 8);
  final toma = DateTime(2026, 12, 6, 8, 0);

  group('RONDA 2 · estadoDe', () {
    test('si nunca la ha tomado, ya toca', () {
      expect(estadoDe(r, [], toma), EstadoToma.yaToca);
    });

    test('antes de la hora falta tiempo', () {
      expect(estadoDe(r, [toma], DateTime(2026, 12, 6, 15, 59)),
          EstadoToma.faltaTiempo);
    });

    test('justo a la hora ya toca', () {
      expect(estadoDe(r, [toma], DateTime(2026, 12, 6, 16, 0)),
          EstadoToma.yaToca);
    });

    test('dentro de la tolerancia de 30 min sigue en ya toca', () {
      expect(estadoDe(r, [toma], DateTime(2026, 12, 6, 16, 30)),
          EstadoToma.yaToca);
    });

    test('pasando la tolerancia está atrasado', () {
      expect(estadoDe(r, [toma], DateTime(2026, 12, 6, 16, 31)),
          EstadoToma.atrasado);
    });

    test('usa la toma más reciente aunque la lista venga desordenada', () {
      final tomas = [DateTime(2026, 12, 6, 16, 0), toma];
      expect(estadoDe(r, tomas, DateTime(2026, 12, 6, 20, 0)),
          EstadoToma.faltaTiempo);
    });
  });
}
