import 'package:flutter/material.dart';

import '../models/atributo_mental.dart';
import '../theme/app_colors.dart';

class AtributoCard extends StatelessWidget {
  final AtributoMental atributo;

  const AtributoCard({super.key, required this.atributo});

  @override
  Widget build(BuildContext context) {
    const escala = TextStyle(fontSize: 9, color: AppColors.mutedText);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                atributo.nombre,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                  color: AppColors.primary,
                ),
              ),
              Text(
                '${atributo.valor}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: atributo.valor / atributo.maximo,
              minHeight: 5,
              backgroundColor: AppColors.surface,
              valueColor: AlwaysStoppedAnimation(atributo.color),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('0', style: escala),
              Text('${atributo.maximo}', style: escala),
            ],
          ),
        ],
      ),
    );
  }
}
