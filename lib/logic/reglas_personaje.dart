import '../models/clase_data.dart';
import '../models/item_equipo.dart';

// ---------------------------------------------------------------------------
// Reglas de cálculo del personaje.
//
// Antes estos cálculos estaban escritos dentro de Pantalla2 y Pantalla3.
// Se han extraído a funciones puras (sin widgets ni estado) para poder
// probarlas de forma aislada con test() y expect().
// El comportamiento es exactamente el mismo que tenía la aplicación.
// ---------------------------------------------------------------------------

/// Valores base de los atributos físicos (antes de aplicar la clase).
const int baseFuerza = 12;
const int baseDestreza = 16;
const int baseConstitucion = 13;

/// Valores base de los atributos mentales (antes de aplicar el equipo).
const int baseInteligencia = 14;
const int basePercepcion = 17;
const int baseVoluntad = 8;

/// Multiplicador que se aplica al bonificador de la clase.
/// CAMBIO PARA LA REGRESIÓN: antes el bonificador se sumaba una vez (x1);
/// ahora se duplica (x2) para que la clase tenga más peso.
const int multiplicadorBonusClase = 2;

/// Devuelve los atributos físicos iniciales [fuerza, destreza, resistencia]
/// sumando a los valores base el bonificador de la clase elegida
/// multiplicado por [multiplicadorBonusClase].
/// Si todavía no hay clase elegida (null) se devuelven los valores base.
List<double> calcularAtributosFisicos(ClaseData? clase) {
  return [
    (baseFuerza + multiplicadorBonusClase * (clase?.fuerza ?? 0)).toDouble(),
    (baseDestreza + multiplicadorBonusClase * (clase?.destreza ?? 0)).toDouble(),
    (baseConstitucion + multiplicadorBonusClase * (clase?.constitucion ?? 0))
        .toDouble(),
  ];
}

/// Devuelve los atributos mentales [inteligencia, percepción, voluntad]
/// sumando a los valores base los bonos del objeto de equipo elegido.
List<int> calcularAtributosMentales(ItemEquipo item) {
  return [
    baseInteligencia + item.bonoInteligencia,
    basePercepcion + item.bonoPercepcion,
    baseVoluntad + item.bonoVoluntad,
  ];
}

/// Suma una lista de valores redondeando cada uno (igual que hacía la app
/// para mostrar "X / 60 puntos").
int sumarPuntos(Iterable<num> valores) {
  return valores.fold(0, (total, valor) => total + valor.round());
}
