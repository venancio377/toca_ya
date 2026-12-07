// RONDA 3 · registrar una toma (límite y aviso de "muy pronto")
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/modelos.dart';
import 'package:toca_ya/dominio/registro.dart';

void main() {
  const r = Recordatorio(nombre: 'Pastilla', intervaloHoras: 8, maxPorDia: 3);

  group('RONDA 3 · tomasDelDia', () {
    test('solo cuenta las del mismo día', () {
      final tomas = [
        DateTime(2026, 12, 5, 23, 0),
        DateTime(2026, 12, 6, 8, 0),
        DateTime(2026, 12, 6, 16, 0),
      ];
      expect(tomasDelDia(tomas, DateTime(2026, 12, 6, 20, 0)).length, 2);
    });
  });

  group('RONDA 3 · evaluarRegistro', () {
    test('la primera toma siempre es ok', () {
      expect(evaluarRegistro(r, [], DateTime(2026, 12, 6, 8, 0)),
          ResultadoRegistro.ok);
    });

    test('antes de tiempo solo avisa', () {
      final tomas = [DateTime(2026, 12, 6, 8, 0)];
      expect(evaluarRegistro(r, tomas, DateTime(2026, 12, 6, 10, 0)),
          ResultadoRegistro.antesDeTiempo);
    });

    test('al llegar al límite del día bloquea', () {
      final tomas = [
        DateTime(2026, 12, 6, 0, 0),
        DateTime(2026, 12, 6, 8, 0),
        DateTime(2026, 12, 6, 16, 0),
      ];
      expect(evaluarRegistro(r, tomas, DateTime(2026, 12, 6, 23, 0)),
          ResultadoRegistro.limiteAlcanzado);
    });

    test('el límite pesa más que el aviso de pronto', () {
      final tomas = [
        DateTime(2026, 12, 6, 0, 0),
        DateTime(2026, 12, 6, 8, 0),
        DateTime(2026, 12, 6, 9, 0),
      ];
      expect(evaluarRegistro(r, tomas, DateTime(2026, 12, 6, 9, 30)),
          ResultadoRegistro.limiteAlcanzado);
    });
  });
}
