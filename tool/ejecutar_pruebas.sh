#!/usr/bin/env bash
# Ejecuta las 6 pruebas automatizadas del plan.
# Uso (desde la carpeta del proyecto):  bash tool/ejecutar_pruebas.sh
cd "$(dirname "$0")/.."
flutter test test/unit test/widget test/integracion --reporter expanded
