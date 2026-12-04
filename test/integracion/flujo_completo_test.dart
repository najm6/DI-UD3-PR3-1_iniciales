// PRUEBA DE INTEGRACIÓN (I-01) - versión automatizada
// Recorre la aplicación completa (Pantalla 1 -> 2 -> 3 -> 4) y comprueba que
// los datos elegidos en cada pantalla llegan a la ficha final.
// El procedimiento manual equivalente está en docs/PLAN_DE_PRUEBAS.md.
// Ejecutar:  flutter test test/integracion

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantalla_1/main.dart';
import 'package:pantalla_1/screens/pantalla4.dart';

import '../helpers/esperar_carga.dart';

Future<void> tocar(WidgetTester tester, String texto) async {
  await tester.ensureVisible(find.text(texto));
  await tester.tap(find.text(texto));
  await tester.pumpAndSettle();
}

void main() {
  // rootBundle guarda en caché los JSON leídos. La lectura cacheada en un test
  // anterior no se completa en el siguiente, así que se vacía antes de cada test.
  setUp(() => rootBundle.clear());

  testWidgets('I-01 Los datos de las 3 pantallas llegan a la ficha final', (tester) async {
    tester.view.physicalSize = const Size(1236, 2745);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await esperarCarga(tester); // razas.json

    // Pantalla 1: identidad y raza
    await tester.enterText(find.byType(TextField).at(0), 'Thorin');
    await tester.enterText(find.byType(TextField).at(1), 'Busca la forja perdida de sus ancestros.');
    await tocar(tester, 'Enano');
    await tocar(tester, 'Siguiente: clase');
    await esperarCarga(tester); // clases.json

    // Pantalla 2: clase
    expect(find.text('Thorin · Enano'), findsOneWidget);
    await tocar(tester, 'Guardián');
    await tocar(tester, 'Siguiente: equipo');

    // Pantalla 3: equipo
    expect(find.text('Thorin · Enano · Guardián'), findsOneWidget);
    await tocar(tester, 'Capa del vigía');
    await tocar(tester, 'Finalizar personaje');

    // Pantalla 4: ficha final con todo lo elegido
    expect(find.byType(Pantalla4), findsOneWidget);
    expect(find.text('Thorin'), findsOneWidget);
    expect(find.text('Enano · Guardián'), findsOneWidget);
    expect(find.text('Busca la forja perdida de sus ancestros.'), findsOneWidget);
    expect(find.text('Capa del vigía'), findsOneWidget);
    // Físicos 13 + 16 + 13 = 42 y mentales 14 + 18 + 10 = 42
    expect(find.text('42 / 60 puntos'), findsNWidgets(2));
  });
}
