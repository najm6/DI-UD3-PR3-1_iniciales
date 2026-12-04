import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProgressSteps extends StatelessWidget {
  final int actual;
  final int total;

  const ProgressSteps({super.key, required this.actual, this.total = 4});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (index) {
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: index == total - 1 ? 0 : 8),
            decoration: BoxDecoration(
              color: index < actual ? AppColors.secondary : AppColors.surface,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
