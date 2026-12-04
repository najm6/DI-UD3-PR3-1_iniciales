import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pantalla1 y Pantalla2 leen un JSON con rootBundle (operación asíncrona real).
/// pumpAndSettle() solo avanza un reloj simulado, así que si la lectura no ha
/// terminado, el CircularProgressIndicator gira "para siempre" y el test se
/// queda colgado. Aquí dejamos correr el tiempo real (runAsync) hasta que
/// desaparece el indicador de carga.
Future<void> esperarCarga(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    if (find.byType(CircularProgressIndicator).evaluate().isEmpty) break;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}
