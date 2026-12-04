// PRUEBAS DE WIDGETS (W-01, W-02 y W-03)
// Construyen una pantalla en un entorno de pruebas, simulan toques y
// comprueban lo que aparece en la interfaz.
// Ejecutar:  flutter test test/widget

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantalla_1/models/clase_data.dart';
import 'package:pantalla_1/models/raza.dart';
import 'package:pantalla_1/screens/pantalla1.dart';
import 'package:pantalla_1/screens/pantalla2.dart';
import 'package:pantalla_1/screens/pantalla3.dart';
import 'package:pantalla_1/widgets/atributo_card.dart';

import '../helpers/esperar_carga.dart';

/// Simula la pantalla de un móvil tipo Pixel 7 (412 x 915 puntos lógicos).
void usarPantallaMovil(WidgetTester tester) {
  tester.view.physicalSize = const Size(1236, 2745);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
}

/// Busca el número que muestra la tarjeta de un atributo mental.
Finder valorDeAtributo(String nombreAtributo, String valor) {
  return find.descendant(
    of: find.widgetWithText(AtributoCard, nombreAtributo),
    matching: find.text(valor),
  );
}

void main() {
  // rootBundle guarda en caché los JSON leídos. La lectura cacheada en un test
  // anterior no se completa en el siguiente, así que se vacía antes de cada test.
  setUp(() => rootBundle.clear());

  // W-01 ---------------------------------------------------------------------
  testWidgets('W-01 Al tocar la raza Enano, el panel muestra sus datos', (tester) async {
    usarPantallaMovil(tester);
    await tester.pumpWidget(const MaterialApp(home: Pantalla1()));
    await esperarCarga(tester); // espera a que se cargue razas.json

    // Estado inicial: la primera raza (Elfo) está seleccionada
    expect(find.text('ELFO DEL BOSQUE'), findsOneWidget);
    expect(find.text('Bosque de Lúmina'), findsOneWidget);

    // Acción: tocar la tarjeta "Enano"
    await tester.tap(find.text('Enano'));
    await tester.pump();

    // Resultado: el panel ahora muestra los datos del Enano
    expect(find.text('GUERRERO ENANO'), findsOneWidget);
    expect(find.text('Montañas de Thar'), findsOneWidget);
    expect(find.text('ELFO DEL BOSQUE'), findsNothing);
  });

  // W-02 ---------------------------------------------------------------------
  testWidgets('W-02 Con el nombre vacío no avanza y muestra un aviso', (tester) async {
    usarPantallaMovil(tester);
    await tester.pumpWidget(const MaterialApp(home: Pantalla1()));
    await esperarCarga(tester);

    // Acción: borrar el nombre (primer TextField) y pulsar "Siguiente"
    await tester.enterText(find.byType(TextField).first, '   ');
    await tester.tap(find.text('Siguiente: clase'));
    await tester.pump(); // empieza a mostrarse el SnackBar

    // Resultado: aparece el aviso y NO se navega a la Pantalla 2
    expect(find.text('Escribe el nombre del aventurero.'), findsOneWidget);
    // Se espera 1 s (no pumpAndSettle: el cursor del TextField sigue parpadeando)
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(Pantalla2), findsNothing);
    expect(find.text('FORJA TU HÉROE'), findsOneWidget); // seguimos en Pantalla 1
  });

  // W-03 ---------------------------------------------------------------------
  testWidgets('W-03 Al elegir la Capa del vigía se actualizan los atributos mentales', (tester) async {
    usarPantallaMovil(tester);
    const raza = Raza(
      nombre: 'Enano',
      imagen: 'assets/images/enano_pnt1.png',
      titulo: 'GUERRERO ENANO',
      descripcion: 'Resistente y tenaz.',
      habilidades: ['Gran resistencia', 'Maestro artesano'],
      origen: 'Montañas de Thar',
    );
    const clase = ClaseData(
      id: 'Guardián',
      nombre: 'Guerrero',
      descripcion: '',
      ventaja: '',
      fuerza: 1,
      destreza: 0,
      constitucion: 0,
    );

    await tester.pumpWidget(const MaterialApp(
      home: Pantalla3(
        nombrePersonaje: 'Thorin',
        biografiaPersonaje: 'Historia de prueba',
        razaPersonaje: raza,
        clasePersonaje: clase,
        atributosFisicos: [13, 16, 13],
      ),
    ));

    // Estado inicial: Arco de fresno -> INT 15, PER 19, VOL 8
    expect(valorDeAtributo('INTELIGENCIA', '15'), findsOneWidget);
    expect(valorDeAtributo('PERCEPCIÓN', '19'), findsOneWidget);
    expect(valorDeAtributo('VOLUNTAD', '8'), findsOneWidget);

    // Acción: tocar la tarjeta "Capa del vigía"
    await tester.ensureVisible(find.text('Capa del vigía'));
    await tester.tap(find.text('Capa del vigía'));
    await tester.pumpAndSettle();

    // Resultado: INT 14, PER 18, VOL 10
    expect(valorDeAtributo('INTELIGENCIA', '14'), findsOneWidget);
    expect(valorDeAtributo('PERCEPCIÓN', '18'), findsOneWidget);
    expect(valorDeAtributo('VOLUNTAD', '10'), findsOneWidget);
    expect(find.text('42 / 60 puntos'), findsOneWidget);
  });
}
