// RONDA 4 · textos de cuánto falta
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/textos.dart';

void main() {
  final proxima = DateTime(2026, 12, 6, 16, 0);

  group('RONDA 4 · textoRestante', () {
    test('horas y minutos', () {
      expect(textoRestante(proxima, DateTime(2026, 12, 6, 13, 30)),
          'Falta 2 h 30 min');
    });

    test('solo minutos', () {
      expect(textoRestante(proxima, DateTime(2026, 12, 6, 15, 40)),
          'Falta 20 min');
    });

    test('horas exactas', () {
      expect(textoRestante(proxima, DateTime(2026, 12, 6, 14, 0)), 'Falta 2 h');
    });

    test('dentro de la tolerancia dice ya toca', () {
      expect(textoRestante(proxima, DateTime(2026, 12, 6, 16, 20)),
          '¡Ya toca!');
    });

    test('pasada la tolerancia dice cuánto va de atraso', () {
      expect(textoRestante(proxima, DateTime(2026, 12, 6, 17, 0)),
          'Atrasado por 1 h');
    });

    test('sin próxima toma dice ya toca', () {
      expect(textoRestante(null, DateTime(2026, 12, 6, 17, 0)), '¡Ya toca!');
    });

    test('cruzando la medianoche', () {
      expect(
          textoRestante(DateTime(2026, 12, 7, 1, 0), DateTime(2026, 12, 6, 23, 30)),
          'Falta 1 h 30 min');
    });
  });
}
