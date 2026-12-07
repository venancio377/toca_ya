// RONDA 6 · pantalla y ViewModel con reloj falso
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toca_ya/dominio/modelos.dart';
import 'package:toca_ya/presentacion/pantalla_toca_ya.dart';
import 'package:toca_ya/presentacion/toca_ya_viewmodel.dart';

import 'ayudas.dart';

Future<void> abrir(WidgetTester t, TocaYaViewModel vm) async {
  t.view.physicalSize = const Size(900, 3000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(MaterialApp(home: PantallaTocaYa(vm: vm)));
}

void main() {
  const r = Recordatorio(nombre: 'Vitamina', intervaloHoras: 8, maxPorDia: 3);

  testWidgets('sin recordatorios muestra el mensaje vacío', (t) async {
    final vm = TocaYaViewModel(RelojFalso(DateTime(2026, 12, 6, 8, 0)));
    await abrir(t, vm);
    expect(find.text('Aún no hay recordatorios'), findsOneWidget);
  });

  testWidgets('un recordatorio nuevo sale en amarillo (ya toca)', (t) async {
    final vm = TocaYaViewModel(RelojFalso(DateTime(2026, 12, 6, 8, 0)));
    vm.agregar(r);
    await abrir(t, vm);
    expect(find.text('🟡 Vitamina'), findsOneWidget);
  });

  testWidgets('al tomarla pasa a verde y dice cuánto falta', (t) async {
    final vm = TocaYaViewModel(RelojFalso(DateTime(2026, 12, 6, 8, 0)));
    vm.agregar(r);
    await abrir(t, vm);
    await t.tap(find.byKey(const Key('tome_Vitamina')));
    await t.pump();
    expect(find.text('🟢 Vitamina'), findsOneWidget);
    expect(find.textContaining('Falta 8 h'), findsOneWidget);
  });

  testWidgets('viajando en el tiempo pasa a rojo', (t) async {
    final reloj = RelojFalso(DateTime(2026, 12, 6, 8, 0));
    final vm = TocaYaViewModel(reloj);
    vm.agregar(r);
    await abrir(t, vm);
    await t.tap(find.byKey(const Key('tome_Vitamina')));
    reloj.avanzar(const Duration(hours: 10));
    vm.refrescar();
    await t.pump();
    expect(find.text('🔴 Vitamina'), findsOneWidget);
    expect(find.textContaining('Atrasado por 2 h'), findsOneWidget);
  });

  testWidgets('tomarla muy pronto avisa pero la registra', (t) async {
    final reloj = RelojFalso(DateTime(2026, 12, 6, 8, 0));
    final vm = TocaYaViewModel(reloj);
    vm.agregar(r);
    await abrir(t, vm);
    await t.tap(find.byKey(const Key('tome_Vitamina')));
    reloj.avanzar(const Duration(hours: 1));
    await t.tap(find.byKey(const Key('tome_Vitamina')));
    await t.pump();
    expect(find.text('Aún es pronto para Vitamina, pero quedó registrada'),
        findsOneWidget);
    expect(vm.tomasDe(r).length, 2);
  });

  testWidgets('al llegar al límite del día ya no registra', (t) async {
    final reloj = RelojFalso(DateTime(2026, 12, 6, 0, 0));
    final vm = TocaYaViewModel(reloj);
    vm.agregar(r);
    await abrir(t, vm);
    // tres tomas el mismo día: 0:00, 8:00 y 16:00
    for (var i = 0; i < 3; i++) {
      await t.tap(find.byKey(const Key('tome_Vitamina')));
      reloj.avanzar(const Duration(hours: 8));
    }
    // 4ª toma a las 0:00 del día siguiente NO, así que volvemos al mismo día:
    reloj.avanzar(const Duration(hours: -4)); // 20:00 del mismo día
    await t.tap(find.byKey(const Key('tome_Vitamina')));
    await t.pump();
    expect(find.text('Ya llegaste al límite de hoy para Vitamina'),
        findsOneWidget);
    expect(vm.tomasDe(r).length, 3);
  });

  testWidgets('muestra el nombre del autor', (t) async {
    final vm = TocaYaViewModel(RelojFalso(DateTime(2026, 12, 6, 8, 0)));
    await abrir(t, vm);
    expect(find.textContaining('Jonathan Venancio Aguilar Hernandez'),
        findsOneWidget);
  });
}
