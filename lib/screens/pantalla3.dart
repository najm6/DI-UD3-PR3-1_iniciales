import 'package:flutter/material.dart';

import '../data/equipo_disponible.dart';
import '../logic/reglas_personaje.dart';
import '../models/atributo_mental.dart';
import '../models/clase_data.dart';
import '../models/raza.dart';
import '../theme/app_colors.dart';
import '../widgets/atributo_card.dart';
import '../widgets/equipo_card.dart';
import '../widgets/info_banner.dart';
import '../widgets/screen_header.dart';
import 'pantalla4.dart';

class Pantalla3 extends StatefulWidget {
  final String nombrePersonaje;
  final String biografiaPersonaje;
  final Raza razaPersonaje;
  final ClaseData clasePersonaje;
  final List<int> atributosFisicos;

  const Pantalla3({
    super.key,
    required this.nombrePersonaje,
    required this.biografiaPersonaje,
    required this.razaPersonaje,
    required this.clasePersonaje,
    required this.atributosFisicos,
  });

  @override
  State<Pantalla3> createState() => _Pantalla3State();
}

class _Pantalla3State extends State<Pantalla3> {
  int _seleccionado = 0;

  // La lista de equipo está en lib/data/equipo_disponible.dart
  static const _equipo = equipoDisponible;

  static const _puntosMax = 60;

  // Se recalcula en cada build según el equipo elegido.
  // El cálculo está en lib/logic/reglas_personaje.dart (test unitario U-02)
  List<AtributoMental> get _atributos {
    final valores = calcularAtributosMentales(_equipo[_seleccionado]);
    return [
      AtributoMental(
        nombre: 'INTELIGENCIA',
        valor: valores[0],
        color: AppColors.primary,
      ),
      AtributoMental(
        nombre: 'PERCEPCIÓN',
        valor: valores[1],
        color: AppColors.secondary,
      ),
      AtributoMental(
        nombre: 'VOLUNTAD',
        valor: valores[2],
        color: AppColors.terracotta,
      ),
    ];
  }

  int get _puntosUsados => sumarPuntos(_atributos.map((a) => a.valor));

  Widget _seccion(String titulo, {String? trailing}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: AppColors.primary,
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.mutedText,
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final atributos = _atributos; // se calcula una vez por build

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScreenHeader(step: 3, stage: 'Equipo'),
                const SizedBox(height: 14),
                const Text(
                  'Equipa al viajero',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Prepara su equipo y su mente.',
                  style: TextStyle(fontSize: 13, color: AppColors.mutedText),
                ),
                const SizedBox(height: 8),
                Text(
                  '${widget.nombrePersonaje} · ${widget.razaPersonaje.nombre} · ${widget.clasePersonaje.id}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 22),
                _seccion('EQUIPO DISPONIBLE'),
                const SizedBox(height: 10),
                for (int i = 0; i < _equipo.length; i++) ...[
                  EquipoCard(
                    item: _equipo[i],
                    seleccionado: i == _seleccionado,
                    onTap: () => setState(() => _seleccionado = i),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 14),
                _seccion(
                  'ATRIBUTOS MENTALES',
                  trailing: '$_puntosUsados / $_puntosMax puntos',
                ),
                const SizedBox(height: 10),
                for (final a in atributos) ...[
                  AtributoCard(atributo: a),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 6),
                const InfoBanner(
                  texto: 'Equipo y atributos actualizados para tu personaje.',
                ),
                const SizedBox(height: 22),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Pantalla4(
                          nombrePersonaje: widget.nombrePersonaje,
                          biografiaPersonaje: widget.biografiaPersonaje,
                          razaPersonaje: widget.razaPersonaje,
                          clasePersonaje: widget.clasePersonaje,
                          atributosFisicos: widget.atributosFisicos,
                          equipo: _equipo[_seleccionado],
                          atributosMentales: _atributos,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('Finalizar personaje'),
                ),
                const SizedBox(height: 22),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Pantalla3(
                          nombrePersonaje: widget.nombrePersonaje,
                          biografiaPersonaje: widget.biografiaPersonaje,
                          razaPersonaje: widget.razaPersonaje,
                          clasePersonaje: widget.clasePersonaje,
                          atributosFisicos: widget.atributosFisicos,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('Volver'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
