// RONDA 1 · próxima toma
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/horarios.dart';

void main() {
  group('RONDA 1 · proximaToma', () {
    test('sin tomas previas no hay próxima', () {
      expect(proximaToma(null, 8), isNull);
    });

    test('suma el intervalo a la última toma', () {
      expect(proximaToma(DateTime(2026, 12, 6, 8, 0), 8),
          DateTime(2026, 12, 6, 16, 0));
    });

    test('cruza la medianoche sin problema', () {
      expect(proximaToma(DateTime(2026, 12, 6, 22, 0), 6),
          DateTime(2026, 12, 7, 4, 0));
    });
  });
}
