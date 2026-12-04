import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_header.dart';
import 'progress_steps.dart';

/// Cabecera y progreso compartidos por las pantallas del creador.
class ScreenHeader extends StatelessWidget {
  final int step;
  final String stage;

  const ScreenHeader({super.key, required this.step, required this.stage});

  @override
  Widget build(BuildContext context) {
    final stepNumber = step.toString().padLeft(2, '0');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppHeader(),
        const SizedBox(height: 14),
        ProgressSteps(actual: step),
        const SizedBox(height: 8),
        Text(
          'PASO $stepNumber · ${stage.toUpperCase()}',
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: AppColors.mutedText,
          ),
        ),
      ],
    );
  }
}
