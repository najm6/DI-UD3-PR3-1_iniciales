#!/usr/bin/env bash
# Ejecuta todas las pruebas y guarda las evidencias en docs/evidencias/
# Uso (desde la carpeta del proyecto):  bash tool/ejecutar_pruebas.sh
cd "$(dirname "$0")/.."
E=docs/evidencias
mkdir -p "$E"
flutter pub get > "$E/00_pub_get.txt" 2>&1

echo "== Test de plantilla original (contador) ==" 
flutter test test/widget_test.dart --reporter expanded > "$E/01_test_plantilla_original.txt" 2>&1

echo "== Pruebas del plan (unitarias, widgets, integración) =="
flutter test test/unit test/widget test/integracion --reporter expanded > "$E/02_resultados_plan.txt" 2>&1

echo "== Regresión: ANTES del cambio (U-01 e I-01) =="
flutter test test/unit test/integracion --reporter expanded > "$E/03_regresion_antes.txt" 2>&1

echo "== Regresión: aplicando el cambio y ejecutando DESPUÉS =="
cp lib/logic/reglas_personaje.dart /tmp/reglas_backup.dart
sed -i 's/(baseFuerza + (clase?.fuerza ?? 0))/(baseFuerza + 2 * (clase?.fuerza ?? 0))/; s/(baseDestreza + (clase?.destreza ?? 0))/(baseDestreza + 2 * (clase?.destreza ?? 0))/; s/(baseConstitucion + (clase?.constitucion ?? 0))/(baseConstitucion + 2 * (clase?.constitucion ?? 0))/' lib/logic/reglas_personaje.dart
grep -n "2 \*" lib/logic/reglas_personaje.dart > "$E/04_regresion_cambio_aplicado.txt"
flutter test test/unit test/integracion --reporter expanded > "$E/05_regresion_despues.txt" 2>&1
cp /tmp/reglas_backup.dart lib/logic/reglas_personaje.dart

echo "== Listo. Resultados en $E =="
tail -n 1 "$E"/0[1235]_*.txt
