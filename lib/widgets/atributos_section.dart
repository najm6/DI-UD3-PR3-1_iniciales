import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AtributosSection extends StatefulWidget {
  final List<String> nombres;
  final List<double> valoresIniciales;
  final int maxPuntos;
  final int maxPorAtributo;
  final ValueChanged<List<double>>? onChanged;

  const AtributosSection({
    super.key,
    required this.nombres,
    required this.valoresIniciales,
    this.onChanged,
    this.maxPuntos = 60,
    this.maxPorAtributo = 20,
  });

  @override
  State<AtributosSection> createState() => _AtributosSectionState();
}

class _AtributosSectionState extends State<AtributosSection> {
  static const _colores = [
    AppColors.secondary,
    AppColors.primary,
    AppColors.terracotta,
  ];
  late List<double> valores;

  @override
  void initState() {
    super.initState();
    valores = List.of(widget.valoresIniciales); // copia editable
  }

  int get total =>
      valores.fold(0, (sumaTotal, valores) => sumaTotal + valores.round());

  void _cambiar(int i, double nuevo) {
    setState(() {
      valores[i] = nuevo;
    });
    widget.onChanged?.call(List<double>.of(valores));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'ATRIBUTOS FÍSICOS',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'serif',
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            Text(
              '$total / ${widget.maxPuntos} puntos',
              style: const TextStyle(
                fontSize: 12,
                fontFamily: 'serif',
                fontWeight: FontWeight.bold,
                color: AppColors.mutedText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (int i = 0; i < widget.nombres.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: _AtributoCard(
              nombre: widget.nombres[i],
              valor: valores[i],
              max: widget.maxPorAtributo.toDouble(),
              color: _colores[i % _colores.length],
              onChanged: (valor) => _cambiar(i, valor),
            ),
          ),
      ],
    );
  }
}

class _AtributoCard extends StatelessWidget {
  final String nombre;
  final double valor;
  final double max;
  final Color color;
  final ValueChanged<double> onChanged;

  const _AtributoCard({
    required this.nombre,
    required this.valor,
    required this.max,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                nombre,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              Text(
                '${valor.round()}',
                style: const TextStyle(
                  fontSize: 18,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              activeTrackColor: color,
              inactiveTrackColor: AppColors.sliderTrack,
              thumbColor: color,
              overlayColor: color.withValues(alpha: 0.15),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              trackShape: const RoundedRectSliderTrackShape(),
            ),
            child: Slider(
              value: valor,
              min: 0,
              max: max,
              divisions: max.toInt(), // salta de punto en punto
              onChanged: onChanged,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '0',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.mutedText,
                    fontFamily: 'serif',
                  ),
                ),
                Text(
                  '${max.toInt()}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.mutedText,
                    fontFamily: 'serif',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
