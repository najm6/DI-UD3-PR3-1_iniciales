import 'package:flutter/material.dart';

import '../models/atributo_mental.dart';
import '../models/clase_data.dart';
import '../models/item_equipo.dart';
import '../models/raza.dart';
import '../theme/app_colors.dart';
import '../widgets/info_banner.dart';
import '../widgets/screen_header.dart';

/// Ficha resumen que reúne las elecciones de las tres pantallas anteriores.
class Pantalla4 extends StatelessWidget {
  final String nombrePersonaje;
  final String biografiaPersonaje;
  final Raza razaPersonaje;
  final ClaseData clasePersonaje;
  final List<int> atributosFisicos;
  final ItemEquipo equipo;
  final List<AtributoMental> atributosMentales;

  const Pantalla4({
    super.key,
    required this.nombrePersonaje,
    required this.biografiaPersonaje,
    required this.razaPersonaje,
    required this.clasePersonaje,
    required this.atributosFisicos,
    required this.equipo,
    required this.atributosMentales,
  });

  static const _nombresAtributosFisicos = ['FUERZA', 'DESTREZA', 'RESISTENCIA'];

  Widget _tituloSeccion(String texto, {String? detalle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          texto,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        if (detalle != null)
          Text(
            detalle,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    );
  }

  Widget _eleccionCard({
    required String etiqueta,
    required String nombre,
    required String detalle,
    required String imagen,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagen,
              width: 58,
              height: 58,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 58,
                height: 58,
                color: AppColors.softGreen,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etiqueta,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  nombre,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  detalle,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _atributoTile(String nombre, int valor, {Color? color}) {
    final colorAtributo = color ?? AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              nombre,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 34),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: colorAtributo.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              '$valor',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorAtributo,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalFisicos = atributosFisicos.fold(
      0,
      (total, valor) => total + valor,
    );
    final totalMentales = atributosMentales.fold(
      0,
      (total, atributo) => total + atributo.valor,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(step: 4, stage: 'Ficha final'),
              const SizedBox(height: 22),
              const Text(
                'TU HÉROE ESTÁ LISTO',
                style: TextStyle(
                  color: AppColors.text,
                  fontFamily: 'serif',
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Esta es la ficha completa de tu personaje.',
                style: TextStyle(color: AppColors.mutedText, fontSize: 12),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        razaPersonaje.imagen,
                        width: 82,
                        height: 82,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox(
                              width: 82,
                              height: 82,
                              child: Icon(
                                Icons.person,
                                size: 42,
                                color: AppColors.secondary,
                              ),
                            ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PERSONAJE · NIVEL 1',
                            style: TextStyle(
                              color: AppColors.surface,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            nombrePersonaje,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'serif',
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${razaPersonaje.nombre} · ${clasePersonaje.id}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _tituloSeccion('BIOGRAFÍA'),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  biografiaPersonaje,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _tituloSeccion('RAZA, CLASE Y EQUIPAMIENTO'),
              const SizedBox(height: 8),
              _eleccionCard(
                etiqueta: 'RAZA · ${razaPersonaje.origen}',
                nombre: razaPersonaje.titulo,
                detalle: razaPersonaje.descripcion,
                imagen: razaPersonaje.imagen,
              ),
              const SizedBox(height: 8),
              _eleccionCard(
                etiqueta: 'CLASE · ${clasePersonaje.nombre}',
                nombre: clasePersonaje.id,
                detalle: clasePersonaje.ventaja,
                imagen: clasePersonaje.imagen,
              ),
              const SizedBox(height: 8),
              _eleccionCard(
                etiqueta: equipo.subtitulo.toUpperCase(),
                nombre: equipo.nombre,
                detalle: 'Equipo seleccionado',
                imagen: equipo.imagen,
              ),
              const SizedBox(height: 18),
              _tituloSeccion(
                'ATRIBUTOS FÍSICOS',
                detalle: '$totalFisicos / 60 puntos',
              ),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.8,
                children: List.generate(atributosFisicos.length, (index) {
                  final nombre = index < _nombresAtributosFisicos.length
                      ? _nombresAtributosFisicos[index]
                      : 'ATRIBUTO ${index + 1}';
                  return _atributoTile(nombre, atributosFisicos[index]);
                }),
              ),
              const SizedBox(height: 14),
              _tituloSeccion(
                'ATRIBUTOS MENTALES',
                detalle: '$totalMentales / 60 puntos',
              ),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.8,
                children: atributosMentales
                    .map(
                      (atributo) => _atributoTile(
                        atributo.nombre,
                        atributo.valor,
                        color: atributo.color,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              const InfoBanner(
                texto: 'Ficha completa. Puedes volver atrás para cambiar tus elecciones.',
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Volver a editar'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              Center(
                child: TextButton.icon(
                  onPressed: () =>
                      Navigator.popUntil(context, (route) => route.isFirst),
                  icon: const Icon(Icons.person_search_outlined, size: 17),
                  label: const Text('Modificar identidad'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
