// RONDA 5 · racha de días completos
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/modelos.dart';
import 'package:toca_ya/dominio/racha.dart';

List<DateTime> diaCompleto(int dia) => [
      DateTime(2026, 12, dia, 6, 0),
      DateTime(2026, 12, dia, 14, 0),
      DateTime(2026, 12, dia, 22, 0),
    ];

void main() {
  const r = Recordatorio(nombre: 'Pastilla', intervaloHoras: 8);

  group('RONDA 5 · tomasEsperadasPorDia', () {
    test('24 entre el intervalo', () {
      expect(tomasEsperadasPorDia(r), 3);
    });

    test('el máximo diario manda si es menor', () {
      const dos = Recordatorio(nombre: 'X', intervaloHoras: 6, maxPorDia: 2);
      expect(tomasEsperadasPorDia(dos), 2);
    });
  });

  group('RONDA 5 · racha', () {
    test('sin tomas la racha es 0', () {
      expect(racha(r, [], DateTime(2026, 12, 6, 12, 0)), 0);
    });

    test('hoy completo cuenta', () {
      expect(racha(r, diaCompleto(6), DateTime(2026, 12, 6, 23, 0)), 1);
    });

    test('hoy incompleto no rompe la racha de ayer', () {
      final tomas = [...diaCompleto(4), ...diaCompleto(5)];
      expect(racha(r, tomas, DateTime(2026, 12, 6, 9, 0)), 2);
    });

    test('un día incompleto en medio corta la racha', () {
      final tomas = [
        ...diaCompleto(3),
        DateTime(2026, 12, 4, 6, 0), // día 4 incompleto
        ...diaCompleto(5),
        ...diaCompleto(6),
      ];
      expect(racha(r, tomas, DateTime(2026, 12, 6, 23, 0)), 2);
    });

    test('cruza el cambio de mes', () {
      final tomas = [
        for (final h in [6, 14, 22]) DateTime(2026, 11, 30, h),
        for (final h in [6, 14, 22]) DateTime(2026, 12, 1, h),
      ];
      expect(racha(r, tomas, DateTime(2026, 12, 1, 23, 0)), 2);
    });
  });
}
