import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/clase_data.dart';
import '../models/raza.dart';
import '../theme/app_colors.dart';
import '../widgets/atributos_section.dart';
import '../widgets/screen_header.dart';
import 'pantalla3.dart';

class Pantalla2 extends StatefulWidget {
  final String nombrePersonaje;
  final String biografiaPersonaje;
  final Raza razaPersonaje;

  const Pantalla2({
    super.key,
    required this.nombrePersonaje,
    required this.biografiaPersonaje,
    required this.razaPersonaje,
  });

  @override
  State<Pantalla2> createState() => _Pantalla2State();
}

class _Pantalla2State extends State<Pantalla2> {
  List<ClaseData> _clases = [];
  bool _cargando = true;
  String? _mensajeError;
  int _seleccionada = -1;
  List<double>? _atributosFisicosElegidos;

  @override
  void initState() {
    super.initState();
    _cargarClases();
  }

  Future<void> _cargarClases() async {
    try {
      // 1. Leemos el JSON como texto
      final texto = await rootBundle.loadString('assets/data/clases.json');
      // 2. Texto -> lista de datos de Dart
      final datos = jsonDecode(texto) as List<dynamic>;
      // 3. Cada mapa -> objeto ClaseData
      final clasesCargadas = datos
          .map(
            (elemento) => ClaseData.fromJson(elemento as Map<String, dynamic>),
          )
          .toList();

      if (!mounted) return;
      setState(() {
        _clases = clasesCargadas;
        _cargando = false;
        _mensajeError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _mensajeError = 'No se pudieron cargar las clases: $error';
        _cargando = false;
      });
    }
  }

  ClaseData? get _claseSeleccionada {
    if (_seleccionada < 0 || _seleccionada >= _clases.length) return null;
    return _clases[_seleccionada];
  }

  List<double> get _valoresFisicos {
    final clase = _claseSeleccionada;
    return [
      (12 + (clase?.fuerza ?? 0)).toDouble(),
      (16 + (clase?.destreza ?? 0)).toDouble(),
      (13 + (clase?.constitucion ?? 0)).toDouble(),
    ];
  }

  // Fila de tarjetas, con estados de carga / error / vacío
  Widget _filaClases() {
    if (_cargando) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_mensajeError != null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(_mensajeError!, textAlign: TextAlign.center),
      );
    }
    if (_clases.isEmpty) {
      return const Center(child: Text('No hay clases disponibles.'));
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(_clases.length, (i) {
        final c = _clases[i];
        final activa = i == _seleccionada;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
            child: GestureDetector(
              onTap: () => setState(() {
                _seleccionada = i;
                _atributosFisicosElegidos = null;
              }),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: activa ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: activa ? AppColors.primary : AppColors.secondary,
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: 56,
                      height: 56,
                      child: Image.asset(c.imagen, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      c.id,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: activa ? Colors.white : AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      c.nombre,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: activa ? Colors.white70 : AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _panelDescripcion() {
    final clase = _claseSeleccionada;
    if (clase == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.softGreen,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            clase.id.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            clase.descripcion,
            style: const TextStyle(fontSize: 14, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  // Ventaja de clase
  Widget _ventaja() {
    final texto =
        _claseSeleccionada?.ventaja ?? 'Elige una clase para ver su ventaja.';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.panelBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'VENTAJA DE CLASE',
                  style: TextStyle(
                    fontSize: 11,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  texto,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _siguiente() {
    final clase = _claseSeleccionada;
    if (clase == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Elige una clase para continuar.')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Pantalla3(
          nombrePersonaje: widget.nombrePersonaje,
          biografiaPersonaje: widget.biografiaPersonaje,
          razaPersonaje: widget.razaPersonaje,
          clasePersonaje: clase,
          atributosFisicos: (_atributosFisicosElegidos ?? _valoresFisicos)
              .map((valor) => valor.round())
              .toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(step: 2, stage: 'Clase'),
              const SizedBox(height: 24),
              const Text(
                'ELIGE TU VOCACIÓN',
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Define su clase y sus capacidades.',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'serif',
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${widget.nombrePersonaje} · ${widget.razaPersonaje.nombre}',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'SELECCIONA UNA CLASE',
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              _filaClases(),
              const SizedBox(height: 14),
              _panelDescripcion(),
              const SizedBox(height: 24),
              AtributosSection(
                key: ValueKey(_seleccionada),
                nombres: const ['FUERZA', 'DESTREZA', 'RESISTENCIA'],
                valoresIniciales: _valoresFisicos,
                onChanged: (valores) => _atributosFisicosElegidos = valores,
              ),
              const SizedBox(height: 16),
              _ventaja(),
              const SizedBox(height: 32),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton(
                  onPressed: _siguiente,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Siguiente: equipo',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
