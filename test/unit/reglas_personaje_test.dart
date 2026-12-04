// PRUEBAS UNITARIAS (U-01 y U-02)
// Comprueban funciones de cálculo de forma aislada, sin pantallas.
// Ejecutar:  flutter test test/unit

import 'package:flutter_test/flutter_test.dart';
import 'package:pantalla_1/data/equipo_disponible.dart';
import 'package:pantalla_1/logic/reglas_personaje.dart';
import 'package:pantalla_1/models/clase_data.dart';

void main() {
  // U-01 ---------------------------------------------------------------------
  test('U-01 calcularAtributosFisicos suma el bonificador de la clase a la base', () {
    // Datos de entrada: la clase Guardián da +1 a la fuerza (igual que clases.json)
    const guardian = ClaseData(
      id: 'Guardián',
      nombre: 'Guerrero',
      descripcion: '',
      ventaja: '',
      fuerza: 1,
      destreza: 0,
      constitucion: 0,
    );

    // Sin clase elegida -> valores base 12 / 16 / 13
    expect(calcularAtributosFisicos(null), [12.0, 16.0, 13.0]);

    // Con Guardián -> fuerza 12 + 1 = 13, el resto no cambia
    expect(calcularAtributosFisicos(guardian), [13.0, 16.0, 13.0]);
  });

  // U-02 ---------------------------------------------------------------------
  test('U-02 calcularAtributosMentales aplica los bonos del equipo y suma los puntos', () {
    // Capa del vigía: +1 percepción, +2 voluntad
    final capa = equipoDisponible.firstWhere((i) => i.nombre == 'Capa del vigía');

    final valores = calcularAtributosMentales(capa);

    // Inteligencia 14 + 0, Percepción 17 + 1, Voluntad 8 + 2
    expect(valores, [14, 18, 10]);
    // Total que se muestra como "42 / 60 puntos"
    expect(sumarPuntos(valores), 42);
  });
}
