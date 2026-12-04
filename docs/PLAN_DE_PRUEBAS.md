# Plan de pruebas — Crónicas RPG (creador de personajes)

| | |
|---|---|
| **Módulo** | Desarrollo de Interfaces · 2º DAM |
| **Proyecto** | 3.1 Proyecto de pruebas |
| **Aplicación** | Creador de personajes RPG de la UD1 (`pantalla_1`) |
| **Herramientas** | Flutter 3.47.5 · Dart 3.13.4 · `flutter_test` · Git / GitHub |
| **Fecha de ejecución** | 04/12/2026 |

---

## 1. Identificación de la aplicación

Aplicación Flutter de 4 pantallas para crear un personaje de rol:

| Pantalla | Funcionalidad | Archivo |
|---|---|---|
| 1 · Identidad | Nombre, breve historia y raza (se cargan de `assets/data/razas.json`). Valida que nombre e historia no estén vacíos. | `lib/screens/pantalla1.dart` |
| 2 · Clase | Elegir clase (de `assets/data/clases.json`). Cada clase suma un bonificador a los atributos físicos (fuerza, destreza, resistencia). | `lib/screens/pantalla2.dart` |
| 3 · Equipo | Elegir un objeto de equipo. Cada objeto suma bonos a los atributos mentales (inteligencia, percepción, voluntad). | `lib/screens/pantalla3.dart` |
| 4 · Ficha final | Resumen con todo lo elegido y el total de puntos. | `lib/screens/pantalla4.dart` |

**Funcionalidades analizadas:**
1. Cálculo de atributos físicos según la clase.
2. Cálculo de atributos mentales según el equipo.
3. Selección de raza en la Pantalla 1.
4. Validación del nombre en la Pantalla 1.
5. Selección de equipo en la Pantalla 3.
6. Paso de datos entre las 4 pantallas hasta la ficha final.

## 2. Estrategia

**Qué se comprueba y por qué.** Se han elegido las partes con *lógica* de la aplicación (los cálculos de atributos y la validación) y las interacciones principales del usuario (elegir raza y equipo), porque son las que pueden producir datos incorrectos en la ficha. La prueba de integración recorre el flujo completo porque el mayor riesgo de una app de varias pantallas es que un dato se pierda o se altere al pasar de una a otra.

**Refactorización previa (sin cambiar el comportamiento).** Los cálculos estaban escritos dentro de los `State` de Pantalla2 y Pantalla3, y no se podían probar aislados. Se extrajeron a funciones puras en `lib/logic/reglas_personaje.dart` (`calcularAtributosFisicos`, `calcularAtributosMentales`, `sumarPuntos`), y la lista de equipo pasó a `lib/data/equipo_disponible.dart`. Las pantallas llaman ahora a esas funciones con los mismos valores de antes (commit `eb01bb6`).

**Herramientas.**
- Pruebas unitarias: `test()` y `expect()` del paquete `flutter_test`.
- Pruebas de widgets: `testWidgets()`, `WidgetTester` (`pumpWidget`, `tap`, `enterText`, `pump`, `pumpAndSettle`) y `find`.
- Integración: un test automatizado que recorre la app entera con `flutter_test` y, además, un procedimiento manual equivalente (apartado 4).
- Regresión: Git (commit del cambio y `git revert`) y repetición de U-01 e I-01.

**Entorno de los tests de widgets.** Se simula un móvil de 412 × 915 puntos (Pixel 7) con `tester.view.physicalSize`.

### Qué pruebas están automatizadas

| ID | Tipo | ¿Automatizada? | Archivo |
|---|---|---|---|
| U-01 | Unitaria | Sí | `test/unit/reglas_personaje_test.dart` |
| U-02 | Unitaria | Sí | `test/unit/reglas_personaje_test.dart` |
| W-01 | Widget | Sí | `test/widget/pantallas_widget_test.dart` |
| W-02 | Widget | Sí | `test/widget/pantallas_widget_test.dart` |
| W-03 | Widget | Sí | `test/widget/pantallas_widget_test.dart` |
| I-01 | Integración | Sí, más procedimiento manual | `test/integracion/flujo_completo_test.dart` |
| R-01 | Regresión | Reutiliza U-01 e I-01 | — |

**Cómo ejecutarlas**

```bash
flutter test test/unit test/widget test/integracion   # las 6 pruebas
flutter test test/unit                                 # solo unitarias
flutter test test/widget --plain-name W-02             # una prueba concreta
bash tool/ejecutar_pruebas.sh                          # igual, con salida detallada
```

## 3. Casos de prueba

### U-01 · Atributos físicos según la clase
- **Tipo:** unitaria
- **Objetivo:** comprobar que `calcularAtributosFisicos` suma el bonificador de la clase a los valores base (fuerza 12, destreza 16, resistencia 13).
- **Condiciones iniciales:** clase Guardián con bonificador fuerza +1, destreza 0 y constitución 0 (igual que en `clases.json`).
- **Procedimiento:** llamar a la función con `null` (sin clase) y con Guardián.
- **Resultado esperado:** `null` → `[12, 16, 13]`; Guardián → `[13, 16, 13]`.

### U-02 · Atributos mentales según el equipo
- **Tipo:** unitaria
- **Objetivo:** comprobar que `calcularAtributosMentales` suma los bonos del objeto y que `sumarPuntos` da el total.
- **Condiciones iniciales:** objeto "Capa del vigía" (percepción +1, voluntad +2); valores base 14 / 17 / 8.
- **Procedimiento:** llamar a `calcularAtributosMentales(capa)` y a `sumarPuntos` con el resultado.
- **Resultado esperado:** `[14, 18, 10]` y un total de `42`.

### W-01 · Selección de raza
- **Tipo:** widget
- **Objetivo:** al tocar una raza, el panel informativo muestra sus datos.
- **Condiciones iniciales:** Pantalla1 cargada; Elfo seleccionado por defecto.
- **Procedimiento:** comprobar que aparecen "ELFO DEL BOSQUE" y "Bosque de Lúmina"; tocar "Enano".
- **Resultado esperado:** aparecen "GUERRERO ENANO" y "Montañas de Thar", y desaparece "ELFO DEL BOSQUE".

### W-02 · Validación del nombre vacío
- **Tipo:** widget
- **Objetivo:** no se puede avanzar sin nombre.
- **Condiciones iniciales:** Pantalla1 cargada.
- **Procedimiento:** escribir solo espacios en el campo nombre y pulsar "Siguiente: clase".
- **Resultado esperado:** aparece el SnackBar "Escribe el nombre del aventurero.", no se abre la Pantalla2 y se sigue viendo "FORJA TU HÉROE".

### W-03 · Selección de equipo
- **Tipo:** widget
- **Objetivo:** al cambiar de equipo se recalculan los atributos mentales en pantalla.
- **Condiciones iniciales:** Pantalla3 con "Arco de fresno" seleccionado por defecto (INT 15, PER 19, VOL 8).
- **Procedimiento:** comprobar los valores iniciales; tocar "Capa del vigía".
- **Resultado esperado:** INT 14, PER 18, VOL 10 en sus tarjetas y el texto "42 / 60 puntos".

### I-01 · Flujo completo hasta la ficha final
- **Tipo:** integración
- **Objetivo:** los datos elegidos en las pantallas 1, 2 y 3 llegan correctos a la ficha final.
- **Condiciones iniciales:** aplicación recién abierta.
- **Procedimiento:**
  1. Pantalla 1: nombre "Thorin", historia "Busca la forja perdida de sus ancestros.", raza Enano → "Siguiente: clase".
  2. Pantalla 2: comprobar el subtítulo "Thorin · Enano"; elegir Guardián → "Siguiente: equipo".
  3. Pantalla 3: comprobar "Thorin · Enano · Guardián"; elegir "Capa del vigía" → "Finalizar personaje".
  4. Pantalla 4: revisar la ficha.
- **Resultado esperado:** la ficha muestra "Thorin", "Enano · Guardián", la historia escrita, "Capa del vigía", "42 / 60 puntos" en los atributos físicos (13 + 16 + 13) y "42 / 60 puntos" en los mentales (14 + 18 + 10).

### R-01 · Regresión sobre el cálculo de atributos físicos
- **Tipo:** regresión
- **Objetivo:** comprobar si un cambio en la lógica del bonificador de clase altera el comportamiento ya verificado.
- **Condiciones iniciales:** U-01 e I-01 pasan.
- **Procedimiento:** ejecutar U-01 e I-01 → cambiar la lógica (el bonificador de clase se multiplica por 2) → volver a ejecutarlas → comparar.
- **Resultado esperado:** si el cambio altera el comportamiento, U-01 e I-01 deben detectarlo y fallar.

## 4. Procedimiento manual de la prueba de integración

Para repetirla en el emulador o en el escritorio (`flutter run`), y también en la defensa:

| Paso | Acción | Qué comprobar |
|---|---|---|
| 1 | Abrir la app | Se ve "FORJA TU HÉROE" con Elfo seleccionado |
| 2 | Borrar el nombre y escribir **Thorin**; borrar la historia y escribir **Busca la forja perdida de sus ancestros.** | Los campos muestran el texto |
| 3 | Tocar **Enano** | El panel dice "GUERRERO ENANO · Montañas de Thar" |
| 4 | Pulsar **Siguiente: clase** | Pantalla 2 con "Thorin · Enano" |
| 5 | Tocar **Guardián** sin mover los sliders | FUERZA 13, DESTREZA 16, RESISTENCIA 13 → 42 / 60 |
| 6 | Pulsar **Siguiente: equipo** | Pantalla 3 con "Thorin · Enano · Guardián" |
| 7 | Tocar **Capa del vigía** | INTELIGENCIA 14, PERCEPCIÓN 18, VOLUNTAD 10 |
| 8 | Pulsar **Finalizar personaje** | Ficha: Thorin · Enano · Guardián · historia · Capa del vigía · físicos 42/60 · mentales 42/60 |

## 5. Resultados

### 5.1 Primera ejecución (antes de corregir los tests)
Evidencias: `docs/evidencias/ejecucion1_inicial/`

| ID | Estado | Detalle |
|---|---|---|
| U-01 | ✅ Pasa | |
| U-02 | ✅ Pasa | |
| W-01 | ✅ Pasa | |
| W-02 | ❌ Falla | `pumpAndSettle timed out` |
| W-03 | ❌ Falla | `A RenderFlex overflowed by 39 pixels` (pantalla3.dart:69) |
| I-01 | ❌ Falla | Desbordamientos en `atributos_section.dart:53`, `pantalla3.dart:69` y `pantalla4.dart:35` |
| *widget_test.dart* (plantilla) | ❌ Falla | `Found 0 widgets with text "0"` |

### 5.2 Ejecución final
Evidencias: `docs/evidencias/ejecucion2_final/resultados_plan.txt` → **`00:08 +6: All tests passed!`**

| ID | Resultado obtenido | Estado |
|---|---|---|
| U-01 | `[12,16,13]` y `[13,16,13]` | ✅ Pasa |
| U-02 | `[14,18,10]`, total 42 | ✅ Pasa |
| W-01 | El panel cambia a "GUERRERO ENANO / Montañas de Thar" | ✅ Pasa |
| W-02 | Aparece el SnackBar y no se navega | ✅ Pasa |
| W-03 | Los valores pasan de 15/19/8 a 14/18/10 y se muestra "42 / 60 puntos" | ✅ Pasa |
| I-01 | La ficha final contiene todos los datos y dos veces "42 / 60 puntos" | ✅ Pasa |

Se ejecutó 3 veces seguidas con el mismo resultado (sin fallos intermitentes).

### 5.3 Incidencias encontradas

| # | Incidencia | Origen | Solución |
|---|---|---|---|
| INC-1 | El `widget_test.dart` de la plantilla de Flutter busca un contador ("0", botón +) que la app no tiene. | **Test** (obsoleto, de la plantilla) | Eliminado (commit `cec1ca1`) |
| INC-2 | W-02 se colgaba en `pumpAndSettle` solo cuando se ejecutaba **después** de W-01. `rootBundle` guarda en caché la lectura de `razas.json`; esa lectura, iniciada en el test anterior, no se completa en el siguiente y el `CircularProgressIndicator` gira para siempre. | **Test** (entorno de pruebas) | `setUp(() => rootBundle.clear())` y el ayudante `test/helpers/esperar_carga.dart`, que deja correr el tiempo real con `runAsync` hasta que termina la carga |
| INC-3 | Con una pantalla de 360 px, varias filas título + "XX / 60 puntos" se desbordan (`RenderFlex overflowed`). | **Mayormente test**: la fuente de pruebas de Flutter dibuja cada letra tan ancha como alta, más que la fuente real. **Riesgo real en la app**: esas filas no usan `Expanded`/`Flexible`, así que en móviles estrechos o con la letra del sistema grande también se desbordarían. | Los tests usan 412 × 915 (móvil habitual). En la app **no se corrige** (no es obligatorio); se propone envolver el título en `Expanded` |
| INC-4 | En W-02, después del SnackBar no se puede usar `pumpAndSettle`, porque el `TextField` con foco mantiene el cursor parpadeando. | **Test** | Se espera un tiempo fijo con `pump(Duration(seconds: 1))` |
| OBS-1 | Los campos nombre e historia de la Pantalla1 empiezan con un texto de ejemplo **real** (no `hintText`): si el usuario no lo borra, el personaje se llama "Escribe el nombre del aventurero". | **Aplicación** (observación de usabilidad) | No corregido; se recomienda usar `hintText` |

## 6. Prueba de regresión (R-01)

**Funcionalidad elegida:** cálculo de los atributos físicos según la clase (`calcularAtributosFisicos`), cubierta por U-01 e I-01.

**Cambio realizado (lógica, no estético)** — commit `e467cac`:

```dart
// ANTES
(baseFuerza + (clase?.fuerza ?? 0)).toDouble(),
// DESPUÉS
const int multiplicadorBonusClase = 2;
(baseFuerza + multiplicadorBonusClase * (clase?.fuerza ?? 0)).toDouble(),
```

### Comparación

| Prueba | Antes del cambio | Después del cambio | Tras revertir |
|---|---|---|---|
| U-01 | ✅ Pasa | ❌ **Falla:** `Expected: [13.0, 16.0, 13.0]` `Actual: [14.0, 16.0, 13.0]` `Which: at location [0] is <14.0> instead of <13.0>` | ✅ Pasa |
| U-02 | ✅ Pasa | ✅ Pasa (no depende de la clase) | ✅ Pasa |
| I-01 | ✅ Pasa | ❌ **Falla:** `Expected: exactly 2 matching candidates` `Found 1 widget with text "42 / 60 puntos"` | ✅ Pasa |
| Total | `+3: All tests passed!` | `+1 -2: Some tests failed.` | `+6: All tests passed!` |

Evidencias: `docs/evidencias/regresion/1_antes_del_cambio.txt`, `2_despues_del_cambio.txt` y `3_tras_revertir.txt`.

### Interpretación
- Con el cambio, el Guardián obtiene fuerza 12 + 2·1 = **14** en lugar de 13. U-01 lo detecta directamente en la función.
- I-01 lo detecta a nivel de app: la ficha final muestra **43 / 60** en atributos físicos, así que "42 / 60 puntos" ya solo aparece una vez (en los mentales).
- U-02 sigue pasando porque los atributos mentales no dependen de la clase. Esto confirma que el cambio solo afecta a lo previsto.
- **Conclusión:** el cambio rompía un comportamiento ya verificado, y las pruebas lo detectaron. Se decidió **revertirlo** (`git revert`, commit `1360ec2`) y las 6 pruebas vuelven a pasar. Si el cambio hubiera sido un requisito nuevo, lo correcto sería mantenerlo y actualizar a 14 el valor esperado de U-01 (y el texto de I-01).

## 7. Historial de Git

| Commit | Contenido |
|---|---|
| `04d1131` | Aplicación original |
| `eb01bb6` | Refactorización: extraer los cálculos a `lib/logic` (sin cambiar el comportamiento) |
| `2e4019b` | Añadir las 6 pruebas y el script de ejecución |
| `cec1ca1` | Corregir los tests tras la primera ejecución y eliminar el test de la plantilla |
| `e467cac` | **Regresión:** el bonificador de clase se multiplica por 2 |
| `1360ec2` | Revertir el cambio de regresión |
| *(siguiente)* | Plan de pruebas con resultados y evidencias |
